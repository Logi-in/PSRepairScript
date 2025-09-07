# PowerShell Script Encoding Fixer (Batch & PowerShell)

Dieses Tool sucht rekursiv alle PowerShell-Skripte (`*.ps1`) im aktuellen Ordner und repariert automatisch fehlerhafte Anführungszeichen, Leerzeichen und Zeilenumbrüche, die z. B. durch Copy-Paste aus Word oder Webseiten entstehen können.

---

## Funktionsweise

- **Automatische Suche:**  
  Das Batch-Skript findet alle `.ps1`-Dateien im Verzeichnis, in dem es gestartet wird (inkl. Unterordner).
- **Auswahlmenü:**  
  Du wählst die gewünschte Datei per Nummer aus.
- **Fehlerbehebung:**  
  Ein temporäres PowerShell-Skript wird erstellt, das folgende Probleme in der gewählten Datei beseitigt:
    - Falsche Anführungszeichen (Word/Unicode → ASCII `" '`)
    - Falsche oder unsichtbare Leerzeichen (`NBSP`, Zero-Width)
    - Zeilenumbrüche normalisieren (CRLF)
- **Sofortige Reparatur:**  
  Die Datei wird direkt überschrieben und ist sofort einsatzbereit.

---

## Nutzung

1. Lege das Batch-File ins gewünschte Verzeichnis (z. B. zu deinem Projektordner).
2. **Doppelklick** auf das `.bat`-File.
3. Wähle im Menü die Nummer der zu reparierenden PowerShell-Datei.
4. Die gewählte Datei wird **sofort gefixt**.

---

## Beispiel

==============================
  Verfügbare .ps1-Dateien:
==============================
  1: C:\Users\Admin\Projekt\FixMe.ps1
  2: C:\Users\Admin\Projekt\Sub\Script2.ps1

Nummer des zu reparierenden Skripts (0 = Abbruch): 1

[INFO] Repariere: C:\Users\Admin\Projekt\FixMe.ps1

Fertig. Datei ist repariert.

---

## Hinweise

- Der Startordner ist **immer** das Verzeichnis, in dem das Batchfile liegt.
- Das Tool überschreibt die gewählte Datei **ohne weitere Rückfrage**.
- Mehrfachreparatur: Das Script kann beliebig oft genutzt werden, jeweils für eine Datei.

---

## Fehlerbehebung

- „Keine .ps1-Dateien gefunden.“  
  → Prüfe, ob im Verzeichnis oder Unterordnern PowerShell-Skripte liegen.
- „Ungültige Auswahl.“  
  → Nummer prüfen, nur vorhandene Einträge eingeben.

---

## Sicherheit

- Es wird **nur** Unicode/Typografie-Fehler in PowerShell-Skripten gefixt.
- Keine weiteren Änderungen am Code oder an anderen Dateitypen.

---

## Autor

- Logi – 2025
