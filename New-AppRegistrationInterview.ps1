# App-Registration - businet

| | |
|---|---|
| Erstellt | 2026-06-12 10:54 von admin.igeeks@wiegand.ch |
| Verantwortlich | Lukas Schüpbach |
| Zweck | buinet mail versand |
| Auth-Modell | Delegated |

## Verbindungsdaten
| Feld | Wert |
|---|---|
| Tenant-Id | 821ddf2a-7371-4dc7-9e33-39b8ca0def7d |
| Client-Id | 39bc7145-7502-4776-ba67-3c5e8fb40c77 |
| Authority | https://login.microsoftonline.com/821ddf2a-7371-4dc7-9e33-39b8ca0def7d |
| Client Secret | (keines) |
| Zertifikat-Thumbprint | (keines) |
| PFX / Passwort | - |

## Berechtigungen (alle gewaehlten Protokolle/APIs)
- Graph:openid
- Graph:profile
- Graph:email
- Graph:offline_access
- Graph:User.Read
- Graph:Mail.Send
- Graph:Mail.ReadWrite
- EXO:SMTP.Send
- EXO:IMAP.AccessAsUser.All
- EXO:POP.AccessAsUser.All



## Delegated: Flow & Nutzung
- Flow: Auth-Code (interaktiv)
- Nutzung: alle User im Tenant
- Web-Redirect: nur native/localhost
- Mail-Protokoll am Postfach erlauben, z.B.: Set-CASMailbox <user> -SmtpClientAuthenticationDisabled $false

## Hinweise
- App-only nutzt Cert/Secret und ist via ApplicationAccessPolicy auf Postfaecher zu scopen.
- Delegated handelt im Namen des Users (dessen Postfach + SendAs-Rechte); keine ApplicationAccessPolicy.
- Secret/PFX-Passwort nur EINMAL sichtbar -> Passwort-Manager.
