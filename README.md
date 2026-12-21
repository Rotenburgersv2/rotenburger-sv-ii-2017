# Rotenburger SV II 2017 – Mannschafts-App

## Grundlage
Diese Version basiert auf der vom Nutzer bereitgestellten App. Navigation, Gestaltung, Inhalte und Funktionsbereiche wurden aus der vorbereiteten ZIP übernommen.

## Enthaltene Bereiche und Funktionen
- Übersicht mit Terminen, Saisonübersicht, Neuigkeiten, Elternbox und Tabelle
- Mannschaftskader mit Spielerprofilen und CSV-Export
- Mannschaftskalender mit Spiel-, Trainings-, Turnier- und Vereinsveranstaltungsterminen
- Zu- und Absagen pro Termin sowie SpielerPlus-CSV-Import
- Fahrgemeinschaften und Helferplan
- Ligatabelle und Ergebnisse; FUSSBALL.DE-Textimport
- Turnierverwaltung und Checkliste
- FairPlay-Auswahl nach bisherigen Einsätzen und Verfügbarkeiten
- Elternbox mit Vorschlägen, Stimmen und Status
- Mannschaftsnachrichten
- Mannschaftskasse und CSV-Export
- Spielerentwicklung mit Bewertungen und Notizen (bleibt lokal auf dem Gerät)
- Saisonbericht, CSV/Text-Export und Drucken
- Trainer-/Eltern-Ansicht mit optionaler lokaler PIN
- Erinnerungen, Kalenderexport (.ics), JSON-Sicherung und PWA-Installation

## Supabase-Verbindung
- Verwendetes Projekt: `Rotenburger SV 2` (EU West)
- Team: `Rotenburger SV II 2017`
- Trainerkonto ist dem Team bereits als `trainer` zugeordnet.
- Trainer melden sich mit ihrem Supabase-Auth-Konto an.
- Eltern sehen auf der Anmeldeseite die Schaltfläche „Als Elternteil registrieren“. Sie registrieren sich dort selbst mit E-Mail, Passwort und einem persönlichen Einladungscode. Den Code erstellt der Trainer im Adminbereich für ein bestimmtes Kind und eine E-Mail-Adresse. Die normale Anmeldung verwendet für Trainer und Eltern dieselbe allgemeine Beschriftung „E-Mail-Adresse“ und „Passwort“. Der Code ist einmalig und 14 Tage gültig.
- Ein Elternkonto kann mehrere Kinder verknüpfen, indem weitere Einladungscodes eingelöst werden.
- Gemeinsame vollständige Mannschaftsdaten werden in `public.team_app_state` gespeichert. Der Datensatz ist per Row Level Security nur für Trainerkonten lesbar und schreibbar.
- Für Eltern wird daraus ein eigener, ausdrücklich begrenzter Snapshot in `public.team_parent_state` veröffentlicht: Kader-Grunddaten, Termine, Nachrichten, Ergebnisse und Tabelle. Finanzen, interne Organisation und Entwicklungsnotizen werden nicht veröffentlicht.
- Eltern können in der Elternansicht ausschließlich Vorschläge in der Elternbox einreichen und abstimmen. Trainer moderieren diese Einträge im Trainer-Adminbereich.
- Entwicklungsnotizen bleiben lokal, entsprechend der vorbereiteten App.
- Bei der ersten Anmeldung wird der vorbereitete lokale App-Datenstand in die leere Cloud übernommen. Danach wird automatisch gespeichert und regelmäßig nach Änderungen anderer Trainergeräte geprüft.
- Nur der öffentliche Publishable Key ist in der HTML-Datei eingebunden. Kein service_role-Schlüssel wird verwendet.

## Erste Anmeldung / Hosting
Die App benötigt Internet und HTTPS, damit Supabase Auth, CDN und Cloud-Synchronisierung zuverlässig funktionieren. Direktes Öffnen als `file://` ist nicht geeignet.

1. Den Ordner auf einen HTTPS-Host veröffentlichen (z. B. GitHub Pages).
2. In Supabase unter **Authentication → URL Configuration** die spätere Website-Adresse als Site URL und Redirect URL eintragen.
3. Mit dem bereits angelegten Trainerkonto anmelden.

Das Passwort wird nicht in die App-Datei geschrieben oder hier abgefragt. Falls es nicht mehr bekannt ist, im Supabase-Dashboard einen Passwort-Reset für das Konto auslösen.

## Elternzugänge
1. Trainer öffnet **Trainerbereich → Elternzugänge verwalten**.
2. Kind auswählen und die E-Mail-Adresse eines Elternteils eintragen.
3. Einladungscode erstellen und ausschließlich an diese E-Mail-Adresse weitergeben.
4. Eltern wählen am Login „Als Elternteil registrieren“, füllen das Formular aus und bestätigen ggf. die E-Mail-Adresse. Danach melden sie sich mit denselben Zugangsdaten über die allgemeine Anmeldemaske an.
5. Für weitere Kinder kann ein Elternteil nach dem Login zusätzliche Einladungscodes einlösen.

## Grenzen / wichtige Hinweise
- Die Elternansicht ist ein eigener, read-only Bereich. Die bisherige lokale Rollenumschaltung ist kein Ersatz für die echte Anmeldung.
- Die Trainer-/Eltern-PIN ist kein Ersatz für Supabase Auth.
- FUSSBALL.DE wird nicht live synchronisiert; Daten werden manuell kopiert/importiert.
- Push-Nachrichten an geschlossene Apps sind nicht enthalten.
- Spielerentwicklungsnotizen werden lokal gehalten und nicht mit der Cloud geteilt.
- Bei der ersten Inbetriebnahme vorhandene Beispieldaten prüfen und durch echte Mannschaftsdaten ersetzen.
- Der neue Eltern-Registrierungs- und Elternbereich wurde syntaktisch geprüft, aber noch nicht mit einem echten Elternkonto im Browser end-to-end getestet. Bitte zuerst mit einem Test-Elternkonto prüfen, bevor Einladungen an alle Familien verschickt werden.

## Dateien
- `index.html` – App
- `manifest.webmanifest`, `sw.js`, `icons/` – PWA
- `supabase-setup.sql` – SQL-Referenz zur Team-App-State-Tabelle
