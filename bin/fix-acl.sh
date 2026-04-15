#!/bin/bash
# Fix ACL for lhb on .openclaw
# Skip credentials dir (openclaw requires strict 600 perms on secrets)
# Skip immutable files (chattr +i)
find /Users/lhb/.openclaw/ -path /Users/lhb/.openclaw/credentials -prune -o -print0 2>/dev/null | \
  xargs -0 setfacl -m u:lhb:rwX 2>/dev/null
find /Users/lhb/.openclaw/ -type d -not -path '*/credentials*' -print0 2>/dev/null | \
  xargs -0 setfacl -d -m u:lhb:rwX 2>/dev/null
# Credentials: owner-only read via direct chown (no ACL, keep 600)
chown root:root /Users/lhb/.openclaw/credentials/gg-secrets.json 2>/dev/null
chmod 600 /Users/lhb/.openclaw/credentials/gg-secrets.json 2>/dev/null
# Remove any ACL on credentials to satisfy openclaw strict check
setfacl -b /Users/lhb/.openclaw/credentials/gg-secrets.json 2>/dev/null
exit 0
