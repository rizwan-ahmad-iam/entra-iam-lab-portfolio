# Evidence and redaction rules

## Capture every lab the same way
BEFORE state → the change → AFTER state → log proof (audit/sign-in) →
script output. Filenames and order are fixed per lab in
SCREENSHOT-CHECKLIST.md so a reviewer can follow the story.

## Always redact before GitHub/LinkedIn
- Tenant ID, subscription IDs, object/principal IDs, correlation IDs
- Your tenant domain (show `lab.joiner01@<redacted>`)
- IP addresses, device IDs, precise location
- Real people's names, emails, photos, phone numbers
- Passwords (never capture), MFA codes, Temporary Access Passes, tokens
- Break-glass account name

## How to redact properly
Crop tight to the relevant blade first. Cover with solid black boxes in an
image editor, export as a NEW PNG, then open and zoom to 200% to confirm
nothing shows through. Never use translucent highlighter. Keep originals in
`Documents\Zee-IAM-Work\Evidence-Private\`, outside the repo.

## Never commit
Unredacted screenshots, raw CSV directory exports, .env files, certificates,
keys, or scripts containing secrets. `.gitignore` blocks common patterns,
but `git status` + opening every staged image is the real check.

## Capture order

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

See `docs/05-CAPTURE-GUIDE.md` for the per-lab lists.

## Never capture for publishing

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.
