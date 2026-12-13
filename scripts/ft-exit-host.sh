#!/bin/sh
# Flying Tomato Exit Host Profile (§11.6 + Decision 2):
#   Installs/verifies silent sysctl + nftables (table inet ft_exit, policy drop)
#   and configures IPv6 temporary egress address rotation (Δ = 600s, L_max = 7200s).
#
# Usage:
#   sudo ./scripts/ft-exit-host.sh --apply  --mode private|public [--i2p-port 14567] [--ipv6-if eth0]
#   sudo ./scripts/ft-exit-host.sh --verify --mode private|public [--i2p-port 14567]
#   sudo ./scripts/ft-exit-host.sh --remove
set -eu

ACTION=""
MODE="private"
I2P_PORT="0"
IPV6_IF=""

need_arg() {
  if [ "$1" -lt 2 ]; then
    echo "Missing argument for $2." >&2
    exit 2
  fi
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --apply) ACTION="apply"; shift ;;
    --verify) ACTION="verify"; shift ;;
    --remove) ACTION="remove"; shift ;;
    --mode) need_arg "$#" "$1"; MODE="$2"; shift 2 ;;
    --i2p-port) need_arg "$#" "$1"; I2P_PORT="$2"; shift 2 ;;
    --ipv6-if) need_arg "$#" "$1"; IPV6_IF="$2"; shift 2 ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
done

if [ -z "$ACTION" ]; then
  echo "Usage: $0 --apply|--verify|--remove --mode private|public [--i2p-port PORT] [--ipv6-if IFACE]" >&2
  exit 2
fi

if [ "$MODE" != "private" ] && [ "$MODE" != "public" ]; then
  echo "Mode must be private or public." >&2
  exit 2
fi

# Strictly validate I2P_PORT as unsigned decimal digits before any numeric or nft interpolation.
case "$I2P_PORT" in
  ""|*[!0-9]*)
    echo "Invalid --i2p-port value (must be an integer 0 or 1024..65535)." >&2
    exit 2
    ;;
esac

if [ "$MODE" = "public" ] && [ "$ACTION" != "remove" ]; then
  if [ "$I2P_PORT" -lt 1024 ] || [ "$I2P_PORT" -gt 65535 ]; then
    echo "Public exits require a fixed reachable I2P transport port (--i2p-port 1024..65535)." >&2
    exit 2
  fi
elif [ "$I2P_PORT" -ne 0 ] && { [ "$I2P_PORT" -lt 1024 ] || [ "$I2P_PORT" -gt 65535 ]; }; then
  echo "Invalid --i2p-port value (must be 0 or 1024..65535)." >&2
  exit 2
fi

if [ -n "$IPV6_IF" ]; then
  case "$IPV6_IF" in
    *[!A-Za-z0-9._-]*|*..*|-*)
      echo "Invalid --ipv6-if interface name." >&2
      exit 2
      ;;
  esac
fi

if [ "$ACTION" = "apply" ] || [ "$ACTION" = "remove" ]; then
  if [ "$(id -u)" -ne 0 ]; then
    echo "This action requires root privileges (run with sudo)." >&2
    exit 1
  fi
fi

render_nft() {
  cat <<EOF
table inet ft_exit {}
flush table inet ft_exit
table inet ft_exit {
  chain input {
    type filter hook input priority 0; policy drop;
    ct state established,related accept
    ct state invalid drop
    iif lo accept
    icmpv6 type { nd-neighbor-solicit, nd-neighbor-advert, nd-router-advert, packet-too-big, time-exceeded, parameter-problem } accept
EOF
  if [ "$MODE" = "public" ]; then
    cat <<EOF
    tcp dport ${I2P_PORT} accept
    udp dport ${I2P_PORT} accept
    tcp dport 80 accept
EOF
  elif [ "$I2P_PORT" -ge 1024 ] && [ "$I2P_PORT" -le 65535 ]; then
    cat <<EOF
    tcp dport ${I2P_PORT} accept
    udp dport ${I2P_PORT} accept
EOF
  fi
  cat <<EOF
  }
}
EOF
}

if [ "$ACTION" = "remove" ]; then
  if command -v nft >/dev/null 2>&1; then
    nft delete table inet ft_exit 2>/dev/null || true
  fi
  echo "Removed nftables table inet ft_exit."
  exit 0
fi

if [ "$ACTION" = "apply" ]; then
  sysctl -w net.ipv4.icmp_echo_ignore_all=1 >/dev/null
  sysctl -w net.ipv6.icmp.echo_ignore_all=1 >/dev/null 2>&1 || true
  sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1 >/dev/null

  if [ -n "$IPV6_IF" ]; then
    sysctl -w "net.ipv6.conf.${IPV6_IF}.use_tempaddr=2" >/dev/null 2>&1 || true
    sysctl -w "net.ipv6.conf.${IPV6_IF}.temp_prefered_lft=600" >/dev/null 2>&1 || true
    sysctl -w "net.ipv6.conf.${IPV6_IF}.temp_valid_lft=7200" >/dev/null 2>&1 || true
    sysctl -w "net.ipv6.conf.${IPV6_IF}.max_desync_factor=60" >/dev/null 2>&1 || true
  fi

  if ! command -v nft >/dev/null 2>&1; then
    echo "nftables (nft) is not installed. Install nftables first." >&2
    exit 1
  fi
  # Atomic table replace (no drop-window gap between delete and load).
  render_nft | nft -f -
  echo "Applied Flying Tomato silent host profile (mode=${MODE}, i2p_port=${I2P_PORT})."
  exit 0
fi

if [ "$ACTION" = "verify" ]; then
  OK=1
  [ "$(cat /proc/sys/net/ipv4/icmp_echo_ignore_all 2>/dev/null || echo 0)" = "1" ] || { echo "FAIL: net.ipv4.icmp_echo_ignore_all != 1" >&2; OK=0; }
  [ "$(cat /proc/sys/net/ipv4/icmp_echo_ignore_broadcasts 2>/dev/null || echo 0)" = "1" ] || { echo "FAIL: net.ipv4.icmp_echo_ignore_broadcasts != 1" >&2; OK=0; }
  if [ -r /proc/sys/net/ipv6/icmp/echo_ignore_all ]; then
    [ "$(cat /proc/sys/net/ipv6/icmp/echo_ignore_all 2>/dev/null || echo 0)" = "1" ] || { echo "FAIL: net.ipv6.icmp.echo_ignore_all != 1" >&2; OK=0; }
  fi
  if command -v nft >/dev/null 2>&1; then
    OUT="$(nft -n list table inet ft_exit 2>/dev/null || true)"
    echo "$OUT" | grep -q "policy drop" || { echo "FAIL: nft table inet ft_exit missing policy drop" >&2; OK=0; }
    if [ "$MODE" = "public" ]; then
      echo "$OUT" | grep -q "tcp dport 80 accept" || { echo "FAIL: port 80 notice rule missing" >&2; OK=0; }
      echo "$OUT" | grep -q "tcp dport ${I2P_PORT} accept" || { echo "FAIL: NTCP2 TCP port ${I2P_PORT} rule missing" >&2; OK=0; }
      echo "$OUT" | grep -q "udp dport ${I2P_PORT} accept" || { echo "FAIL: SSU2 UDP port ${I2P_PORT} rule missing" >&2; OK=0; }
    fi
  else
    echo "FAIL: nft command not found" >&2
    OK=0
  fi
  [ "$OK" = "1" ] && echo "OK: Flying Tomato host profile verified (mode=${MODE})." && exit 0
  exit 1
fi
