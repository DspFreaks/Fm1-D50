#!/usr/bin/env bash
# Fm1-D50's install page: fm1-base's page (tools/make_site.py) with the Fm1-D50 text, pictures and theme of site/. It holds no Roland
# data: each user chooses their own .fdat on the page.
#   tools/dspfreaks/make_page.sh FM1_BASE_DIR PACKAGE.fwsc VERSION OUT_DIR
# The pages are in English, with Spanish as an option (site/lang.js, site/es/).
# SITE: the folder with landing.md, theme.css, lang.js, es/, img/ and fonts/ (default: site/ in this repository). OUT_DIR is replaced.
set -euo pipefail
base="$(cd "$1" && pwd)"; pkg="$(realpath "$2")"; version="$3"; out="$(realpath -m "$4")"
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
site="$(cd "${SITE:-$repo/site}" && pwd)"
app="${APP_DIR:-$repo/fm1base}"
[ ! -e "$out" ] || [ -f "$out/index.html" ] || [ -z "$(ls -A "$out")" ] || { echo "$out is not an install page: left alone"; exit 1; }

# a copy of the app for the page only: the name on the page is Fm1-D50 (the firmware's own id stays d50)
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/app/build/emu" "$tmp/app/site"
find "$app" -maxdepth 1 -type f -exec cp {} "$tmp/app/" \;
: > "$tmp/app/build/emu/app.wasm"               # (make_site.py asks for it; the page has no emulator)
python3 - "$tmp/app/fm1.toml" <<'PY'
import re, sys
p = sys.argv[1]; s = open(p).read()
s = re.sub(r'(?m)^name = ".*"$', 'name = "Fm1-D50"', s, count=1)
s = re.sub(r'(?m)^tagline = ".*"$', 'tagline = "the Roland D-50 on the M-VAVE FM-1, by DspFreaks"', s, count=1)
s += '\ncredits = "Fm1-D50 by DspFreaks, with the PicoFaceD5 engine. Thanks to mwedmark for fm1-d50."\n'
open(p, "w").write(s)
PY
tr -d '\r' < "$site/landing.md" > "$tmp/app/site/landing.md"
cp -r "$site/img" "$tmp/app/site/img"
(cd "$base" && python3 tools/make_site.py "$tmp/app" "$pkg" "$version" "$tmp/out")
rm -rf "$tmp/out/emu"
# the front page's text in Spanish: made the same way, its <main> goes in the front page below
tr -d '\r' < "$site/es/landing.md" > "$tmp/app/site/landing.md"
(cd "$base" && python3 tools/make_site.py "$tmp/app" "$pkg" "$version" "$tmp/out-es" >/dev/null)

# the theme: the sheet, the fonts and the brand line on every page
mkdir -p "$tmp/out/fonts"
cp "$site"/fonts/* "$tmp/out/fonts/"
sed 's#url("FONTS/#url("fonts/#' "$site/theme.css" | tr -d '\r' > "$tmp/out/theme.css"
tr -d '\r' < "$site/lang.js" > "$tmp/out/lang.js"
python3 - "$tmp/out" "$tmp/out-es" "$site/es" <<'PY'
import json, re, sys
from pathlib import Path
root, root_es, es = map(Path, sys.argv[1:4])


def once(s, old, new):
    if s.count(old) != 1:
        raise SystemExit(f"fm1-base's page changed: {old[:60]!r} is there {s.count(old)} times")
    return s.replace(old, new)


def js(v):
    return json.dumps(v, ensure_ascii=False).replace("</", "<\\/")


def front(s):                                    # both languages in the page: lang.js shows one
    main = lambda h: re.search(r'<main id="content"[^>]*>(.*)</main>', h, re.S)
    other = re.sub(r' id="[^"]*"', "", main((root_es / "index.html").read_text(encoding="utf-8"))[1])
    s = once(s, '<main id="content"', '<main lang="en" id="content"')
    s = once(s, "</main>", f'</main>\n<main lang="es" tabindex="-1" hidden>{other}</main>')
    for en, sp in (("Skip to content", "Ir al contenido"), ("Install", "Instalar"), ("Back up", "Copia de seguridad"), ("Source", "Código")):
        s = re.sub(rf'(<a (?:class="skip" )?href="[^"]*")>{en}</a>', rf'\1 data-es="{sp}">{en}</a>', s, count=1)
    return s


def install(s):                                  # its own table of texts, with Spanish
    t = json.loads((es / "install.json").read_text(encoding="utf-8"))
    extra = {"open": "This FM-1 runs an M-VAVE firmware this can't be installed over. Put the stock firmware back first "
                     "(\"Back to the stock firmware\"), then install this. The FM-1 reports: ",
             "reswhy": "D-50 data is not on this page: it is not ours to share. Install the firmware, then load the data with the "
                       "Fm1-D50 editor, in its FM-1 tab. Do you already have a .fdat file? Choose it here and it is written after "
                       "the install, or on its own with the button below. The file is read in this browser and never uploaded.",
             "reschoose": "Choose your .fdat file (optional):"}
    s = once(s, "const t = (k) => TEXT[lang][k];",
             f"TEXT.es = {js(t)};\nObject.assign(TEXT.en, {js(extra)});\nconst t = (k) => TEXT[lang][k] ?? TEXT.en[k];")
    s = once(s, "<h1>Install Fm1-D50</h1>", '<h1 data-es="Instalar Fm1-D50">Install Fm1-D50</h1>')
    s = once(s, "<title>", '<title data-es="Instalar · Fm1-D50">')
    for en, sp in (("Fm1-D50 is built on fm1-base and felucca-bsp, from Felucca by Leo Kuroshita (@kurogedelic), ",
                    "Fm1-D50 está hecho sobre fm1-base y felucca-bsp, que vienen de Felucca, de Leo Kuroshita (@kurogedelic), "),
                   ("Fm1-D50 by DspFreaks, with the PicoFaceD5 engine. Thanks to mwedmark for fm1-d50.",
                    "Fm1-D50 es de DspFreaks, con el motor PicoFaceD5. Gracias a mwedmark por fm1-d50."),
                   ("M-VAVE and FM-1 are trademarks of their respective owners.", "M-VAVE y FM-1 son marcas de sus dueños.")):
        s = once(s, en, f'<span data-es="{sp}">{en}</span>')
    s = once(s, '"resfail", "foreign"]', '"resfail", "foreign", "open"]')
    s = once(s, "else if (e && e.code && TEXT[lang][e.code])", "else if (e && e.code && t(e.code))")
    return once(s, "\napplyLang();\n", "\napplyLang();\nwindow.afInstallerLang = (l) => { lang = l; applyLang(); };\n")


def backup(s):                                   # an English page: lang.js translates what it shows
    t = json.loads((es / "backup.json").read_text(encoding="utf-8"))
    return s.replace("</body>", f"<script>window.AF_ES = {js(t)};</script>\n</body>", 1)


own = {"index.html": front, "install/index.html": install, "backup/index.html": backup}
for f in root.rglob("*.html"):
    up = "../" * (len(f.relative_to(root).parts) - 1)
    s = f.read_text(encoding="utf-8")
    if "theme.css" in s:
        continue
    s = s.replace("</head>", f'<link rel="stylesheet" href="{up}theme.css">\n</head>', 1)
    # the menu: no emulator and no manual (this page has neither); the backup page instead
    s = s.replace('<a href="emu/">Emulator</a>', '').replace('<a href="manual/">Manual</a>', '<a href="backup/">Back up</a>')
    rel = f.relative_to(root).as_posix()
    if rel in own:
        s = own[rel](s)
    wait = " defer" if rel == "install/index.html" else ""   # (the installer's script is a module: it runs late, and first)
    s = s.replace("</body>", f'<script src="{up}lang.js"{wait}></script>\n</body>', 1)
    if f.parent != root:                         # (the front page's header already says Fm1-D50)
        s = re.sub(r"(<body[^>]*>)", r'\1\n<div class="af-brand">Fm1-D50<span>DspFreaks</span></div>', s, count=1)
    f.write_text(s, encoding="utf-8")
PY
mkdir -p "$out" && find "$out" -mindepth 1 -delete && cp -r "$tmp/out/." "$out/"
echo "install page in $out"
