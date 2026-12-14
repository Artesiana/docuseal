# DocuSeal für Lengermann & Hoffmann

Dieser Branch (`lengermann-hoffmann`) ist eine angepasste Fassung von
[DocuSeal](https://github.com/docusealco/docuseal) 3.4.1. Er wird von der Artesiana GmbH
für die Kanzlei Lengermann & Hoffmann betrieben. Das Erscheinungsbild lehnt sich an das
TelefonCockpit an. Die Oberfläche ist auf das Wesentliche reduziert: Dokument hochladen,
Felder setzen, Unterschriftslinks verschicken.

## Was geändert ist

- Farben, Schrift (Source Sans 3), Kopfleiste und Wortbildmarke wie im TelefonCockpit
- Seitentitel, Tab-Symbol und Unterschriftsseite mit Kanzleinamen
- Ausgeblendet: GitHub-, Upgrade- und Pro-Hinweise, Konsole, Testmodus, technische
  Einstellungen (API, Webhooks, SSO, MCP, Speicher, SMS, E-Signatur, Personalisierung),
  gesperrte Pro-Felder, SMS- und Listenversand, Werbung für die DocuSeal-App
- Abgemeldete Besucher landen direkt auf der Anmeldung statt auf der DocuSeal-Startseite
- Kein DocuSeal-Werbehinweis in E-Mails

Technische Seiten sind für Administratoren weiterhin über ihre Adresse erreichbar,
die Feineinstellungen des Kontos über `/settings/account?erweitert=1`.

Kanzleiname, Produktname und Quellcode-Link lassen sich über `BRAND_COMPANY`,
`BRAND_PRODUCT` und `BRAND_SOURCE_URL` setzen (siehe `config/initializers/brand.rb`).

## Mailversand über Microsoft 365

Sind `MS_GRAPH_TENANT_ID`, `MS_GRAPH_CLIENT_ID`, `MS_GRAPH_CLIENT_SECRET` und `MS_GRAPH_SENDER`
gesetzt, verschickt DocuSeal alle Mails über Microsoft Graph (`lib/graph_mail_delivery.rb`)
statt über SMTP. Die App braucht die Anwendungsberechtigung `Mail.Send`. Anhänge gehen bis
zusammen 2 MB mit, größere Dokumente sind nur über den Link in der Mail abrufbar.
Ohne diese Variablen gilt die normale SMTP-Einstellung.

## Lizenz

DocuSeal steht unter der AGPLv3 mit Zusatzbedingungen nach §7(b)
(siehe [LICENSE](LICENSE) und [LICENSE_ADDITIONAL_TERMS](LICENSE_ADDITIONAL_TERMS)).
Der Hinweis „Bereitgestellt von DocuSeal“ bleibt deshalb in der Oberfläche sichtbar,
zusammen mit einem Link auf diesen Quellcode.

## Bauen

```sh
docker build -f Dockerfile.artesiana -t artesiana/docuseal-lh:3.4.1-lh.4 .
```

Das Image übernimmt Laufzeit und Abhängigkeiten aus dem offiziellen, per Digest
festgelegten DocuSeal-Image und ersetzt nur Oberfläche und Assets.

## Update auf eine neue DocuSeal-Version

1. Upstream-Tag holen und diesen Branch darauf rebasen.
2. `BASE_IMAGE` in `Dockerfile.artesiana` auf das neue offizielle Image samt Digest setzen.
3. Image bauen, auf der Testinstanz prüfen, dann ausrollen (vorher Backup).
