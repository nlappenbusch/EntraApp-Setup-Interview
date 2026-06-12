# EntraApp-Setup-Interview

Interaktives **Interview** zur Entra-ID-App-Registrierung — gedacht, um es **gemeinsam mit dem Entwickler / App-Verantwortlichen** durchzugehen. Das Skript fragt alles ab, konfiguriert die App in Entra (und Exchange), und gibt am Ende eine **Doku** aus.

## Deckt alle Kombinationen ab

**Auth-Modell:** App-only · Delegated · **beide in einer App** (kombiniert).

**Protokolle / APIs — frei kombinierbar**, jeweils einzeln abgefragt:

| | App-only (Application) | Delegated (User) |
|---|---|---|
| Microsoft Graph | Mail.Send, Mail.ReadWrite | Mail.Send, Mail.ReadWrite, + eigene Scopes |
| SMTP | SMTP.SendAsApp | SMTP.Send |
| IMAP | IMAP.AccessAsApp | IMAP.AccessAsUser.All |
| POP | POP.AccessAsApp | POP.AccessAsUser.All |

Beispiele, die damit gehen: nur Graph delegated · SMTP+IMAP delegated · Graph app-only + SMTP app-only · delegated Graph **und** app-only SMTP in derselben App · usw. Berechtigungen pro Resource werden korrekt zusammengeführt (Graph kann gleichzeitig Application- *und* Delegated-Rechte haben).

## Start

```powershell
.\New-AppRegistrationInterview.ps1
```

Das Interview führt durch:
1. **Stammdaten** (Name, Verantwortlicher, Zweck, erwarteter Tenant).
2. **Auth-Modell** (App-only / Delegated / beide).
3. **Berechtigungen** pro API/Protokoll (Graph, SMTP, IMAP, POP — je nach Modell).
4. **Credential** (Zertifikat oder Client Secret; bei delegated optional Secret).
5. **App-only:** Mailbox-Scope → **Exchange ApplicationAccessPolicy** (erzeugt fertiges EXO-Snippet, da Graph+EXO nicht in dieselbe PS-Session gehören).
6. **Delegated:** Flow (Auth-Code/Device-Code/ROPC/flexibel), optional Nutzungs-Beschränkung („Zuweisung erforderlich" + User/Gruppen).
7. **Zusammenfassung + Bestätigung**, dann Konfiguration + Admin-Consent.
8. **Doku** nach `out\AppDoku_<Name>_<Datum>.md` (Interview-Protokoll, Verbindungsdaten, Berechtigungen, Scope/Flow, Hinweise).

## ApplicationAccessPolicy — wann?

- **Nur app-only.** Da kann eine Mail-Permission sonst auf *alle* Postfächer zugreifen → das Interview scopt sie per mail-enabled Security-Group + `New-ApplicationAccessPolicy -AccessRight RestrictAccess`.
- **Delegated braucht keine** — der angemeldete User ist die Grenze (eigenes Postfach + SendAs-Rechte). Gilt gleich für SMTP, IMAP und Graph.

## Voraussetzungen
- PowerShell 7+, Modul Microsoft.Graph (wird installiert)
- Rolle Application Administrator; für Admin-Consent zusätzlich Privileged Role Admin / Global Admin
- Exchange-Snippet in **separater** PS7-Session ausführen (`Connect-ExchangeOnline`)

## Hinweis Mail (OAuth SMTP/IMAP)
Zusätzlich muss OAuth fürs Protokoll am Postfach/Tenant aktiv sein, z.B.:
```powershell
Set-CASMailbox <user> -SmtpClientAuthenticationDisabled $false
```

Verwandt: `..\EntraApp-UserAuth-Setup\` (nur delegated, schlank) und `..\SMTP2Graph-Setup-Pack\` (app-only Relay mit Cert).
