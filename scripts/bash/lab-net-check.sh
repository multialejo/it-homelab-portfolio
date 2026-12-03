#!/usr/bin/env bash
# lab-net-check.sh — quick bottom-up connectivity check for the homelab (Projects 00/02).
# Usage: ./lab-net-check.sh [gateway] [dns_name] [host:port ...]
# Example: ./lab-net-check.sh 10.10.10.1 example.com 10.10.10.10:53 10.10.10.20:22

set -u
GATEWAY="${1:-10.10.10.1}"
NAME="${2:-example.com}"
shift $(( $# > 2 ? 2 : $# ))
PORTS=("$@")

pass=0; fail=0
ok()   { printf '  \e[32m[PASS]\e[0m %s\n' "$1"; pass=$((pass+1)); }
bad()  { printf '  \e[31m[FAIL]\e[0m %s\n' "$1"; fail=$((fail+1)); }
step() { printf '\n\e[1m== %s ==\e[0m\n' "$1"; }

step "1. Local IP configuration"
ip -4 -brief addr show | grep -v '^lo' || true
if ip -4 addr | grep -q 'inet 169\.254\.'; then
    bad "APIPA address found (169.254.x.x): DHCP is not answering"
elif ip -4 addr | grep -v '127.0.0.1' | grep -q 'inet '; then
    ok "IPv4 address assigned"
else
    bad "No IPv4 address"
fi

step "2. Default gateway"
route=$(ip route show default)
if [[ -n "$route" ]]; then ok "Default route: $route"; else bad "No default route"; fi
if ping -c 2 -W 2 "$GATEWAY" >/dev/null 2>&1; then ok "Gateway $GATEWAY reachable"; else bad "Gateway $GATEWAY unreachable"; fi

step "3. Internet by IP (no DNS)"
if ping -c 2 -W 2 1.1.1.1 >/dev/null 2>&1; then ok "1.1.1.1 reachable"; else bad "1.1.1.1 unreachable (routing/firewall/upstream)"; fi

step "4. DNS resolution"
resolvectl dns 2>/dev/null | grep -v '^Global: *$' || grep nameserver /etc/resolv.conf
if getent hosts "$NAME" >/dev/null; then
    ok "$NAME resolves to $(getent hosts "$NAME" | awk '{print $1}' | head -1)"
else
    bad "$NAME does not resolve (DNS server or /etc/hosts)"
fi
grep -vE '^\s*(#|$)|localhost|ip6-' /etc/hosts | sed 's/^/  hosts-file entry: /' || true

step "5. TCP ports"
if ((${#PORTS[@]} == 0)); then echo "  (none requested)"; fi
for hp in "${PORTS[@]}"; do
    host="${hp%:*}"; port="${hp##*:}"
    if timeout 3 bash -c "</dev/tcp/$host/$port" 2>/dev/null; then ok "$host:$port open"; else bad "$host:$port closed/filtered"; fi
done

step "6. Listening ports on this machine"
ss -tuln | awk 'NR==1 || /LISTEN|UNCONN/' | head -15

printf '\nResult: %d passed, %d failed\n' "$pass" "$fail"
exit $(( fail > 0 ))
