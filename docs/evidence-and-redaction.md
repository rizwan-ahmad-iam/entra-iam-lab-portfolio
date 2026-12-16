# Evidence and redaction

Published screenshots are native Microsoft Entra admin center captures of fictional lab accounts, cropped to the relevant pane and flattened after masking.

Masked before publication:
- Object IDs in group tables.
- Request IDs and correlation IDs in sign-in details.

Not present in the published files:
- Personal email addresses or user principal names.
- Tenant name, tenant ID or directory domain.
- IP addresses, device details or locations.
- Passwords, MFA codes, tokens or secrets.
- Image metadata beyond standard PNG image data.

Fictional account names, group names, timestamps, error codes and success/failure states are left visible because they are the evidence. Raw captures and any local lab configuration are kept outside this repository; `.gitignore` excludes private evidence folders and local configuration files.
