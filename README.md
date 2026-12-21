# Rotenburger SV II 2017 – kostenlose Mannschafts-Web-App

## Inhalt
- `index.html`: vollständige Web-App
- `manifest.webmanifest`, `sw.js`, `icons/`: Installation als PWA und Offline-App-Shell
- Keine kostenpflichtigen Dienste, keine externen JavaScript-Bibliotheken

## Design
Rasengrün mit Vereinsrot, Spielfeld im Kopfbereich, Anzeigetafel-Zahlen, helles und dunkles Farbschema (folgt dem Gerät). Schrift: Barlow und Barlow Condensed (SIL Open Font License), lokal im Ordner `fonts/`, ohne Verbindung zu Google.

## Rechte
Nur der Trainer (mit Trainer-Code) kann Daten ändern. Eltern lesen mit und können Vorschläge, Helfer-Anmeldungen, Fahrten und Zu-/Absagen eintragen. Das setzt die Team-Cloud voraus (Einrichtung siehe unten); die Eltern öffnen den Eltern-Link aus dem Trainerbereich.

## Funktionen
- **Bereiche:** Übersicht, Mannschaft, Kalender, Fahrten & Helfer, Spielbetrieb, Turniere, FairPlay-Auswahl, Elternbox, Nachrichten, Kasse, Saisonbericht, Entwicklung, Trainerbereich. Alles ist anklickbar, per Menü, Navigation und Link (`#team`, `#orga` …) erreichbar.
- **Zu- und Absagen** pro Termin (✔ ? ✖), Zusagen lassen sich in die FairPlay-Auswahl übernehmen. Import aus SpielerPlus per CSV (Name;Datum;Status).
- **Fahrgemeinschaften und Helferplan** pro Termin, Eltern tragen sich selbst ein.
- **Spielerentwicklung:** Bewertungen (Technik, Passspiel, Zweikampf, Einsatz, Teamgeist), Notizen, Verlauf. Nur im Trainer-Modus und nur lokal.
- **Saisonbericht:** Bilanz, Torschützen, Teilnahme, Termine, Kasse; als Text kopieren, CSV, Drucken.
- **Rollen:** Trainer- und Eltern-Ansicht mit optionaler PIN. Die PIN ist kein echter Zugriffsschutz.
- **Erinnerungen:** Mitteilungen 24 h und 2 h vor Terminen, solange die App aktiv ist; Hinweisbox „Bald dran“ auf der Übersicht.
- **FUSSBALL.DE:** keine offene Schnittstelle vorhanden. Tabelle und Ergebnisse von der Seite kopieren und unter „Spielbetrieb“ einfügen.
- **Team-Cloud (optional):** Synchronisierung über einen eigenen, kostenlosen Supabase-Account (Anleitung unten).
- Export: Kalender (.ics), CSV (Kader, Termine, Ergebnisse, Kasse, Saisonbericht), JSON-Sicherung, Drucken.

## Team-Cloud einrichten (optional, einmalig)
1. Kostenloses Konto auf supabase.com, neues Projekt anlegen.
2. Im SQL Editor den Inhalt von `supabase-setup.sql` ausführen.
3. Project Settings → API: **Project URL** und **anon public key** kopieren.
4. In der App unter Trainerbereich → Team-Cloud eintragen, dazu einen langen zufälligen **Team-Code** (auf allen Geräten gleich).
5. „Hochladen“ auf dem ersten Gerät, auf den anderen „Laden“. Optional „Automatisch synchronisieren“.

Hinweise: Wer URL, Schlüssel und Team-Code kennt, kann die Daten lesen und ändern. Bei gleichzeitigen Änderungen gilt der letzte Stand. Entwicklungsnotizen werden nicht hochgeladen. Diese Anbindung wurde mit einer Simulation getestet, nicht gegen einen echten Supabase-Server.

## Lokal testen
`index.html` im Browser öffnen. Die Datenfunktionen laufen lokal im Browser.

## Kostenlos im Web veröffentlichen
Diese statische Web-App kann z. B. über GitHub Pages kostenlos veröffentlicht werden:
1. Ein GitHub-Konto erstellen oder anmelden.
2. Ein neues Repository erstellen.
3. Alle Dateien und Ordner dieses Pakets hochladen (index.html muss im Hauptordner liegen).
4. In den Repository-Einstellungen unter **Pages** die Veröffentlichung vom Hauptbranch aktivieren.
5. Die angezeigte HTTPS-Adresse öffnen.

Nach Veröffentlichung kann die App auf dem Handy über „Zum Home-Bildschirm“ installiert werden.

## Wichtige Grenzen
- Ohne Team-Cloud liegen die Daten nur im jeweiligen Browser auf dem jeweiligen Gerät (`localStorage`).
- Es gibt keine echten Benutzerkonten und keine Live-Daten von FUSSBALL.DE.
- Push-Nachrichten an geschlossene Apps brauchen einen Server und sind nicht enthalten.
- Nutze „Sicherung exportieren“ regelmäßig und bewahre die JSON-Datei sicher auf.
- Bei Browserdaten-Löschung oder Gerätewechsel können lokale Daten verloren gehen; vorher exportieren.
- Da es um Kinder geht: zunächst nur notwendige Daten eintragen, keine privaten Kontaktdaten oder Fotos öffentlich bereitstellen.
