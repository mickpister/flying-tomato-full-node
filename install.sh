#!/bin/sh
# Flying Tomato full-node installer (full node container ONLY — not for phones).
# Interactive prompt (or non-interactive flags) for:
#   - Network: Live (mainnet) vs Testnet (isolated Compose project & data volume)
#   - Exit mode: Standard (none, zero host ports) | Private exit | Public exit (Decisions 1 & 2)
#   - Optional Linux silent firewall & IPv6 rotation setup (scripts/ft-exit-host.sh)
set -eu

ORIG_PWD="$(pwd)"
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname "$0")" && pwd)"

CONFIRM_PHRASE="ANYONE MAY USE THIS MACHINE'S ADDRESS AND I WILL BE HELD RESPONSIBLE FOR IT"

NETWORK=""
EXIT_MODE=""
FAMILIES=""
I2P_PORT=""
I2P_TRANSIT=""
ABUSE_CONTACT=""
APPLY_FIREWALL=""
GIVEN_CONFIRM=""
HEADLESS="0"
WITH_VM="0"
DEBIAN_RELEASE="bookworm"
DRY_RUN="0"
ENV_OUT=".env"
ENV_OUT_SET="0"

need_arg() {
  if [ "$1" -lt 2 ]; then
    echo "Missing argument for $2." >&2
    exit 2
  fi
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --network) need_arg "$#" "$1"; NETWORK="$2"; shift 2 ;;
    --exit) need_arg "$#" "$1"; EXIT_MODE="$2"; shift 2 ;;
    --families) need_arg "$#" "$1"; FAMILIES="$2"; shift 2 ;;
    --i2p-port) need_arg "$#" "$1"; I2P_PORT="$2"; shift 2 ;;
    --transit) need_arg "$#" "$1"; I2P_TRANSIT="$2"; shift 2 ;;
    --abuse) need_arg "$#" "$1"; ABUSE_CONTACT="$2"; shift 2 ;;
    --confirm-phrase) need_arg "$#" "$1"; GIVEN_CONFIRM="$2"; shift 2 ;;
    --apply-firewall) need_arg "$#" "$1"; APPLY_FIREWALL="$2"; shift 2 ;;
    --headless|--no-gui) HEADLESS="1"; shift ;;
    --with-vm) WITH_VM="1"; shift ;;
    --debian-release) need_arg "$#" "$1"; DEBIAN_RELEASE="$2"; shift 2 ;;
    --env-file) need_arg "$#" "$1"; ENV_OUT="$2"; ENV_OUT_SET="1"; shift 2 ;;
    --dry-run) DRY_RUN="1"; shift ;;
    -h|--help)
      cat <<EOF
Usage: ./install.sh [options]
  --network live|testnet        Select Live (mainnet) or Testnet (interactive prompt if omitted)
  --exit none|private|public    Exit relay mode (default: none — zero host ports)
  --families v4|v6|v4,v6        Address family for public exit (Decision 1)
  --i2p-port PORT               Fixed reachable I2P transport port (NTCP2+SSU2, Decision 2)
  --transit true|false          Relay I2P transit tunnels (default: false, Decision 2)
  --abuse CONTACT               Public exit abuse contact (§11.7)
  --confirm-phrase TEXT         Required confirmation phrase for non-interactive public exit opt-in
  --apply-firewall yes|no       Apply silent sysctl + nftables host profile (§11.6)
  --headless, --no-gui          Headless server install: disables & truncates all GUI components (TOMATO_GUI=0)
  --with-vm                     One-click install open-source QEMU/KVM, cryptsetup (LUKS2), OpenVPN/WireGuard & DINS Debian VM stack
  --debian-release bookworm|trixie  Debian Cloud image release for encrypted VM (default: bookworm)
  --env-file PATH               Output env file path (default: .env)
  --dry-run                     Write config and print docker compose command without running it
EOF
      exit 0
      ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
done

# Resolve relative --env-file against caller's working directory before changing to script dir.
if [ "$ENV_OUT_SET" = "1" ]; then
  case "$ENV_OUT" in
    /*) ;;
    *) ENV_OUT="${ORIG_PWD}/${ENV_OUT}" ;;
  esac
fi

cd "$SCRIPT_DIR"

echo "=== Flying Tomato Full-Node Setup ==="

# 1. Network choice: Live vs Testnet
if [ -z "$NETWORK" ]; then
  printf "\nSelect network:\n  [1] Live (mainnet)\n  [2] Testnet (sandbox)\nChoice [1]: "
  read -r NET_ANS || NET_ANS=""
  case "$NET_ANS" in
    2|testnet|TESTNET|t|T) NETWORK="testnet" ;;
    *) NETWORK="live" ;;
  esac
fi

if [ "$NETWORK" = "mainnet" ]; then
  NETWORK="live"
fi

if [ "$NETWORK" != "live" ] && [ "$NETWORK" != "testnet" ]; then
  echo "Invalid --network value '$NETWORK' (expected live, mainnet, or testnet)." >&2
  exit 2
fi

# 2. Exit relay choice (opt-in only; default is none / zero host ports)
if [ -z "$EXIT_MODE" ]; then
  printf "\nSelect exit relay mode:\n  [1] Standard node — no exit relay, zero host ports (default)\n  [2] Private exit — owner's containers only, silent firewall\n  [3] Public exit — opt-in pool, requires reachable I2P port & port 80 notice\nChoice [1]: "
  read -r EXIT_ANS || EXIT_ANS=""
  case "$EXIT_ANS" in
    2|private) EXIT_MODE="private" ;;
    3|public) EXIT_MODE="public" ;;
    *) EXIT_MODE="none" ;;
  esac
fi

if [ "$EXIT_MODE" != "none" ] && [ "$EXIT_MODE" != "private" ] && [ "$EXIT_MODE" != "public" ]; then
  echo "Invalid --exit value '$EXIT_MODE' (expected none, private, or public)." >&2
  exit 2
fi

if [ "$EXIT_MODE" = "private" ]; then
  if [ "$DRY_RUN" = "0" ] && [ -t 0 ]; then
    cat <<'EOF'

PRIVATE EXIT WARNING:
Only your own containers can use this exit, and they must prove they belong to you on every connection.
Sites you reach will see this machine's address. Everything that leaves here is attributable to you,
including anything malware on one of your own machines sends. This machine will not answer pings or
unsolicited connections.
EOF
    printf "Use this machine as my private exit? [y/N]: "
    read -r PRIV_OK || PRIV_OK=""
    case "$PRIV_OK" in
      y|Y|yes|YES) ;;
      *) echo "Aborted private exit opt-in."; exit 1 ;;
    esac
  fi
  FAMILIES="${FAMILIES:-v4}"
  I2P_PORT="${I2P_PORT:-0}"
  I2P_TRANSIT="${I2P_TRANSIT:-false}"
elif [ "$EXIT_MODE" = "public" ]; then
  if [ -z "$FAMILIES" ]; then
    printf "\nAddress family for public exit (Decision 1):\n  [1] IPv4 only\n  [2] IPv6 only\n  [3] Both IPv4 and IPv6\nChoice [1]: "
    read -r FAM_ANS || FAM_ANS=""
    case "$FAM_ANS" in
      2|v6) FAMILIES="v6" ;;
      3|both|v4,v6) FAMILIES="v4,v6" ;;
      *) FAMILIES="v4" ;;
    esac
  fi
  if [ -z "$I2P_PORT" ]; then
    printf "Fixed reachable I2P transport port (TCP NTCP2 + UDP SSU2) [14567]: "
    read -r PORT_ANS || PORT_ANS=""
    I2P_PORT="${PORT_ANS:-14567}"
  fi
  if [ -z "$I2P_TRANSIT" ]; then
    printf "Also relay I2P transit tunnels (notransit=false)? [y/N]: "
    read -r TR_ANS || TR_ANS=""
    case "$TR_ANS" in
      y|Y|yes|YES) I2P_TRANSIT="true" ;;
      *) I2P_TRANSIT="false" ;;
    esac
  fi
  if [ -z "$ABUSE_CONTACT" ]; then
    printf "Abuse contact for port 80 exit notice (required): "
    read -r ABUSE_CONTACT || ABUSE_CONTACT=""
  fi
  if [ -z "$ABUSE_CONTACT" ]; then
    echo "An abuse contact is required to run a public exit relay." >&2
    exit 1
  fi
  if [ "$DRY_RUN" = "0" ]; then
    if [ -t 0 ] && [ -z "$GIVEN_CONFIRM" ]; then
      cat <<'EOF'

PUBLIC EXIT WARNING:
Anyone in the network may reach the internet through your machine. Sites will see your address,
not theirs. Nobody, including you, can tell who sent a connection.
- Your machine must show a public notice on port 80 saying it is a Flying Tomato exit relay,
  with a link to the source code and your abuse contact.
- The notice does not remove your responsibility where you live or prevent blocking/takedown.
- Your machine must accept I2P connections on its transport port (NTCP2 + SSU2).
- Turning this off stops new connections within 10 minutes; pinned streams drain within 2 hours.
EOF
      case ",$FAMILIES," in *,v4,*) echo "- IPv4: Your machine has one fixed address that anyone who sees it can find again." ;; esac
      case ",$FAMILIES," in *,v6,*) echo "- IPv6: The address changes every 10 minutes, but your provider can still identify you from the address block." ;; esac
      printf "\nType exactly to confirm:\n  %s\n> " "$CONFIRM_PHRASE"
      read -r GIVEN_CONFIRM || GIVEN_CONFIRM=""
    fi
    if [ "$GIVEN_CONFIRM" != "$CONFIRM_PHRASE" ]; then
      echo "Public exit opt-in requires exact confirmation phrase (interactive prompt or --confirm-phrase)." >&2
      exit 1
    fi
  fi
else
  FAMILIES="v4"
  I2P_PORT="0"
  I2P_TRANSIT="false"
fi

# Strictly validate normalized parameters before writing .env or invoking firewall/Docker.
case "$FAMILIES" in
  v4|v6|v4,v6) ;;
  v6,v4) FAMILIES="v4,v6" ;;
  *) echo "Invalid --families value '$FAMILIES' (expected v4, v6, or v4,v6)." >&2; exit 2 ;;
esac

case "$I2P_PORT" in
  ""|*[!0-9]*) echo "Invalid --i2p-port '$I2P_PORT' (must be digits)." >&2; exit 2 ;;
esac
if [ "$EXIT_MODE" = "public" ]; then
  if [ "$I2P_PORT" -lt 1024 ] || [ "$I2P_PORT" -gt 65535 ]; then
    echo "Public exit requires --i2p-port between 1024 and 65535." >&2
    exit 2
  fi
elif [ "$I2P_PORT" -ne 0 ] && { [ "$I2P_PORT" -lt 1024 ] || [ "$I2P_PORT" -gt 65535 ]; }; then
  echo "Invalid --i2p-port '$I2P_PORT' (must be 0 or 1024..65535)." >&2
  exit 2
fi

if [ "$I2P_TRANSIT" != "true" ] && [ "$I2P_TRANSIT" != "false" ]; then
  echo "Invalid --transit value '$I2P_TRANSIT' (expected true or false)." >&2
  exit 2
fi

# Reject newlines, quotes, or '$' in abuse contact to prevent .env injection or Compose variable expansion.
case "$ABUSE_CONTACT" in
  *"
"*|*\"*|*\'*|*\$*)
    echo "Invalid characters in --abuse contact." >&2
    exit 2
    ;;
esac

if [ -n "$APPLY_FIREWALL" ]; then
  case "$APPLY_FIREWALL" in
    y|Y|yes|YES|n|N|no|NO) ;;
    *) echo "Invalid --apply-firewall value '$APPLY_FIREWALL' (expected yes or no)." >&2; exit 2 ;;
  esac
fi

ENV_FAMILIES="$FAMILIES"
if [ "$EXIT_MODE" = "none" ] && [ "$I2P_PORT" -eq 0 ] && [ "$FAMILIES" = "v4" ]; then
  ENV_FAMILIES=""
fi

PROJECT_NAME="flying-tomato-${NETWORK}"
GUI_ENABLED="1"
if [ "$HEADLESS" = "1" ]; then
  GUI_ENABLED="0"
fi
umask 077
cat >"$ENV_OUT" <<EOF
COMPOSE_PROJECT_NAME=${PROJECT_NAME}
TOMATO_NETWORK=${NETWORK}
TOMATO_GUI=${GUI_ENABLED}
TOMATO_VM_ENABLED=${WITH_VM}
TOMATO_DEBIAN_RELEASE=${DEBIAN_RELEASE}
TOMATO_EXIT_VPN_FAIL_CLOSED=1
TOMATO_EXIT_MODE=${EXIT_MODE}
TOMATO_EXIT_FAMILIES=${ENV_FAMILIES}
TOMATO_I2P_PORT=${I2P_PORT}
TOMATO_I2P_TRANSIT=${I2P_TRANSIT}
TOMATO_NOTICE_PORT=8080
TOMATO_ABUSE_CONTACT="${ABUSE_CONTACT}"
EOF

if [ "$EXIT_MODE" = "public" ]; then
  set -- -f docker-compose.yml -f docker-compose.exit.yml
  COMPOSE_FILES_DISPLAY="-f docker-compose.yml -f docker-compose.exit.yml"
else
  set -- -f docker-compose.yml
  COMPOSE_FILES_DISPLAY="-f docker-compose.yml"
fi

echo "Wrote ${ENV_OUT} (network=${NETWORK}, project=${PROJECT_NAME}, exit=${EXIT_MODE}, headless=${HEADLESS}, with_vm=${WITH_VM})."

if [ "$DRY_RUN" = "1" ]; then
  if [ "$HEADLESS" = "1" ]; then
    echo "DRY_RUN (headless): would truncate ${SCRIPT_DIR}/gui and desktop launchers (TOMATO_GUI=0)."
  fi
  if [ "$WITH_VM" = "1" ]; then
    echo "DRY_RUN (with-vm): would install qemu-system-x86 qemu-utils cryptsetup openvpn wireguard-tools nftables and verify Debian ${DEBIAN_RELEASE} nocloud QCOW2."
  fi
  echo "DRY_RUN: docker compose --env-file ${ENV_OUT} ${COMPOSE_FILES_DISPLAY} up -d --build"
  exit 0
fi

if [ "$HEADLESS" = "1" ]; then
  echo "Headless server mode selected: truncating GUI components (gui/, linux/ft-gui-linux.sh)..."
  rm -rf "${SCRIPT_DIR}/gui" "${SCRIPT_DIR}/linux/ft-gui-linux.sh" "${HOME}/.local/share/applications/flying-tomato.desktop"
fi

if [ "$WITH_VM" = "1" ] && command -v apt-get >/dev/null 2>&1; then
  echo "Installing open-source QEMU/KVM, LUKS2 cryptsetup, OpenVPN, WireGuard & nftables for encrypted Debian VM (${DEBIAN_RELEASE})..."
  sudo apt-get update
  sudo apt-get install -y qemu-system-x86 qemu-utils cryptsetup openvpn wireguard-tools nftables gnupg
fi

if [ "$EXIT_MODE" = "private" ] || [ "$EXIT_MODE" = "public" ]; then
  if [ -z "$APPLY_FIREWALL" ] && [ -t 0 ]; then
    printf "Apply silent Linux firewall (sysctl + nftables table inet ft_exit) now? [y/N]: "
    read -r APPLY_FIREWALL || APPLY_FIREWALL=""
  fi
  case "$APPLY_FIREWALL" in
    y|Y|yes|YES)
      sudo sh ./scripts/ft-exit-host.sh --apply --mode "$EXIT_MODE" --i2p-port "$I2P_PORT"
      ;;
  esac
fi

if ! command -v docker >/dev/null 2>&1; then
  if command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update
    sudo apt-get install -y docker.io docker-compose-v2
  else
    echo "Install Docker, then run this script again." >&2
    exit 1
  fi
fi

if ! docker compose version >/dev/null 2>&1; then
  echo "Docker Compose v2 plugin ('docker compose') is required." >&2
  exit 1
fi

docker compose --env-file "$ENV_OUT" "$@" build
docker compose --env-file "$ENV_OUT" "$@" up -d

if [ "$EXIT_MODE" = "public" ]; then
  echo "Flying Tomato full node (${NETWORK}) is up in PUBLIC EXIT mode (I2P port ${I2P_PORT} TCP+UDP, notice on port 80)."
else
  echo "Flying Tomato full node (${NETWORK}) is up. The container has no published IP port."
fi
echo "Issue your certificate from inside the container:"
echo "  docker compose --env-file ${ENV_OUT} ${COMPOSE_FILES_DISPLAY} exec node node server.mjs enroll YOUR_HANDLE"
