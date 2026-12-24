#!/usr/bin/env python3
"""liquid-placeholder-check — no computed-value placeholder may reach a reader unresolved.

Content blocks quote computed values with a Liquid reference,

    $m_\\tau/m_e \\approx {{ qou.computations.accuracy.accuracy-headlines.data.m_tau_over_m_e_pred | precision: 6 }}$

and the site build substitutes the value from the witness. A reference the
substitution does not recognise is left in the page as raw text, which the
site shows in red. On 2026-12-03 thirty such references were live, in three
introduction blocks (the 26-parameter table among them): each closed with a
single `}` instead of `}}`, so the resolver never saw a reference at all, and
no check said so — the platform's `val-resolves` rule only examines text it
has already parsed as a reference.

Three checks, one verdict:

  malformed     (source) a `{{ <name>.<path>` opener that is not closed by
                `}}` with only filters between: the class above.
  unresolved    (source) a well-formed `{{ qou.computations.<...> }}` whose
                witness file or data key does not exist on disk. Other
                namespaces (`qou.library.*`, `folio-assistant-sci.*`) are
                counted and left to the platform's `val-resolves`.
  rendered      (--site DIR) any `{{ <name>.<path>` text left in the built
                HTML, whatever the cause. This is the reader-facing check.

    python3 scripts/liquid-placeholder-check.py              # source checks
    python3 scripts/liquid-placeholder-check.py --site _site # + rendered HTML
    python3 scripts/liquid-placeholder-check.py --self-test

Exit 1 on any finding. Run as the compute-QA gate `liquid-placeholders`
(scripts/compute-qa.py), so its verdict reaches the QA page.
"""
from __future__ import annotations

import argparse
import html
import json
import re
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CONTENT = "folio"

# An opener: `{{` then a dotted name. LaTeX `{{}^{12}C}` has no dotted name after
# `{{`, so it never matches.
OPEN = re.compile(r"\{\{\s*[A-Za-z_][\w-]*\.[\w.\-\[\]]+")
# A complete reference: the dotted path, any `| filter` or `| filter: arg`, then `}}`.
GOOD = re.compile(
    r"\{\{\s*(?P<path>[A-Za-z_][\w-]*\.[\w.\-\[\]]+)(?:\s*\|\s*\w+(?:\s*:\s*[^|{}]+?)?)*\s*\}\}"
)


def _line(text: str, pos: int) -> int:
    return text.count("\n", 0, pos) + 1


def _lookup(obj, keys: list[str]) -> bool:
    for k in keys:
        if isinstance(obj, dict) and k in obj:
            obj = obj[k]
        elif isinstance(obj, list) and k.isdigit() and int(k) < len(obj):
            obj = obj[int(k)]
        else:
            return False
    return True


def resolve_computation(root: Path, path: str) -> str | None:
    """None when `qou.computations.<...>` resolves; otherwise why it does not."""
    segs = path.split(".")[2:]
    here = root / "computations"
    for i, seg in enumerate(segs):
        for name in (f"{seg}.witness.json", f"{seg}.json"):
            f = here / name
            if f.is_file():
                try:
                    data = json.loads(f.read_text(encoding="utf-8"))
                except ValueError:
                    return f"{f.relative_to(root)} is not JSON"
                if _lookup(data, segs[i + 1:]):
                    return None
                return f"key {'.'.join(segs[i + 1:])!r} not in {f.relative_to(root)}"
        if (here / seg).is_dir():
            here = here / seg
            continue
        return f"no witness for {'.'.join(segs[: i + 1])!r} under computations/"
    return "path names a directory, not a value"


def scan_source(root: Path) -> tuple[list[str], list[str], int]:
    malformed, unresolved, checked = [], [], 0
    base = root / CONTENT
    for p in sorted(base.rglob("*")):
        if p.suffix not in (".md", ".ts") or not p.is_file():
            continue
        text = p.read_text(encoding="utf-8", errors="replace")
        rel = p.relative_to(root)
        for m in OPEN.finditer(text):
            g = GOOD.match(text, m.start())
            if not g:
                snippet = text[m.start(): m.start() + 100].split("\n")[0]
                malformed.append(f"{rel}:{_line(text, m.start())}: {snippet}")
                continue
            path = g.group("path")
            if path.startswith("qou.computations."):
                checked += 1
                why = resolve_computation(root, path)
                if why:
                    unresolved.append(f"{rel}:{_line(text, m.start())}: {path} ({why})")
    return malformed, unresolved, checked


# What a reader is MEANT to see literally, so not a placeholder left unresolved:
# text in <code>/<pre> (a docstring, a workflow line, a bean quoting the syntax),
# a GitHub Actions expression `${{ github.sha }}`, and a path written as a
# pattern (`{{ qou.computations.<witness>.<json path> }}`, `{{ qou.library.… }}`),
# whose path ends in a dot because the next segment is a stand-in.
LITERAL = re.compile(r"<(pre|code)\b[^>]*>.*?</\1>", re.S | re.I)


def _reader_text(raw: str) -> str:
    return html.unescape(LITERAL.sub(" ", raw))


def scan_site(site: Path) -> list[str]:
    out = []
    for p in sorted(site.rglob("*.html")):
        text = _reader_text(p.read_text(encoding="utf-8", errors="replace"))
        seen: dict[str, int] = {}
        for m in OPEN.finditer(text):
            if m.start() > 0 and text[m.start() - 1] == "$":
                continue  # ${{ … }}: a GitHub Actions expression
            if m.group(0).endswith("."):
                continue  # a pattern: the next segment is <name>, … or ...
            k = m.group(0)
            seen[k] = seen.get(k, 0) + 1
        for k, n in seen.items():
            out.append(f"{p.relative_to(site)}: {k}" + (f" (x{n})" if n > 1 else ""))
    return out


def run(root: Path, site: Path | None) -> int:
    malformed, unresolved, checked = scan_source(root)
    rendered = scan_site(site) if site else []
    for title, rows in (("malformed (not closed by `}}`)", malformed),
                        ("unresolved computation reference", unresolved),
                        ("left unresolved in the rendered site", rendered)):
        if rows:
            print(f"FAIL {title}: {len(rows)}")
            for r in rows:
                print(f"  {r}")
    n = len(malformed) + len(unresolved) + len(rendered)
    if n:
        print(f"FAIL liquid-placeholders: {n} placeholder(s) a reader would see raw")
        return 1
    print(f"PASS liquid-placeholders: 0 malformed, {checked} computation reference(s) resolve"
          + (f", 0 raw in {site}" if site else ""))
    return 0


def self_test() -> int:
    with tempfile.TemporaryDirectory() as td:
        r = Path(td)
        (r / "computations" / "acc").mkdir(parents=True)
        (r / "computations" / "acc" / "head.witness.json").write_text('{"data": {"x": 1.5}}')
        (r / CONTENT).mkdir()
        blk = r / CONTENT / "b.md"
        site = r / "site"
        site.mkdir()

        def case(md: str, page: str = "<p>ok</p>") -> tuple[int, int, int]:
            blk.write_text(md)
            (site / "i.html").write_text(page)
            m, u, _ = scan_source(r)
            return len(m), len(u), len(scan_site(site))

        cases = [
            ("good", "$ {{ qou.computations.acc.head.data.x | precision: 3 }}$ {{}^{12}C}", (0, 0, 0)),
            ("single brace", "$ {{ qou.computations.acc.head.data.x | precision: 3 }$", (1, 0, 0)),
            ("missing key", "{{ qou.computations.acc.head.data.y }}", (0, 1, 0)),
            ("missing file", "{{ qou.computations.acc.nope.data.x }}", (0, 1, 0)),
            ("other namespace", "{{ qou.library.wang-ame2020.x }}", (0, 0, 0)),
        ]
        bad = 0
        for name, md, want in cases:
            got = case(md)
            if got != want:
                print(f"SELFTEST FAIL {name}: got {got}, want {want}")
                bad += 1
        got = case("x", "<td>{{ qou.computations.acc.head.data.x &#x7C; precision: 3 }</td>")
        if got[2] != 1:
            print(f"SELFTEST FAIL rendered: got {got}")
            bad += 1
        for name, page in [
            ("code", "<p>write <code>{{ qou.computations.acc.head.data.x }}</code></p>"),
            ("pre", "<pre>run: x --files ${{ steps.changed.outputs.files }}</pre>"),
            ("actions", "<td>${{ github.event.pull_request.base.sha }}</td>"),
            ("pattern", "<td>as {{ qou.computations.&lt;witness&gt;.&lt;path&gt; }}</td>"),
        ]:
            got = case("x", page)
            if got[2] != 0:
                print(f"SELFTEST FAIL literal {name}: got {got}")
                bad += 1
        if bad:
            return 1
    print("SELFTEST PASS liquid-placeholders (10 cases)")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--site", type=Path, help="also scan this built site's HTML")
    ap.add_argument("--self-test", action="store_true")
    a = ap.parse_args()
    if a.self_test:
        return self_test()
    return run(ROOT, a.site)


if __name__ == "__main__":
    sys.exit(main())
