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
- Anmeldung erfolgt über Supabase Auth (E-Mail/Passwort); öffentliche Registrierung ist deaktiviert.
- Gemeinsame Mannschaftsdaten werden in `public.team_app_state` gespeichert. Der Datensatz ist per Row Level Security nur für zugeordnete Trainerkonten lesbar und schreibbar.
- Entwicklungsnotizen bleiben lokal, entsprechend der vorbereiteten App.
- Bei der ersten Anmeldung wird der vorbereitete lokale App-Datenstand in die leere Cloud übernommen. Danach wird automatisch gespeichert und regelmäßig nach Änderungen anderer Trainergeräte geprüft.
- Nur der öffentliche Publishable Key ist in der HTML-Datei eingebunden. Kein service_role-Schlüssel wird verwendet.

## Erste Anmeldung / Hosting
Die App benötigt Internet und HTTPS, damit Supabase Auth, CDN und Cloud-Synchronisierung zuverlässig funktionieren. Direktes Öffnen als `file://` ist nicht geeignet.

1. Den Ordner auf einen HTTPS-Host veröffentlichen (z. B. GitHub Pages).
2. In Supabase unter **Authentication → URL Configuration** die spätere Website-Adresse als Site URL und Redirect URL eintragen.
3. Mit dem bereits angelegten Trainerkonto anmelden.

Das Passwort wird nicht in die App-Datei geschrieben oder hier abgefragt. Falls es nicht mehr bekannt ist, im Supabase-Dashboard einen Passwort-Reset für das Konto auslösen.

## Grenzen / wichtige Hinweise
- Eltern- und Spieler-Cloudkonten sind noch nicht freigeschaltet. Die App besitzt derzeit nur den Trainer-Cloudzugang. Die Elternansicht ist eine lokale Ansichtsumschaltung, keine eigene Anmeldung.
- Die Trainer-/Eltern-PIN ist kein Ersatz für Supabase Auth.
- FUSSBALL.DE wird nicht live synchronisiert; Daten werden manuell kopiert/importiert.
- Push-Nachrichten an geschlossene Apps sind nicht enthalten.
- Spielerentwicklungsnotizen werden lokal gehalten und nicht mit der Cloud geteilt.
- Bei der ersten Inbetriebnahme vorhandene Beispieldaten prüfen und durch echte Mannschaftsdaten ersetzen.
- Ein vollständiger Browser-Login konnte in dieser Arbeitsumgebung nicht automatisiert getestet werden. HTML-/JavaScript-Syntax und Paketstruktur werden geprüft.

## Dateien
- `index.html` – App
- `manifest.webmanifest`, `sw.js`, `icons/` – PWA
- `supabase-setup.sql` – SQL-Referenz zur Team-App-State-Tabelle
