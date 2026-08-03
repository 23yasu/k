#!/bin/bash
echo "=== MATCH LINE ==="
nft list ruleset 2>/dev/null | grep -n -B3 -A1 '120\.74'
echo "=== UFW USER RULES ==="
grep -nE '120\.74|DROP|deny' /etc/ufw/user.rules 2>/dev/null | head -10
echo "=== UFW BEFORE ==="
grep -nE '120\.74' /etc/ufw/before.rules /etc/ufw/after.rules 2>/dev/null | head -5
echo "=== rc.local / crontab ==="
grep -rn '120\.74' /etc/rc.local /etc/crontab /etc/cron.d/ 2>/dev/null | head -5
echo "=== END ==="
