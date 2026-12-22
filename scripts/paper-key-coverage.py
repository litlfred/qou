#!/usr/bin/env python3
"""Undefined citations and cross-references in a built paper, without TeX.

    python3 scripts/paper-key-coverage.py OUT_DIR [--max-list N] [--json FILE] [--baseline FILE]

OUT_DIR is what `scripts/build-paper-pdf.sh --tex-only --out-dir OUT_DIR`
writes: main.tex, chapters/*.tex and the PDF's copy of references.bib. This
reads what LaTeX would read and reports the two things latexmk reports only
after a full build:

  - citation keys (\\cite, \\citep, \\nocite, ...) with no entry in the
    bibliography that main.tex names (bibtex: "Citation ... undefined");
  - reference targets (\\ref, \\pageref, \\eqref, \\autoref, \\cref,
    \\hyperref[...]) with no \\label (LaTeX: "Reference ... undefined").

Exit 0 when both are empty, 1 when either is not, 2 when OUT_DIR is not a
built paper. With --baseline (the --json of the same scan on the PR's base),
only keys the base did NOT already have undefined fail; the others are listed
as carried from the base, so a PR is not failed for main's own debt. Why it exists: on 2026-12-13 the default paper built with 1959
undefined citations and 680 undefined references, the Paper PDF job refused
to publish, and the live PDF stayed two days old with nothing on a PR to say
so (issue: see scripts/paper-preflight.sh).

It is a text scan, not TeX: a key built by a macro at expansion time is not
seen, and a key containing `#` (a macro parameter) is skipped.
"""
import argparse
import json
import re
import sys
from pathlib import Path

COMMENT = re.compile(r"(?<!\\)%.*")
VERB = re.compile(r"\\begin\{(verbatim|lstlisting|minted)\}.*?\\end\{\1\}", re.S)
CITE = re.compile(r"\\(?:[A-Za-z]*cite[a-zA-Z]*|nocite)\*?\s*(?:\[[^\]]*\]\s*){0,2}\{([^}]*)\}")
REF = re.compile(r"\\(?:ref|pageref|eqref|autoref|cref|Cref|nameref|vref)\*?\s*\{([^}]*)\}")
HYPERREF = re.compile(r"\\hyperref\s*\[([^\]]*)\]")
LABEL = re.compile(r"\\label\s*\{([^}]*)\}")
BIBDB = re.compile(r"\\bibliography\s*\{([^}]*)\}|\\addbibresource\s*\{([^}]*)\}")
BIBKEY = re.compile(r"^\s*@\s*(?!comment|preamble|string)[A-Za-z]+\s*[{(]\s*([^,\s]+)\s*,", re.M | re.I)
INPUT = re.compile(r"\\(?:input|include)\s*\{([^}]*)\}")


def strip(text: str) -> str:
    text = VERB.sub(lambda m: re.sub(r"[^\n]", " ", m.group()), text)
    return "\n".join(COMMENT.sub("", line) for line in text.split("\n"))


def sources(out: Path) -> list[Path]:
    """main.tex and every file it \\input s, followed transitively."""
    seen, todo, files = set(), [out / "main.tex"], []
    while todo:
        f = todo.pop()
        if f in seen or not f.is_file():
            continue
        seen.add(f)
        files.append(f)
        for m in INPUT.finditer(strip(f.read_text(encoding="utf-8", errors="replace"))):
            name = m.group(1).strip()
            if "#" in name or "\\" in name:
                continue
            p = Path(name) if Path(name).is_absolute() else out / name
            todo.append(p if p.suffix == ".tex" else p.with_name(p.name + ".tex"))
    return files


def keys(m: re.Match, group: int = 1) -> list[str]:
    return [k.strip() for k in m.group(group).split(",") if k.strip() and "#" not in k]


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("out")
    ap.add_argument("--max-list", type=int, default=25)
    ap.add_argument("--json")
    ap.add_argument("--baseline")
    a = ap.parse_args()
    out = Path(a.out)
    if not (out / "main.tex").is_file():
        print(f"? {out}/main.tex not found: run scripts/build-paper-pdf.sh --tex-only --out-dir {out}", file=sys.stderr)
        return 2

    cites: dict[str, str] = {}
    refs: dict[str, str] = {}
    labels: set[str] = set()
    bibdbs: list[str] = []
    files = sources(out)
    for f in files:
        text = strip(f.read_text(encoding="utf-8", errors="replace"))
        where = lambda m: f"{f.relative_to(out) if f.is_relative_to(out) else f}:{text.count(chr(10), 0, m.start()) + 1}"
        for m in CITE.finditer(text):
            for k in keys(m):
                if k != "*":
                    cites.setdefault(k, where(m))
        for m in REF.finditer(text):
            for k in keys(m):
                refs.setdefault(k, where(m))
        for m in HYPERREF.finditer(text):
            for k in keys(m):
                refs.setdefault(k, where(m))
        labels.update(k.strip() for k in (m.group(1) for m in LABEL.finditer(text)) if k.strip())
        for m in BIBDB.finditer(text):
            bibdbs += [b.strip() for b in (m.group(1) or m.group(2)).split(",") if b.strip()]

    entries: set[str] = set()
    missing_db = []
    for b in bibdbs:
        p = out / (b if b.endswith(".bib") else b + ".bib")
        if p.is_file():
            entries.update(BIBKEY.findall(p.read_text(encoding="utf-8", errors="replace")))
        else:
            missing_db.append(str(p))

    undef_cites = sorted(k for k in cites if k not in entries)
    undef_refs = sorted(k for k in refs if k not in labels)
    print(f"==> scanned {len(files)} file(s): {len(cites)} citation key(s) against {len(entries)} bibliography "
          f"entr(ies) in {', '.join(bibdbs) or 'NO \\bibliography'}; {len(refs)} reference target(s) against {len(labels)} label(s)")
    # Bibliography findings are QA warnings, never a gate (owner, 2026-12-19
    # 01:59Z: "Biblio is not supposed to be merge gate. Only qa"): missing
    # databases and undefined citation keys are reported, and only undefined
    # \ref / \hyperref targets fail the scan.
    for p in missing_db:
        print(f"::warning::bibliography database {p} does not exist (QA warning, not a gate)")
    if not bibdbs:
        print("::warning::no \\bibliography in the build (QA warning, not a gate)")
    base = json.loads(Path(a.baseline).read_text()) if a.baseline else {}
    failing = False
    for name, undef, src, bkey in (("citation", undef_cites, cites, "undefined_citations"),
                                   ("reference", undef_refs, refs, "undefined_references")):
        old = set(base.get(bkey, {})) if a.baseline else set()
        new = [k for k in undef if k not in old]
        carried = [k for k in undef if k in old]
        if carried:
            print(f"  {len(carried)} undefined {name} key(s) are carried from the base, not added here "
                  f"(e.g. {', '.join(carried[:5])})")
        if not new:
            print(f"✓ no {'new ' if a.baseline else ''}undefined {name} key")
            continue
        if name == "citation":
            print(f"::warning::{len(new)} {'new ' if a.baseline else ''}undefined citation key(s) (bibliography: QA warning, not a gate)")
        else:
            failing = True
        print(f"{'⚠' if name == 'citation' else '✗'} {len(new)} {'new ' if a.baseline else ''}undefined {name} key(s); first use of each:")
        for k in new[: a.max_list]:
            print(f"    {k}    ({src[k]})")
        if len(new) > a.max_list:
            print(f"    ... and {len(new) - a.max_list} more (--max-list N, or --json FILE)")
        print(f"    fix: add the {'bibliography entry (folio/references/<key>.json + ORDER)' if name == 'citation' else '\\label, or point the link at a label that exists'}")
    if a.json:
        Path(a.json).write_text(json.dumps({
            "undefined_citations": {k: cites[k] for k in undef_cites},
            "undefined_references": {k: refs[k] for k in undef_refs},
            "missing_bibliography": missing_db,
        }, indent=1) + "\n")
    return 1 if failing else 0


if __name__ == "__main__":
    sys.exit(main())
