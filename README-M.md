# APEX simulátor – macOS pro Apple Silicon (M1/M2/M3/M4)

Nativní arm64 verze (žádná Rosetta).

**Nejjednodušší:** záložka *Releases* → `APEX-AppleSilicon.dmg` (nebo `.zip`) → přetáhnout APEX do Aplikací →
poprvé pravý klik → **Otevřít** (aplikace není podepsaná Apple certifikátem).

**Ze zdrojů:** dvojklik na `Spustit-M-cip.command` (potřebuje Python 3.11+ z python.org).

Build se dělá automaticky na GitHubu (`.github/workflows/build-macos-m.yml`, runner `macos-14` = M1).
Ovládání: F1 (⌘I) nápověda, F9 (⌘R) QR kódy pro telefon, F10 (⌘B) diagnostika.
