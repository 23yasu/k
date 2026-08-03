#!/bin/bash
# 遮断原因の診断（読み取りのみ・変更なし）
echo "=== DIAG START ==="
echo "-- ipset --"
command -v ipset >/dev/null && ipset list -n 2>/dev/null | head -5 || echo "no-ipset"
echo "-- nft 120.74 --"
nft list ruleset 2>/dev/null | grep -c '120\.74' || true
echo "-- iptables INPUT head --"
iptables -S INPUT 2>/dev/null | head -15
echo "-- iptables DROP/REJECT count --"
iptables -S 2>/dev/null | grep -cE 'DROP|REJECT' || true
echo "-- any 120.74 in iptables --"
iptables-save 2>/dev/null | grep -c '120\.74' || true
echo "-- sshd effective --"
sshd -T 2>/dev/null | grep -iE '^(port|listenaddress|allowusers|denyusers|allowgroups|permitrootlogin|pubkeyauthentication) ' || echo "sshd -T failed"
echo "-- hosts.allow/deny --"
grep -vE '^\s*#|^\s*$' /etc/hosts.deny 2>/dev/null | head -5 || echo "deny-empty"
grep -vE '^\s*#|^\s*$' /etc/hosts.allow 2>/dev/null | head -5 || echo "allow-empty"
echo "-- authorized_keys --"
wc -l < /root/.ssh/authorized_keys 2>/dev/null
grep -c 'AAAAC3NzaC1lZDI1NTE5AAAAIAiBB4pNAXJW' /root/.ssh/authorized_keys 2>/dev/null || echo "target-key-missing"
echo "-- recent sshd log for our ip --"
journalctl -u ssh --since '-3h' --no-pager 2>/dev/null | grep -c '120\.74\.92\.19' || true
echo "=== DIAG END ==="
