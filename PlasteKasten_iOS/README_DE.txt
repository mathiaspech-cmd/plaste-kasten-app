PLASTE KASTEN – iPhone-App (SwiftUI/CoreBluetooth)
==================================================

Was enthalten ist
-----------------
- SwiftUI-Dashboard auf Deutsch
- automatische Suche und Wiederverbindung mit „Plaste Kasten“
- BLE-Service/Characteristics passend zum aktuell hochgeladenen ESP32-C3-Hauptsketch
- Anzeige: Außen-/Innentemperatur, Fenster, Ventilator, WLAN, IP und Aktualisierungszeit
- Steuerbefehle: WINDOW_OPEN, WINDOW_CLOSE, FAN_ON, FAN_OFF

WICHTIG – aktueller Stand
-------------------------
Dies ist ein iOS-Quellprojekt, noch keine installierbare/signierte IPA-Datei.
Es wurde in dieser Windows-Umgebung nicht mit Xcode kompiliert oder auf einem iPhone getestet.
Für eine native iPhone-App muss das Projekt auf einem Mac mit Xcode gebaut und signiert werden.
Sideloadly installiert/signiert eine vorhandene IPA; es erzeugt die App nicht aus Swift-Quellcode.

Voraussetzungen für den Build
-----------------------------
- Mac mit aktueller Xcode-Version
- Apple-ID in Xcode unter Settings > Accounts hinzufügen
- iPhone per USB mit dem Mac verbinden
- In Xcode ein iOS-App-Projekt mit diesen Swift-Dateien und Info.plist anlegen/öffnen
- Bundle Identifier: de.plastekasten.app
- Deployment Target: iOS 16.0 oder neuer
- Signing: Automatically manage signing; Personal Team auswählen

BLE-Protokoll aus dem ESP32-C3-Sketch
------------------------------------
Service:     8f3a1000-7c2b-4d9e-a1f0-1234567890ab
Command:     8f3a1001-7c2b-4d9e-a1f0-1234567890ab
Status:      8f3a1002-7c2b-4d9e-a1f0-1234567890ab

Befehle werden als UTF-8-Text geschrieben. Status wird als JSON empfangen.
Der ESP-Sketch muss nicht für diese App geändert werden.

Bedienung nach Installation
---------------------------
1. iPhone-Bluetooth einschalten und App-Berechtigung erlauben.
2. App „Plaste Kasten“ starten.
3. Die App sucht automatisch nach dem ESP und verbindet sich.
4. Fenster- und Ventilator-Tasten senden die passenden BLE-Befehle.

Hinweis
-------
Der Sicherheits-Pausen-Countdown wird vom aktuellen BLE-Status des ESP noch nicht geliefert
und erscheint daher in dieser ersten App-Version nicht. Auch eine Anzeige der Uhrzeit aus
time_epoch ist noch nicht integriert; die letzte Empfangszeit wird angezeigt.

OPTION OHNE EIGENEN MAC: GITHUB ACTIONS
--------------------------------------
Das ZIP enthält einen vorbereiteten GitHub-Actions-Workflow. Er baut die App auf
GitHub-hosted macOS und legt eine unsignierte IPA als Workflow-Artefakt ab.
Für Standard-macOS-Runner in öffentlichen GitHub-Repositories nennt GitHub die
Nutzung als kostenlos. Das Repository ist dafür öffentlich; Quellcode ist sichtbar.

1. Bei github.com anmelden oder kostenloses Konto erstellen.
2. Neues Repository „Plaste-Kasten-iOS“ erstellen und auf PUBLIC stellen.
3. ZIP auf dem PC entpacken.
4. Den Inhalt des Ordners PlasteKasten_iOS in das neue Repository hochladen.
   Wichtig: .github und PlasteKasten.xcodeproj müssen mit hochgeladen werden.
5. Im Repository auf Actions gehen und „Build Plaste Kasten iOS IPA“ auswählen.
6. „Run workflow“ anklicken und warten, bis der Lauf grün abgeschlossen ist.
7. Den Lauf öffnen und unter Artifacts „Plaste-Kasten-unsigned-IPA“ herunterladen.
8. Die IPA in Sideloadly auswählen. Dort die eigene Apple-ID eintragen und sideloaden.

GitHub-Hinweis: Bei einem öffentlichen Repository ist der Quellcode öffentlich sichtbar.
Es sind in diesem App-Projekt keine WLAN-Passwörter oder Apple-Passwörter enthalten.
Die Apple-ID nur direkt in Sideloadly eingeben, niemals in GitHub oder in diesen Quellcode.
