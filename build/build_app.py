"""Rebuild app/app.R from build/page.html, build/scene.svg and build/app_template.R.

Run from the repository root:  python3 build/build_app.py
The page is embedded in app.R as the string PAGINA. Every line is written as a
single-quoted R string; lines longer than 900 characters are split into chunks
because the R console truncates input lines above 4094 characters.
"""
from pathlib import Path

root = Path(__file__).resolve().parent.parent
page = (root / "build/page.html").read_text(encoding="utf-8")
page = page.replace("{{SCENE}}", (root / "build/scene.svg").read_text(encoding="utf-8"))
(root / "outputs/observatorio.html").write_text('<!DOCTYPE html>\n<meta charset="utf-8">\n' + page, encoding="utf-8")


def esc(s):
    return "'" + s.replace("\\", "\\\\").replace("'", "\\'") + "'"


N, out = 900, []
for line in page.split("\n"):
    if len(line) <= N:
        out.append(esc(line))
    else:
        chunks = ",\n  ".join(esc(line[i:i + N]) for i in range(0, len(line), N))
        out.append("paste0(\n  " + chunks + "\n)")

template = (root / "build/app_template.R").read_text(encoding="utf-8")
(root / "app/app.R").write_text(template.replace("{{LINES}}", ",\n".join(out)), encoding="utf-8")
print("app/app.R and outputs/observatorio.html written")
