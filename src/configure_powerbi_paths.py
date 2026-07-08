from pathlib import Path

repo = Path(__file__).resolve().parents[1]
data = str((repo / "data" / "processed").resolve())
for path in (repo / "powerbi").rglob("*.tmdl"):
    text = path.read_text(encoding="utf-8")
    marker = 'File.Contents("'
    if marker not in text:
        continue
    start = text.index(marker) + len(marker)
    end = text.index('"', start)
    old = text[start:end]
    filename = Path(old).name
    text = text[:start] + str(Path(data) / filename) + text[end:]
    path.write_text(text, encoding="utf-8", newline="\n")
print(f"Updated Power BI paths to {data}")
