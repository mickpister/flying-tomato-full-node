<p align="center">
  <img src="logo.png" alt="Flying Tomato" width="280">
</p>

# Flying Tomato Node — Optional Zero-Knowledge Full-Node Container, Opaque PGP-Equivalent Key Server, Federated Merkle DAG & Data Swarm Relay

Version **0.01** (canonical release and wire protocol version **0.01** — Linux Reference Root). The optional always-on Dockerized full-node companion to the **[Flying Tomato](https://github.com/mickpister/flying-tomato-android)** peer-to-peer handset and native desktop/server ecosystem.

A phone is a light, serverless-capable peer that runs its own embedded I2P router and full MetaMask + Phantom Web3 wallet even with **zero servers running**. This container stays online 24/7 over I2P — with **zero published clearnet ports** by default — to route garlic hops, store opaque hybrid-sealed mailboxes, serve an opaque PGP-equivalent `FTPK` key server, maintain a federated **Merkle DAG anchored to the `05/Dec/2026` Genesis Publication Anchor**, enforce **peer-floored timestamp escalation & first-known-action (FCFS) anti-squatting**, resolve blinded `.tomato` **Decentralized Identity Naming System (DINS)** ownership records, and seed **512-byte Reed-Solomon (4+2) encrypted Data Swarm cells** while phones are asleep or offline.

This Linux full-node repository (`flying-tomato-full-node`) serves as the **canonical architectural root (`v0.01`)** across both **Mainnet (`live`)** and **Testnet (`testnet`)** deployments.

---

## What's All This Flying Tomato Business?

Ever wonder why a winged pirate tomato is hurtling straight at the surveillance Internet?

Because the modern web still forces you to trade your IP address, your DNS history, your phone metadata, and your wallet activity to centralized gatekeepers—and even legacy anonymity tools like Tor still wrestle with centralized directory authorities, single-circuit traffic correlation, plaintext local overlays, and harvest-now-decrypt-later quantum eavesdropping.

**Flying Tomato (`v0.01`)** is a rebellious, post-quantum peer-to-peer network engineered from scratch to replace that fragile stack with one cohesive, zero-IP ecosystem—where a single **24-word recovery phrase** deterministically unlocks everything you need to communicate, browse, transact, and self-host without ever leaking your network location:

- **Sovereign `.tomato` DINS Naming (Zero ICANN, Zero IP):** The **Decentralized Identity Naming System (DINS)** maps human-readable addresses like `crazymonkey.tomato` or `dins://rebel.tomato` through blinded `scrypt` tokens and a Genesis-anchored Merkle-DAG (`05/Dec/2026` *Times* Genesis Leaf-0) with dual `Ed25519 + NIST FIPS 205 SLH-DSA-SHA2-128f` proofs. Sites default to **Private** (exact-address only) or opt in to **Public Searchable** discovery via embedded ZK-Gopher search.
- **Mandatory-Garlic VoDINS Calls & Messaging:** Real-time **Voice over DINS (`ft-vodins-pq-v1`)** and messaging run *always* over zero-knowledge garlic routing with hybrid `X25519 + ML-KEM-768` (FIPS 203) ratchets and constant-rate 160-byte cover padding—no clearnet fallback, no WebRTC IP leaks.
- **Self-Healing Garlic Data Swarms:** Files, mailboxes, and `.tomato` web pages are striped into blinded 512-byte **Reed-Solomon `RS(4,2)`** shards across a three-tier weighted fair queuing mesh (`0x1098` passive / `0xe9dc` active / `0xeadd` miner).
- **Post-Quantum DeFi & Blockchain Bridge:** Two-layer **`X25519MLKEM768`** (`0x11EC`) DINS-to-IP tunneling lets your local wallet fetch Chainlink/Uniswap v3 quotes and broadcast locally signed Ethereum, Bitcoin, and Solana transactions without your IP ever touching an RPC node—and without any relay ever seeing your keys.
- **Encrypted Debian Containers & Fail-Closed 15-VPN Exit Mesh:** Spin up two-level seed-derived **LUKS2** isolated Debian virtual machines to host live `.tomato` blogs or services, and browse clearnet or Debian APT mirrors strictly through a fail-closed **Private or Public Community VPN Exit Relay** (supporting 15 API-enabled VPN providers).

Curious? Pick a browser to explore `.tomato` sites in minutes, run a full node on Linux, macOS, or Windows to strengthen the mesh, install the serverless-resilient Android client, or dive into the **39-page Technical White Paper** by **Hastiin Hóyą́**.

### Explore the Flying Tomato `v0.01` Ecosystem

| Distribution | Platform / Role | Repository |
| :--- | :--- | :--- |
| **Linux Full Node** | Canonical Root — Full Node, Encrypted 14-Workspace GUI & `--headless` Server | [`mickpister/flying-tomato-full-node`](https://github.com/mickpister/flying-tomato-full-node) |
| **macOS Full Node** | Purely Native Apple Silicon/Intel Full Node, Swift `WKWebView` GUI & Headless Server | [`mickpister/flying-tomato-full-node-mac`](https://github.com/mickpister/flying-tomato-full-node-mac) |
| **Windows Full Node** | Purely Native Windows Full Node, Edge WebView2 + DPAPI GUI & Headless Server | [`mickpister/flying-tomato-full-node-windows`](https://github.com/mickpister/flying-tomato-full-node-windows) |
| **Android Handset** | Serverless-Resilient P2P Messenger, VoDINS Phone, Data Swarm & Web3 Wallet | [`mickpister/flying-tomato-android`](https://github.com/mickpister/flying-tomato-android) |
| **Linux Browser** | Dual-Mode `.tomato` DINS, ZK-Gopher Search & Fail-Closed Exit-Relay Browser (Debian/Ubuntu) | [`mickpister/flying-tomato-linux-browser`](https://github.com/mickpister/flying-tomato-linux-browser) |
| **Windows Browser** | Native Edge WebView2 + DPAPI `.tomato` DINS & Fail-Closed Exit-Relay Browser | [`mickpister/flying-tomato-windows-browser`](https://github.com/mickpister/flying-tomato-windows-browser) |
| **macOS Browser** | Native Cocoa `WKWebView` + Keychain `.tomato` DINS & Fail-Closed Exit-Relay Browser | [`mickpister/flying-tomato-mac-browser`](https://github.com/mickpister/flying-tomato-mac-browser) |
| **Bitcoin Full Node** | Standalone Post-Quantum Bitcoin Core (`2mato1z...` / Dual-Mode P2TR+Annex) with Embedded C++20 Flying Tomato Full Node | [`mickpister/bitcoin-flying-tomato`](https://github.com/mickpister/bitcoin-flying-tomato) |
| **Technical White Paper** | 39-Page Architecture Specification & Formal Proofs by **Hastiin Hóyą́** (9 TikZ Diagrams) | [`whitepaper/flying-tomato-whitepaper.pdf`](./whitepaper/flying-tomato-whitepaper.pdf) |

---

## What Flying Tomato Is & Why It Matters

Standard Web3 wallets (MetaMask, Phantom, Rabby) leak user IP addresses and telemetry over clearnet RPCs and offer no encrypted messaging, no decentralized file swarm, and no self-hostable privacy infrastructure. Encrypted messengers (Signal, Session, Matrix) protect chat payloads but do not provide a full multi-chain Web3 wallet, third-party dApp execution environment, Reed-Solomon Data Swarm, or verifiable `.tomato` Merkle-DAG naming layer.

**Flying Tomato unifies both halves into a sovereign, serverless-first, post-quantum-ready Web3 & communications ecosystem:**
1. **Handset & peer independence (`flying-tomato-android`):** Every peer embeds `i2pd` and runs full EVM (EIP-1193/EIP-6963) + Solana (Phantom / Wallet Standard v1.0.0) Web3 wallet capabilities, Double Ratchet + X25519/ML-KEM-768 E2EE messaging, Circles, Opus voice, and encrypted file sharing directly peer-to-peer even if every full node on Earth goes offline.
2. **Zero-knowledge full-node persistence (`flying-tomato-full-node`):** When you or a community deploys this container on Mainnet or Testnet, it adds asynchronous mailboxes, blinded zero-knowledge discovery, federated `.tomato` DINS anti-squatting, encrypted swarm seeding, encrypted container backups, and optional opt-in exit/subnet routing — **without ever learning, storing, or being able to decrypt plaintext user identities, `.tomato` names, phone numbers, messages, Circle rosters, or private keys**.

---

## How Does This Compare to Existing Web3 Wallets & Infrastructure?

| Layer / Capability | MetaMask / Rabby / Phantom | Status / ENS / IPFS | Signal / Session | **Flying Tomato (`v0.01` Handset + Full-Node Root)** |
|---|---|---|---|---|
| Full MetaMask EVM + Phantom / Wallet Standard Solana Web3 Wallet | EVM or Solana (clearnet RPCs) | Partial EVM | No | **Yes** (unified BIP-44 EVM + SLIP-0010 Solana, EIP-1193/EIP-6963/Wallet Standard, ABI/EIP-712 decode, swaps) |
| Zero-Clearnet Transport (`i2pd` Garlic Routing, Zero Published Ports) | No | No (public P2P/IPs) | Session: Oxen; Signal: clearnet | **Yes** (`i2pd` inside both handset and container; NTCP2 + SSU2, zero host ports by default) |
| Post-Quantum Encryption & Ownership Proofs | No | No | Signal: PQXDH | **Yes** (X25519 + **ML-KEM-768** FIPS 203 + **SLH-DSA-SHA2-128f** FIPS 205) |
| Opaque PGP-Equivalent Full-Node Key Server (`FTPK` / RFC-4880 CRC-24) | No | Public keys on-chain | Centralized/blinded | **Yes** (`ftpk-pgp-v1`, ~238 B framing, strict `TAG_SIG` final subpacket, zero plaintext on disk) |
| Clean `.tomato` / `sub.xyz.tomato` DINS + `05/Dec/2026` Genesis Merkle DAG | Public ENS / SNS | Public ENS | No | **Yes** (PCH `.to ma to` magic bits, blinded `scrypt` DAG tokens, SHA-256 Leaf-0 Merkle proofs, peer-floored FCFS anti-squatting) |
| Encrypted 512 B Reed-Solomon (4+2) Data Swarm Seeding + Private Local Mirror | No | Public IPFS (exposes CIDs/IPs) | No | **Yes** (client-side AES-256-GCM + RS(4,2) 2-shard loss + single-shard poisoning recovery + unannounced local mirror + encrypted `.ftx` migration) |

### Engineering Verification Status (`v0.01`)
All protocol primitives, strict curve verifiers, zero-knowledge Schnorr verifiers, federated Merkle-DAG defenses, RS(4,2) Data Swarm recovery, distributed `portd`/BLS/RLN/exit engines, Mainnet & Testnet parity checks, and **15 automated test suites (`111` active passing tests, `0` failures)** pass end-to-end in this tree. Mainstream multi-region production rollout still benefits from independent third-party cryptographic review and long-duration live `i2pd` soak testing.

---

## Precisely How the Full Node Works (Cryptographic & System Architecture)

1. **Zero-Exposure Container Runtime (`Dockerfile`, `docker-compose.yml`, `i2pd.conf`, `tunnels.conf`):**
   - Runs as non-root `USER i2pd` with `init: true`, `cap_drop: [ALL]`, `no-new-privileges: true`, `logging: driver: none`, and an internal `HEALTHCHECK` against `127.0.0.1:8787/v1/health`.
   - `server.mjs` binds strictly to `127.0.0.1:8787` and communicates solely with the local `i2pd` SAM bridge (`127.0.0.1:7656`, `ntcp2.enabled = true`, `ssu2.enabled = true`, `bandwidth = L`). Zero host ports are published in standard mode (`docker-compose.yml`).
2. **Strict Identity, Curve Validation & Capability Security (`contract.mjs`, `zk.mjs`, `nodeid.mjs`, `server.mjs`):**
   - **Strict Ed25519 Verification (`verifyEdStrict`, `isValidEdPub`):** Rejects small-order torsion points, identity points, and malleable non-canonical signatures (`zip215: false`) across every node identity, epoch chain, handshake, key card, discovery record, RSAC capability, and DINS certificate.
   - **Canonical Serialization & Anti-Prototype-Pollution (`canon`, `parseJsonSafe`, `capabilityBodyHash`):** Strips `__proto__`/`constructor`/`prototype` safely while hashing capability request bodies against exact keys so prototype-pollution omission bypasses are impossible.
   - **Constant-Time Token & Nonce Checks:** Admin token comparisons use `timingSafeEqual` on SHA-256 digests; RSAC single-use nonces are persisted atomically (`rsac-nonces.json`) with bounded expiry and per-scope verification (`17` scopes).
   - **Verify-Before-Decrypt:** Sealed keyserver records (`openKeyRecord`) and FTPK PGP blocks (`verifyPgpKeyBlockOuter`) verify outer Ed25519 signatures and framing strictly *before* running AEAD decryption.
   - **Strict `secp256k1` ZK-Roll Verification (`zk.mjs`):** Validates exact 141-byte commitment / 65-byte Schnorr proof lengths, strict lowercase hex, and non-zero scalar bounds (`0 < s < n`).
3. **PCH Magic-Bit `.to ma to` Schema & Immutable `05/Dec/2026` Genesis Anchor (`dins-cert.mjs`, `fednet.mjs`):**
   - Consolidating the frozen 20-byte PCH header (`50430001e86b14631e111a88c4deeb09133ed9f7`) via `TOMATO_ALPHABET` + `TOMATO_TLD_VECTOR` deterministically decodes `["to", "ma", "to"]` → `.tomato`.
   - Permanent pre-launch anti-backdating Genesis Publication Anchor:
     ```text
     STATEMENT           = "The Times 05/Dec/2026 Q-Day: are AI and quantum computing about to break the internet?"
     H1                  = SHA-512(PCH_HEADER_BYTES)
                         = e5003c3a32c9a260654053e5e802063d9483deaf180ea55569f9cddcbdef0842
                           ac7be9d4ec85a4f88a3b3f7d9369e9289ddc82d115ff6789830cb3b781bd0945
     GENESIS_ANCHOR      = SHA-512(SHA-512(H1 || UTF8(STATEMENT)))
                         = 6d8d8c4e02d96f809f3c7f4063ef736135c97ce3907e02203f59667efe43b753
                           957ac8921ccd0397bbf8a9f40ed3435419bb244dac10b6c8f8a3fb79b58b1b16
     MERKLE_GENESIS_ROOT = SHA-256(GENESIS_ANCHOR)
                         = 4c0d1f4e50228ec5f67fa2dab0b4c1b54ee8968c04de2f86c88a8586a470b62e
     ```
   - Every DAG entry (`genesis`, `chain`, `observed`, `keys`, `disc`, `withdraw`, `sealed-keys`, `dins-cert`) is committed into a cached, RFC-6962 domain-separated **SHA-256 binary Merkle tree** whose **Leaf 0 is permanently pinned to `MERKLE_GENESIS_ROOT`** with strictly right-hand sibling verification and explicit `expectedRoot` binding.
4. **Network-Wide Timestamp Escalation & Peer-Floored FCFS Consensus (`fednet.mjs`, `nodeid.mjs`):**
   - Each container signs a Genesis record and rotates an Ed25519 epoch key every 7 days (`EPOCH_MS`), chaining each epoch (`n -> n+1`) and rejecting non-monotonic timestamps, u32 epoch overflows, or out-of-bounds epoch indices.
   - **First-Known-Action (FCFS) Conflict Resolution:** A container's own self-claimed genesis timestamp is never trusted alone to win a conflict against an established peer. Effective first-seen time is **floored by independent signed `observed` records from joined peers** (`observed.at` bound within `NODE_SKEW_MS` of the stamping epoch). A rogue backdating container joining later cannot outrank an already-observed honest claim.
   - **Anti-Censorship & Topological Sync:** Non-`disc` DAG entries reject `body: null` (preventing null-body censorship of `keys`, `dins-cert`, `sealed-keys`, or `chain` entries). Peer sync pulls entries in topological `seq` order, enforces parent-before-child ordering, and drains waiting children deterministically once parents arrive.
   - **Stand-Alone Isolation:** `onJoin()` refuses to publish peer chains for unjoined/standalone callers; transitive `A <-> B <-> C` replication admits verified chains across joined federations.
5. **Opaque PGP-Equivalent Key Server & Blinded `.tomato` DINS (`dins-cert.mjs`, `server.mjs`, `fednet.mjs`):**
   - `ks-put`/`ks-find` and `dins-bind`/`dins-resolve` store canonical `ftpk-pgp-v1` packets (~238 B OpenPGP-class framing + authentic RFC-4880 CRC-24, strict `TAG_SIG` final-subpacket enforcement, optional `pqPubHash` pinning in parental identities, and server-side canonicalization preventing armor substitution or unsigned field injection).
   - The container verifies ONLY outer framing, CRC-24, `>= 05/Dec/2026` timestamp floor, network ID, and per-token Ed25519 signature — **never decrypting or seeing inner key material or plaintext `.tomato` addresses** — while enforcing peer-floored FCFS anti-squatting (`409`) across both `ftpk-pgp-v1` and `cert-v1` formats.
6. **512-Byte Reed-Solomon (4+2) Data Swarm, Local Mirror & Portable `.ftx` Archives (`swarm.mjs`, `mirror.mjs`, `portable.mjs`):**
   - Pieces (`<= 479,400 B`) are striped into 512-byte cells (42 B header + 470 B payload, 4 data + 2 parity shards per stripe). `readCell()` strictly validates header bounds (`shard < 6`, `stripes >= 1`, `stripe < stripes`, `payloadLen <= MAX_PAYLOAD`), and `recover()` performs **parity-checked subset reconstruction** so a single poisoned shard among 5–6 received shards is detected and recovered cleanly alongside mandatory SHA-256 verification.
   - `mirror.mjs` stores unannounced local backups with atomic index writes (`0600`), full Merkle block hash verification on restore, and safe orphan garbage collection that **aborts without deleting any blocks** if any live root is corrupted.
   - `portable.mjs` exports/imports the entire data directory (including `dag/`, `names/`, and `sam.key`, excluding host-specific `i2p/`, `i2p-runtime.conf`, `*.tmp`, and `*.ftx`) sealed with AES-256-GCM under the owner's derived key, validating the full manifest into a staging directory before atomically swapping so a failed import never damages existing data.
7. **Traffic, Garlic Routing, Voice Relay & Distributed Exit Security (`server.mjs`, `relay.mjs`, `distributed.mjs`, `portd.mjs`, `runtime.mjs`):**
   - **Garlic Routing & Leak Defense:** `POST /v1/garlic` enforces the frozen `LEAK` regex plus additive `LEAK_EXTRA` defense-in-depth, caps exit deliveries at 256 KB and total mail storage at 64 MB, validates `.b32.i2p` / I2P next-hop destinations strictly (blocking clearnet domains, IPs, and CRLF injection), and uses prototype-safe JSON parsing.
   - **Voice Relay (`relay.mjs`):** Bounds active rooms, enforces per-probe timeout (`30 s`) and concurrent upload-sink cap (`4`), rejects forged ACKs for untransmitted chunks, and prevents slow-drip probes from poisoning persisted relay capacity to `0` slots.
   - **Distributed Protocol, `portd` & Opt-In Exit Relays (`distributed.mjs`, `portd.mjs`, `runtime.mjs`):**
     - **BLS12-381 Threshold Beacons & TOFU Pinning:** Verifies 5-of-7 threshold BLS12-381 round beacons with subgroup checks, TOFU `groupPk` pinning (overridable via `TOMATO_BEACON_GROUP_PK`), and strict monotonic round rollback rejection.
     - **RLN Spam Prevention & Fail-Closed Public Exits:** Rejects identity/zero points, handles `x2 === x1 (mod r)` safely without `FR.inv(0)` crashes, and fails closed (`rln-root-unavailable`) if no valid 32-byte hex RLN root is configured (`portd.currentRlnRoot()` / `TOMATO_RLN_ROOT`).
     - **SSRF & Egress Protection (`isDeniedEgressHost` / `isDeniedEgressIp`):** Blocks loopback, RFC1918, link-local/IMDS (`169.254.169.254`), ULA, IPv4-mapped IPv6 (`::ffff:`), NAT64 (`64:ff9b::`), octal/hex/decimal integer IP encodings, and re-verifies resolved DNS A/AAAA records prior to dialing — without false-blocking legitimate domains like `fda.gov` or `fdic.gov`.
     - **Storage Proofs & Sandboxed WASM Compute:** `buildSwarmCellMerkle` / `verifySwarmCellProof` numerically sorts >10-stripe pieces and binds leaf index + sibling side bits; `runDeterministicWasmJob` isolates untrusted WASM payloads inside a `Worker` thread with strict timeout termination, memory limits, and BigInt-safe result serialization.
     - **SessionBridge & Port Access Isolation:** Authenticates `lastAck` frames, prevents resume replay, bounds `seenSeqs`, hides `contacts`-scoped ports from unauthenticated `resolvePort`, and accepts both snake_case (`s`, `svc_tok`) and camelCase (`subnet`, `svcTok`) parameters with case-insensitive hex normalization.

---

## Cryptographic, Architectural & Integration Corrections Baked Into `v0.01`

Every subsystem in this root build has undergone a multi-specialist cryptographic, architectural, and full-stack compilation/integration review and includes the following verified guarantees:

- **Identity & Handshake Hardening:** Strict canonical Ed25519 verification (`zip215: false`) rejecting small-order/identity public keys; X25519 all-zero shared-secret rejection; constant-time admin token validation; persistent RSAC nonce replay protection; `capabilityBodyHash` hardening against `__proto__` omission; `kemPub` strictly unified to even-length `<= 3200` hex across `/v1/keys`, `/v1/handshake`, `/v1/discover`, and federated `verifyRecord`; `POST /v1/keys` validates federation conflicts *before* mutating `handles.json`.
- **Ledger, Genesis & FCFS Consensus Hardening:** Leaf-0 `MERKLE_GENESIS_ROOT` strictly verified to use right-hand siblings only with explicit `expectedRoot` checking; `stampOk` bounds-checked against missing epochs before reading `e.start` (preventing `TypeError` throwbacks); `openNodeBulb` rejects negative epoch indices; u32 epoch overflow rejected in `verifyEpochKeyringCert`; non-`disc` `body: null` censorship blocked in `admitEntry`; `observed.at` bound within `NODE_SKEW_MS` of stamping epoch; `onChange` withdrawal boundary aligned to `<=` matching `fednet.mjs`; topological `seq`-ordered peer sync with deterministic waiting-queue drain; `ks-put` v1 strips unsigned `commitment`/`proof` fields; `dins-cert.mjs` verifies anchor `tld`, supports optional `pqPubHash` in parental identities, and forwards `expectedPqPubHash` in `openDinsRecord`.
- **Swarm, Mirror, Portability & Relay Hardening:** `swarm.mjs` enforces strict header bounds, single-shard poisoning recovery via parity-checked subsets, and removes unreachable dead code; `mirror.mjs` verifies block hashes on restore and aborts GC on corrupted roots; `portable.mjs` excludes nested `.tmp`/`i2p-runtime.conf`, preserves target data atomically on failed import, and uses collision-safe export filenames; `relay.mjs` rejects forged ACKs for unsent chunks and guards against 0-slot probe poisoning; `names.mjs` returns `kept: "known"` on duplicate peer imports, aligns `names.kind` with `fednet.registerKind`, and advances `pullNames` cursors cleanly.
- **Distributed, Exit, Runtime & Transport Hardening:** `ExitRelayEngine` wired to `portd.currentRlnRoot()`, fixes `hopIndex: 0` coercion, propagates `replyHopIndex`/`replySeq`, lowercases `listedHosts`, and fails closed when no RLN root is set; `queryI2pReachability` rejects `null`/empty I2PControl values (preventing `Number(null) === 0` false IPv6 reachability); `serveLines`, `samHttp`, `samLine`, and `listen()` attach immediate socket/server `'error'` listeners preventing `ECONNRESET`/`EPIPE` crashes; `portd` normalizes hex case across `subnetAdd`/`subnetDrop`/`portOpen`/`portClose`/`portAccess`, validates `families` arrays cleanly (`400`), persists pruned LSAs (`pruneDeadLsas`), wires `TOMATO_ABUSE_CONTACT`, and exposes `mode: "exit-revoke"`; `runDistributedRoundCheck` probes live `checkNoticeEndpoint()` when running; HTTP routes map missing backups (`404`), oversized `PUT /v1/site` payloads (`413`), and malformed archives (`400`) cleanly instead of returning HTTP `500`.
- **DevOps, Scripts & Mainnet/Testnet Parity:** `install.sh` resolves `--env-file` before `cd`, validates `--network live|mainnet|testnet`, `--exit`, `--families`, `--i2p-port`, `--transit`, `--apply-firewall`, blocks `.env` injection and `$` interpolation in `--abuse`, enforces `--confirm-phrase` for non-interactive public exits, writes `.env` with `umask 077`, and keeps default standard nodes on `/opt/flying-tomato/i2pd.conf`; `scripts/ft-exit-host.sh` enforces strict POSIX port/interface validation, atomic `table/flush/table` `nft -f -` replacement, IPv6 PMTUD + `max_desync_factor=60`, and IPv6 ICMP verification aligned with `distributed.mjs:buildHostProfile`; `docker-compose.yml` & `docker-compose.exit.yml` forward all `TOMATO_*` environment variables identically for both Mainnet and Testnet and default `TOMATO_SKIP_HOST_PROFILE_CHECK=true` on the cap-dropped public-exit overlay.

---

## Mainnet (`live`) & Testnet (`testnet`) Parity

Both **Mainnet (`TOMATO_NETWORK=live`, alias `mainnet`)** and **Testnet (`TOMATO_NETWORK=testnet`)** execute the **exact same hardened `v0.01` cryptographic, ledger, swarm, and runtime codebase** with strict operational isolation:

| Dimension | Mainnet (`live` / `mainnet`) | Testnet (`testnet`) |
|---|---|---|
| Compose Project | `flying-tomato-live` | `flying-tomato-testnet` |
| Data Volume / State | Isolated Docker volume (`tomato` under `flying-tomato-live`) | Isolated Docker volume (`tomato` under `flying-tomato-testnet`) |
| `/v1/health` `networkMode` | `"live"` | `"testnet"` |
| Cryptographic Core, Genesis Anchor, Merkle DAG, Swarm, Exit & Leak Filters | Full `v0.01` hardened stack | Identical full `v0.01` hardened stack |
| Non-interactive Setup | `sh install.sh --network mainnet --exit none` | `sh install.sh --network testnet --exit none` |

---

## Repository Layout (Linux Full-Node Root `v0.01`)

```text
server.mjs       HTTP-over-I2P route handler (all 26 frozen routes + /v1/discover modes + CLI)
fednet.mjs       Federated Merkle DAG, 7-day rotating epochs, cached SHA-256 Merkle tree, peer-floored FCFS
dins-cert.mjs    Byte-identical PCH .to ma to schema, 05/Dec/2026 Genesis Anchor, Merkle tree & FTPK key blocks
nodeid.mjs       Byte-identical node genesis, strict Ed25519 epoch chains, node bulbs, path verification & keyserver
contract.mjs     Byte-identical shared limits, blinded scrypt tokens, signed lines, mailbox PoW & RSAC scopes
protocol.mjs     Byte-identical frozen route list (26 routes, VERSION = "0.01")
swarm.mjs        Byte-identical 512-byte RS(4,2) cells, parity striping, poisoning-resilient SHA-256 recovery
zk.mjs           Verify-only secp256k1 zkroll Schnorr verifier (141 B commitment / 65 B proof)
names.mjs        Legacy v1 single-label blinded DINS registry
mirror.mjs       Atomic private local Merkle backup tree with fail-safe orphan block garbage collection
portable.mjs     AES-256-GCM encrypted .ftx container export/import (including dag/ and names/)
relay.mjs        Bounded voice call relay with probe timeout, ACK validation, and up-probe concurrency caps
distributed.mjs  Full-node distributed protocol engine (3DH links, WFQ, BLS beacon, RLN, SSRF-hardened exits)
portd.mjs        Full-node DINS subnet, port lifecycle, LSA routing, beacon, audit & exit daemon
runtime.mjs      Live runtime daemons (I2PControl reachability, notice server, SAM tunnels, exit relay, Worker WASM)
Dockerfile       Hardened non-root i2pd + Node.js 22 image with npm ci --omit=dev, HEALTHCHECK, and .dockerignore
docker-compose.yml / docker-compose.exit.yml / i2pd.conf / tunnels.conf / install.sh / scripts/ft-exit-host.sh
tests/           15 unit, governance, security, distributed, E2E simulation & crypto/integration audit suites
docs/robustness/ ANCHOR.json (release 0.01), CHANGELOG.md, SCHEMATIC.md, WORKPLAN.json
```

---

## Install & Run (Linux / Docker)

A Linux host with Docker (`docker compose` v2):

```sh
sh install.sh
```

The script installs Docker when `apt-get` is present, prompts for **Live (mainnet)** vs **Testnet (sandbox)** and standard vs opt-in exit mode, writes a `0600` `.env`, builds the image, and starts the container. Compose does not publish any host port in standard mode (`docker-compose.yml`); opt-in public exit mode uses `docker-compose.exit.yml`. The router inside the container has no HTTP proxy, no SOCKS proxy, no UPnP, and no control port facing the host.

Non-interactive examples:

```sh
# Standard zero-port Mainnet full node
sh install.sh --network mainnet --exit none

# Standard zero-port Testnet full node (isolated project & volume)
sh install.sh --network testnet --exit none --env-file .env.testnet
```

Print the admin token:

```sh
docker compose exec node node server.mjs token
```

Paste the token and the garlic destination into the **Node** screen of the Flying Tomato app.

Enroll the handle you already use (`docker compose exec node node server.mjs enroll <handle>`):

```sh
docker compose exec node node server.mjs enroll yourhandle
```

A phone holding that certificate does not pay the network fee to open a thread or a shop on the container it seeds. Everyone else still pays.

### Environment Variables Reference

| Variable | Default | Purpose |
|---|---|---|
| `TOMATO_NETWORK` | `live` | `live` (mainnet) or `testnet` (isolated sandbox) |
| `TOMATO_DATA` | `/data` | Persistent data directory (`keys/`, `dag/`, `swarm/`, `mirror/`, `dist/`, `i2p/`) |
| `TOMATO_SWARM_MAX` | `536870912` (512 MB) | Default swarm cell storage cap (overridden by RSAC `swarm.json`) |
| `TOMATO_UPLOAD_KBPS` | *(unmeasured)* | Optional operator upload bandwidth override for voice relay slots |
| `TOMATO_EXIT_MODE` | `none` | `none` (default zero-port), `private`, or `public` (opt-in overlay) |
| `TOMATO_EXIT_FAMILIES` | *(empty; `v4` in exit overlay)* | `v4`, `v6`, or `v4,v6` for opt-in exit transport |
| `TOMATO_I2P_PORT` | `0` (`14567` in exit overlay) | Fixed reachable I2P NTCP2+SSU2 transport port (`1024..65535`) |
| `TOMATO_I2P_TRANSIT` | `false` | Enable/disable I2P transit tunnels in runtime-generated `i2p-runtime.conf` |
| `TOMATO_NOTICE_PORT` | `8080` | Internal port for the port-80 public exit notice server |
| `TOMATO_ABUSE_CONTACT` | *(empty)* | Operator abuse contact for opt-in public exit notices |
| `TOMATO_BEACON_GROUP_PK` | *(TOFU pinned)* | Optional 96-byte BLS12-381 G2 group public key hex for threshold round beacons |
| `TOMATO_AUDITOR_KEYS` | *(empty)* | Comma-separated 32-byte Ed25519 hex public keys authorized for exit spot audits |
| `TOMATO_RLN_ROOT` | *(empty — fail closed)* | 32-byte hex RLN membership Merkle root for live `FT1 exit-pub` circuits |
| `TOMATO_I2PCONTROL_PORT` / `_HTTPS` / `_PASSWORD` | `7650` / *(auto)* / `itoopie` | Localhost-only I2PControl JSON-RPC reachability polling settings |
| `TOMATO_SKIP_HOST_PROFILE_CHECK` | `false` (`true` in exit overlay) | Skip in-container `nft` check when host firewall is applied externally via `scripts/ft-exit-host.sh` |

### Server-Side Tests & Simulation Suites

```sh
npm ci
npm test   # runs all 15 suites (111 active tests passing, 0 failures):
           # server, http, governance, version, rsac, names, federation, relay,
           # security-hardening, dins-pgp-keyserver, sim-swarm-e2e, sim-federated-dins,
           # distributed-subnet-exit, live-runtime, and crypto-arch-audit
```

---

## Routes

The phone and this container share one list, in `protocol.mjs`. A route that exists on only one side is a defect.

| Method | Path | What it is |
|---|---|---|
| GET | `/v1/health` | Version (`0.01`), `networkMode` (`live`/`testnet`), route count, cached DAG Merkle root & `05/Dec/2026` Genesis Anchor |
| GET | `/v1/card` | This node's public keys, destination, genesis, current epoch, and signed PCH node bulb |
| POST | `/v1/enroll` | Seed certificate for a handle |
| POST | `/v1/handshake` | A phone signs its handle and public key |
| GET | `/v1/keys/:edPub` | One public card |
| POST | `/v1/keys` | Store a public card |
| PUT | `/v1/site/:name` | Save a `dins://` page (`<= 479,400 B`) and stripe it |
| GET | `/v1/site/:name` | Read that page |
| GET | `/v1/dins/:name` | How many of that page's cells this node holds (or blinded 64-hex token lookup) |
| POST | `/v1/swarm` | Store a 512 B cell or stripe a piece (`<= 479,400 B`) |
| GET | `/v1/swarm/:id` | The cells this node holds for that piece |
| GET | `/v1/rarest` | The piece a peer should copy next |
| POST | `/v1/score` | Rank hops. A score is not an address |
| POST | `/v1/mailbox` | Leave a cell for a handle (`edPub`), or relay a signed wire item |
| GET | `/v1/mailbox` | Take what is waiting (owner-signed, ack-based) |
| POST | `/v1/storm` | Bandwidth cloves, Clove Type 7 certified PCH starts, and piece cloves to store |
| POST | `/v1/assemble` | Rebuild a piece from cells (parity-checked & SHA-256 verified) |
| POST | `/v1/garlic` | Peel one layer and forward (`.b32.i2p` / I2P destination only), or deliver (`<= 256 KB`) |
| POST | `/v1/discover` | Zero-knowledge discovery, DAG sync, opaque `FTPK` key server, blinded `.tomato` DINS & distributed modes |
| GET | `/v1/seed` | Disk budget and file count |
| POST | `/v1/seed/budget` | How much disk this node may seed |
| POST | `/v1/seed/list` | Names, piece IDs, sha256, seeding challenges, and `portd`/exit admin modes |
| POST | `/v1/seed/file` | Seed an encrypted file (multi-piece striped into `DATA/swarm/`) |
| POST | `/v1/seed/drop` | Stop seeding a name |
| POST | `/v1/seed/mirror` | Private local backup, manifest comparison, encrypted `.ftx` export/import |
| POST | `/v1/seed/restore` | Read that backup back. Admin token or `mirror` owner capability |

Live files are seeded over DINS / Swarm. The mirror is a second copy on this same disk, chunked into an atomic local Merkle tree with fail-safe orphan block garbage collection. The root hash is not returned, not written next to the public key, and not announced to any public IPFS network. There is no IPNS name.

## Remote control from the owner's phone (RSAC)

On the Node screen, press "Register this phone as owner" with the admin token once. The container stores only the phone's public key (`rsac.json`). The key comes from the recovery phrase, so the same phrase on a new phone is the same owner.

After that, each change from the phone carries a capability instead of the admin token: signed by the owner key, for one scope, this container, one route and the exact body, with an expiry of minutes and a nonce the container spends (`rsac-nonces.json`). The admin token keeps working everywhere it worked before. Registering an owner needs the admin token; a capability cannot name a new owner.

| Scope | Where |
|---|---|
| `health` | `POST /v1/seed/list` with `mode: "health"` and `POST /v1/discover` with `mode: "compute-pull"` |
| `seeds` | `/v1/seed/budget`, `/v1/seed/list`, `/v1/seed/file`, `/v1/seed/drop` |
| `swarm-size` | `POST /v1/seed/budget` with `mode: "swarm"`. Saved in `swarm.json`; it wins over `TOMATO_SWARM_MAX`, so the service grows without a shell |
| `names` | `PUT /v1/site/:name` (add a `dins://` name), and with `mode: "drop"` (take it off) |
| `mirror` | `/v1/seed/mirror`, `/v1/seed/restore`, and modes `manifest`, `archive` and `import` |
| `export` | `POST /v1/seed/mirror` with `mode: "export"` |
| `enroll` | `POST /v1/enroll` for a handle |
| `join` | `POST /v1/discover` with `mode: "peers"` (the join list) or `mode: "sync"` |
| `subnet.add` / `subnet.drop` | `POST /v1/seed/list` with `mode: "subnet-add"` / `"subnet-drop"` (DINS subnet tree on this container) |
| `port.open` / `port.close` / `port.access` | `POST /v1/seed/list` with `mode: "port-open"` / `"port-close"` / `"port-access"` (`portd` tunnel lifecycle & access control) |
| `exit.private` / `exit.public` / `exit.disable` / `exit.policy` | `POST /v1/seed/list` with `mode: "exit-private"` / `"exit-public"` / `"exit-disable"` / `"exit-policy"` / `"exit-refresh"` / `"exit-revoke"` (opt-in full-node exit relay; never runs on phones) |

The signed line is `lines.capability` in `contract.mjs`.

Ownership is possession of the 24 words. The owner key is derived from them, so a phone restored from the same phrase already is the owner: "Reconnect as owner" on the Node screen needs no admin token. An unlocked phone without the phrase is not the owner. There is no handover and no way to sign ownership over to another key; the admin token can register a different key, and whoever holds the admin token controls the host anyway.

## Comparing two containers

`POST /v1/seed/mirror` with `mode: "manifest"` returns each shared file and private backup with its sha256 and size, and one hash over the list. `/v1/seed/list` carries each file's sha256 as `id` and its swarm `pieces`. The Node screen compares two of your containers and says "In sync" or lists each difference.

## Moving a container

```sh
docker compose exec node node server.mjs export /data/exports/move.ftx
docker compose exec node node server.mjs archive /data/exports/move.ftx   # prints the archive id
# copy move.ftx to the new host's data volume, then on the new host:
docker compose run --rm node node server.mjs import /data/move.ftx <unlock code> [--replace]
```

The Node screen can also start an export ("Export container"); the file lands in `/data/exports/` inside the container volume. The archive holds the whole data directory (including `dag/`, `names/`, and `sam.key`, so the garlic destination and Merkle ledger move with it) except the router's own `i2p/` folder, `i2p-runtime.conf`, `*.tmp`, and `*.ftx`. It is sealed with AES-256-GCM under a key agreed with the owner phone's key, so the host never holds anything that opens it. On the phone, "Show unlock code" turns the archive id into the code the import needs; only the recovery phrase can make it. The import opens every segment, checks every file against the archive's manifest in a staging directory before swapping anything, and verifies again after the move. `node server.mjs manifest` prints the data directory's manifest hash on either host.

The phone can also restore without the CLI. Copy the archive into the new container's data folder (for example `exports/move.ftx`), register the phone there with the new admin token, and press "Restore archive" on the Node screen. The phone reads the archive id (`POST /v1/seed/mirror {mode: "archive", file}`), makes the unlock code from the phrase, and sends `{mode: "import", file, unlock}` with an owner capability. The container checks the manifest, swaps its data and restarts (Compose's `restart: unless-stopped` brings it back) as the old container, with the old address. Without the owner's capability, or with another phrase's code, nothing changes. Archives (`*.ftx`) are never part of the data an archive covers.

## What this node will not store

Private keys, the 24 words, a PIN, plaintext `.tomato` addresses on blinded DINS records, or any record that contains an IP address, an email name, a PHP tag, a Flash type, or script/URL injection (enforced by the frozen `LEAK` filter + additive `LEAK_EXTRA` defense). A hop peels one layer. It learns the next destination. It does not learn the message inside the remaining layers, and it does not forward to an IP address.

## Handshake

A phone signs:

```text
flying-tomato-handshake-v1|<nonce>|<handle>|<ed25519 public key>
```

`POST /v1/handshake` checks that strict Ed25519 signature, validates `xPub`/`kemPub` (`<= 3200` even-length hex)/handle bounds, stores the public card, and returns the seed certificate.

A `dins://` site name is 3 to 32 letters, numbers, or hyphens. It does not resolve on the clearnet. Certified `.tomato` / `sub.xyz.tomato` records travel through `dins-bind` / `dins-resolve` as blinded `ftpk-pgp-v1` packets in the federated Merkle DAG.

## Running it

**Persistent destination.** The I2P key is kept in `sam.key` in the data directory, so the garlic address and every certificate survive a restart. If you move the container, move the data directory with it.

**Live (Mainnet) vs. Testnet & opt-in exit installer (`./install.sh`).** Running `./install.sh` prompts you to choose **Live (mainnet)** or **Testnet (sandbox)** (isolating each into its own Docker Compose project and volume via `TOMATO_NETWORK=live|testnet`) and whether to run as a standard zero-port node (default), a silent **private exit**, or an opt-in **public exit** (using `docker-compose.exit.yml` to expose only the fixed I2P NTCP2+SSU2 transport port and the required port-80 notice page, with optional `scripts/ft-exit-host.sh` `sysctl` + `nftables` firewall setup and live I2PControl reachability polling via `runtime.mjs`). All options also work non-interactively via CLI flags (`./install.sh --help`).

**Disk.** `TOMATO_SWARM_MAX` caps the bytes of swarm cells this node keeps (default 512 MB). `TOMATO_DATA` names the data directory (default `/data`).

**Mailbox.** A box is addressed by its owner's ed25519 public key (`edPub`), never by a name or a number. Leaving a cell needs a valid 512-byte swarm cell and a 12-bit work proof. Reading needs the owner's signature over a fresh time. Cells stay until the owner names them in `ack=` on a later read, so a lost reply loses nothing. 256 cells per box, kept 7 days.

**Discovery.** `POST /v1/discover` keeps its base `0.01` behaviour (verified with real `zkroll` Schnorr proofs) when no `mode` is sent. The modes are:

| mode | What it does |
|---|---|
| `put` | Store a signed record: two blinded tokens (name, number), a commitment and a zero-knowledge proof bound to this container's key and the time. Listed records carry a public card; private records carry two sealed copies that open only with the exact name or number. A name or number belongs to the first key that proved it. |
| `find` | Exact lookup by blinded token, or by key (never returns private/unlisted records on unblinded `ed` lookup). |
| `roster` | Listed people only, with online state from this container's clock. |
| `beat` | Signed "still here" (monotonic timestamp enforced). |
| `drop` | Signed removal (replayed records with older timestamps refused). |
| `name-info` | This container's signed first-seen time, whether it stands alone or joined others, and how many of its 10 dins names are left. |
| `name-put` | Register a legacy v1 dins name (`dins://plane.tomato`): blinded token, owner-signed binding with child hash, a zero-knowledge proof bound to this container, and a card sealed under the name. At most 10 names per container in total. |
| `name-find` | A name record by blinded token; the same answer as `GET /v1/dins/<token>`. |
| `name-import` | A name record from a joined container, checked again in full. First seen wins a conflict. |
| `name-export` | The name records this container accepted itself, for joined containers that pull. |
| `join` | A peer container says hello: its epoch chain and a PCH node bulb bound to the request. It is joined only if this container's operator listed its destination; otherwise it waits under "asking to join". |
| `have` | Ids (sha256) of the public records this container holds, after a cursor. Never a private record. |
| `get` | Those records by id, each with the first-seen stamp of the container that first took it. |
| `chain` | The verified epoch chain of a node this container knows. |
| `peers` | The join list. Admin token or a `join` capability. `add`, `remove`, `standalone`. |
| `sync` | Pull new records from every listed peer now (it also runs every 10 minutes). Admin token or a `join` capability. |
| `path` | The ledger path from an entry back to a genesis (headers, the genesis, the stamping nodes' chains, cached SHA-256 Merkle proof pinned to `MERKLE_GENESIS_ROOT`, and peer-floored first-seen), for a phone to check. |
| `first-seen` | When a node (`nodePub`) or a device (`edPub`) was first seen, as joined peers counted it. |
| `ks-put` | Put a sealed key-server record (v1 or canonical opaque PGP-equivalent `ftpk-pgp-v1` block): found by a blinded token and opened only by someone who knows the `@name` or number through the introduction process. |
| `ks-find` | The opaque sealed key block under a key-server token. |
| `dins-bind` | Admit a blinded opaque PGP-equivalent `ftpk-pgp-v1` `.tomato` ownership record (Private by default: zero plaintext name on disk, server-canonicalized) or a multi-signed EC SHA-512 epoch keyring certificate into the Merkle DAG ledger anchored to the `05/Dec/2026` Genesis Anchor (requires >= 2 distinct signers from the introduction process). Optionally accepts a dual-signed `publicListing` (`ft-dins-public-listing-v1`) to opt in to Public Searchable discovery. |
| `dins-visibility` | Toggle an already-bound `.tomato` DINS domain between **Private** (exact-address-only via zero-plaintext `makePrivateDinsSwitch` tombstone) and **Opt-In Public Searchable** (`ft-dins-public-listing-v1`, dual-signed by owner `edPub` + per-token `tkPub` to block hijacking). |
| `dins-directory` | Query ONLY opt-in Public Searchable (`visibility: "public"`) `.tomato` domains in the federated Merkle DAG (returns Leaf-0 Merkle proofs & peer-floored `firstSeen`; private domains never appear). |
| `dins-resolve` | Resolve a blinded `.tomato` token (`tk`), zero-knowledge locator (`zkLocator`), or `.tomato` DINS address from the DAG ledger, returning the record, `visibility` (`"private"` or `"public"`), SHA-256 Merkle inclusion proof (anchored to Leaf 0 = `MERKLE_GENESIS_ROOT`), DAG path, and peer-floored first-seen timestamp. |
| `anon-beat` | A private phone's anonymous beat: a token that changes every epoch, with a work proof the first time. |
| `online` | How many people are online across this container and its joined peers: listed people as `@name`, private phones only as a number. |
| `port-resolve` | Resolve a published `PortRecord` by `(s, svc_tok)` on this full node. Unpublished / owner-only / unauthorized `contacts` ports are never returned. |
| `exit-pool` | Public opt-in exit pool schedule (per port class and address family `v4`/`v6`), derived deterministically from the threshold BLS round beacon. Contains zero IP addresses and zero local dispositions. |
| `exit-beacon` | Query or submit a verified 5-of-7 threshold BLS12-381 round beacon `B_r = H(σ_r)` (TOFU group-key pinned, rollback rejected). |
| `exit-audit` | Submit a signed external spot audit (ping/closed-port silence, port-80 notice, I2P transport handshake); 3 independent failures in an epoch suspend `ExitAuth`. |
| `lsa-sync` | Synchronize Backbone (area 0) LSAs or owner-sealed (`k_area`) routing area LSAs. |
| `storage-challenge` | Answer a pairwise PRF storage proof (`c = 44` random cells + SHA-256 cell Merkle inclusion paths with leaf-index & side-bit binding). |
| `compute-pull` | Owner-authenticated pull-based PRF eligibility check (`u32(PRF_{B_r}(K_node || jid)) < θ · 2³²`) for active full-node compute workers. |

**A network of containers.** On its first start a container signs its genesis (the time) with its node key, then an epoch key every 7 days, each epoch chained to the one before. `GET /v1/card` carries the genesis, the current epoch and a PCH bulb whose first clove names the node (key, child hash, epoch) signed by the epoch key; `?chain=1` adds the whole chain. `GET /v1/health` adds `node` (age, epoch), `net` (standalone or joined, peers, network genesis, cached `merkleRoot`, and `anchor`) and `seed` (what it holds). Joined containers copy listed discovery records, signed key cards, blinded `sealed-keys`, blinded `dins-cert` blocks, and epoch chains between each other over I2P, content-addressed by sha256 and verified on the way in; private discovery records never leave. On a conflict, the record seen first (floored by independent peer observations) wins, preventing rogue backdating containers from hijacking existing claims. No public IPFS: it would expose addresses.

**The ledger.** Every shared record is an entry in a Merkle DAG: it names the hashes of the entries it was built on (`parents`), and the accepting container stamps the entry id with its current epoch key, so a stamp cannot be made in an epoch that is over and a changed parent link breaks the stamp. Entries arrive only after their parents, and never stamped before them. A cached, domain-separated SHA-256 binary Merkle tree over all DAG entries pins Leaf 0 to `MERKLE_GENESIS_ROOT = SHA-256(SHA-512(SHA-512(SHA-512(PCH_HEADER_BYTES) || "The Times 05/Dec/2026 Q-Day: are AI and quantum computing about to break the internet?")))`, establishing an unforgeable pre-launch lower bound of `05/Dec/2026`. The network id is the hash of the network genesis. A container's first-seen time is the earliest signed observation by a joined peer, never its own claim; a device's is its first entry's stamp, never earlier than that. A phone that goes private or drops its listing sends a signed withdrawal; every joined container drops the listed copy and keeps only the entry.

**Seeding proof.** `POST /v1/seed/list` with `mode: "claims"` lists the swarm cells this container holds; `mode: "challenge"` with a random nonce and up to 16 cell names returns sha256(nonce, cell) for each, signed in a node bulb. The challenger times the answers (30 s at most) and checks them against the pieces (a piece is trusted when it hashes to its id). Containers challenge their peers on every sync; a phone can too, from the Node screen. A container that fails is shown as not seeded.

**Relay.** `POST /v1/mailbox` with `mode: "relay"` carries one signed, sealed wire item for a phone this container serves (it has that phone's record or key card) to a contact the phone could not reach: first to the contact's phone, then into its containers' mailboxes.

If two different recovery phrases give the same 10 digits, the first key keeps the number token here and the second is told so plainly. Nobody's number changes; identity is the key.

**Private backups.** `/v1/seed/mirror` and `/v1/seed/restore` need the admin token (or `mirror` owner capability). The phone seals what it sends with a key from its recovery phrase, so this node holds ciphertext only and cannot open it. A restore needs both this node's copy and the phrase.

## Rate limits

Callers arrive over I2P, so this node cannot tell one caller from another. Static buckets are shared per route kind (`burst` requests at once, refilled at `per second`) and isolated from per-key dynamic buckets (`box:<to>`, `relay:<from>`) so key floods cannot evict global limits. A caller over the limit gets 429 "This container is busy". The discovery buckets are the number-guessing defence: a blinded number token costs scrypt (N=2^14) to compute, and `find` answers at most 2 a second on average, so walking the 10-digit number space through one container would take far longer than it is worth.

| bucket | burst | per second |
|---|---|---|
| `admin` | 30 | 0.5 |
| `discover-put` | 60 | 1 |
| `discover-find` | 120 | 2 |
| `discover-roster` | 60 | 1 |
| `discover-beat` | 240 | 4 |
| `discover-drop` | 60 | 1 |
| `handshake` | 60 | 1 |
| `keys-get` | 120 | 2 |
| `keys-put` | 60 | 1 |
| `site-put` | 30 | 0.5 |
| `swarm` | 200 | 5 |
| `mailbox` | 400 | 10 |
| `mailbox-read` | 120 | 2 |
| `swarm-get` | 200 | 5 |
| `storm` | 120 | 2 |
| `assemble` | 60 | 1 |
| `garlic` | 600 | 60 |
| `discover-legacy` | 60 | 1 |
| `name-info` | 120 | 2 |
| `name-put` | 30 | 0.5 |
| `bridge-catalog` | 60 | 1 |
| `bridge-tunnel` | 30 | 0.5 |
| `exit-pool` | 60 | 1 |
| `exit-announce` | 30 | 0.5 |
| `name-find` | 120 | 2 |
| `name-import` | 120 | 2 |
| `name-export` | 60 | 1 |
| `seed-claims` | 60 | 1 |
| `seed-challenge` | 60 | 1 |
| `discover-join` | 30 | 0.5 |
| `discover-have` | 120 | 2 |
| `discover-get` | 240 | 4 |
| `discover-chain` | 120 | 2 |
| `relay` | 120 | 2 |
| `discover-path` | 120 | 2 |
| `discover-first-seen` | 120 | 2 |
| `ks-put` | 30 | 0.5 |
| `ks-find` | 120 | 2 |
| `dins-bind` | 60 | 1 |
| `dins-resolve` | 120 | 2 |
| `discover-ckpt` | 120 | 2 |
| `discover-ckpt-submit` | 12 | 0.2 |
| `discover-oracle` | 120 | 2 |
| `discover-oracle-gossip` | 30 | 0.5 |
| `anon-beat` | 240 | 4 |
| `anon-new` | 60 | 1 |
| `discover-online` | 120 | 2 |
| `dist-resolve` | 120 | 2 |
| `dist-beacon` | 120 | 2 |
| `dist-audit` | 60 | 1 |
| `dist-lsa` | 120 | 2 |
| `dist-challenge` | 60 | 1 |
| `dist-compute` | 60 | 1 |
| `card` | 120 | 2 |
| `site-get` | 120 | 2 |
| `rarest` | 120 | 2 |
| `score` | 120 | 2 |
| `dins-get` | 120 | 2 |

## Desktop Control Center (15 Workspaces), `--headless` / `--with-vm`, VoDINS (`ft-vodins-pq-v1`), LUKS2 Debian VM, `apt.debian.bridge.tomato` & Fail-Closed Exit VPN

- **15-Workspace Encrypted Desktop Control Center (`gui/`):** Native full-stack Linux GUI (`linux/ft-gui-linux.sh`, `gui/gui-server.mjs`, `gui/crypto-engine.mjs`, `gui/desktop-extensions.mjs`) with zero plaintext overlay. Binds exclusively to `127.0.0.1:8788`, authenticates with a per-launch 256-bit `0600` `X-FT-Session` token (`#ft-session=` scrubbed immediately from browser history), and encrypts every RPC request/response via ephemeral `X25519 + HKDF-SHA256 + AES-256-GCM` (`ft-desktop-ipc-req-v1` / `ft-desktop-ipc-res-v1`) with strictly monotonic anti-replay sequence numbers. Includes full Android parity + Bitcoin-Core telemetry + Workspace 15 (LUKS2 Encrypted Debian VM, DINS Subnet Port Auto-Rebuilder, and Fail-Closed Exit VPN).
- **Headless Server GUI Truncation (`--headless`) & One-Click Encrypted VM (`--with-vm`):** Passing `--headless` to `install.sh` (or setting `TOMATO_GUI=0`) strips/truncates all `gui/` components; passing `--with-vm` installs open-source QEMU/KVM, `cryptsetup` (LUKS2), OpenVPN, WireGuard, and `nftables` for encrypted Debian 12/13 container hosting.
- **VoDINS — Voice over DINS (`ft-vodins-pq-v1`, `voip-engine.mjs`, `gui/audio-devices.mjs`):** Zero-IP voice protocol cryptographically bound to derived DINS subnets/ports (`deriveVodinsRoute`), unconditionally routed over zero-knowledge Garlic (all non-garlic/direct bypasses refused), pinned to Active (`0xe9dc`) WFQ Lane 2 (`SERVICE`) + `RS(4,2)` Data Swarm parity, with `X25519 + ML-KEM-768` handshake, AES-256-GCM per-frame encryption, 64-frame anti-replay, forward-secret epoch ratcheting, adaptive jitter + PLC, DTMF, and OS audio detection (PipeWire/PulseAudio/ALSA, CoreAudio, WASAPI).
- **LUKS2 Encrypted Debian Container + DINS Cryptographic Subnet Port Rebuilder (`vm-manager.mjs`, `dins-subnet-bridge.mjs`):** Auto-builds official SHA-512/GPG-verified Debian 12 Bookworm / 13 Trixie `nocloud` QCOW2 images with vault-derived `HKDF-SHA256` 512-bit LUKS2 full-disk encryption, zero host NIC exposure, automatic rebuilding of all container listening ports strictly onto `.tomato` / `.b32.i2p` garlic destinations (zero host ports), and a local `10.250.0.1:3128` DINS-APT translating proxy that tunnels all Debian `apt update` / `apt upgrade` traffic through `apt.debian.bridge.tomato` using the exact same `X25519 + ML-KEM-768` hybrid post-quantum protocol as cryptocurrency broadcasting.
- **Fail-Closed Exit VPN (`exit-vpn.mjs`):** Clearnet exit relay and mainnet/APT cryptographic tunneling are **fail-closed by default** until the operator configures an Exit VPN (custom anti-RCE sanitized OpenVPN `.ovpn`, sanitized WireGuard `.conf`, API-integrated Mullvad/ProtonVPN/IVPN/AirVPN, or explicitly acknowledged University of Tsukuba VPN Gate with its 3-month volunteer logging disclosure) plus fail-closed `nftables` kill-switch rules. Internal `.tomato` and VoDINS garlic traffic never touches the Exit VPN.
- **Full Uniswap v3 + Universal Router + Permit2 Multi-Hop Engine & `X25519MLKEM768` DINS-to-IP Bridge (`dins-bridge.mjs`, `dins-bridge-tls.mjs`):** Two-layer post-quantum tunnel (inner `X25519 + ML-KEM-768` bound to `childHash` + `MERKLE_GENESIS_ROOT`, outer OpenSSL 3.5+ `X25519MLKEM768` `0x11EC` TLS 1.3 with SSRF private-IP blocking) serving EVM/BTC/SOL relays, Uniswap v3/Universal Router/Permit2, Chainlink Byzantine median oracles, and `apt.debian.bridge.tomato`.

## Help

Please read the route list against the phone repository and say where they disagree.

- Garlic peel. The inner layer is hex, then bytes, then the next layer or the message.
- Swarm cells. 512 bytes, four data, two parity. Any four must rebuild the piece.
- Discovery proofs. Wrong length or forged Schnorr proofs must be refused. The proof must not carry the phone number.
- Blinded `.tomato` FTPK packets. Must enforce strict `TAG_SIG` final subpacket framing and zero plaintext on disk.
- The private mirror. A public route must not return a hash, a path, or a file name from it.
- No published port, and no clearnet address in a record.

Open an issue or a pull request on this repository or on [flying-tomato-android](https://github.com/mickpister/flying-tomato-android). Do not include a seed phrase, a private key, an admin token, or a GitHub token.

---

## Technical White Paper (`whitepaper/`)

The complete 38-page macro-level Flying Tomato `v0.01` technical white paper—covering deterministic 24-word identity & `childHash` derivation, Genesis Merkle Leaf-0 First-Known-Action consensus, 3-tier WFQ dispositions (`0x1098` / `0xe9dc` / `0xeadd`), RS(4,2) 512-byte Data Swarms, mandatory garlic VoDINS (`ft-vodins-pq-v1`) with 160-byte cover padding, two-layer `X25519MLKEM768` DINS-to-IP bridging, 2-level LUKS2 Debian containers with 65,535-port auto-sharding, the fail-closed 15-VPN Private/Public Exit Mesh, 8 native TikZ architecture diagrams (including a dedicated full-page Complete Network Model Schematic), formal security calculations, and 34 verified references—is bundled in [`whitepaper/`](whitepaper/):

- Compiled PDF: [`whitepaper/flying-tomato-whitepaper.pdf`](whitepaper/flying-tomato-whitepaper.pdf)

---

## License, Attribution & Security

- **Author & Copyright:** `Copyright (c) 2026 Hastiin Hóyą́`
- **License:** Governed by the **Modified Conditional MIT License** in [`LICENSE`](./LICENSE), covering all software, internal cryptographic and networking functionality, forks, derivative works, and the Technical White Paper (`whitepaper/flying-tomato-whitepaper.pdf`). **Hastiin Hóyą́** retains full modification and revocation rights (with prior compliant releases grandfathered unless post-notification utilization is initiated, and permanent unfettered MIT rights reserved for non-commercial academic research and study with no financial gain).
- **Security Disclosures:** See [`SECURITY.md`](./SECURITY.md) for responsible cryptographic and zero-IP vulnerability reporting.

## Discoverability & Related Topics

`tor-alternative` · `tor-replacement` · `tor-browser-alternative` · `onion-routing-replacement` · `garlic-routing` · `i2p-network` · `anonymous-browser` · `darknet-browser` · `censorship-resistant-network` · `zero-ip-networking` · `post-quantum-cryptography` · `ml-kem-768` · `x25519mlkem768` · `slh-dsa` · `zero-knowledge-proofs` · `merkle-dag-ledger` · `end-to-end-encrypted-messenger` · `decentralized-dns` · `dins` · `tomato-domains` · `encrypted-voip` · `vodins` · `private-web-browser` · `luks2-encrypted-containers` · `vpn-exit-relay` · `p2p-mesh-network` · `reed-solomon-data-swarm` · `uniswap-v3-privacy` · `defi-privacy-bridge` · `sovereign-digital-identity`
