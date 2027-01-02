#!/usr/bin/env python3
# polynomial_q_not_applicable: text scan, not a q-series compute.
"""List every page that uses, or may use, the old rule "down-down = inverse crossing".

Three nets over the tracked folio pages:
  words    wordings of the rule (typed crossing, T_nn, dd/nn with an inverse
           letter, averaged p-n crossing, orientation as flavour, pair census)
  numbers  the published values the rule produces
  links    pages that cite one of the blocks whose content is the rule

Each page found must have an entry in flavour_rule_pages.json:
  i    a theorem on given letters: only the sentence naming them up/down changes
  ii   the content is the difference between up and down, p and n, pp and nn
  iii  a mention, a link, or a false hit: nothing to change

Run:   python3 computations/audits/flavour_rule_page_scan.py          (exit 1 on an unlisted page)
       python3 computations/audits/flavour_rule_page_scan.py --write  (rewrite the Markdown list)
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
TABLE = Path(__file__).with_name("flavour_rule_pages.json")
REPORT = ROOT / "docs/audits/2027-01-01-flavour-rule-pages.md"
SKIP = ("/lean/", "definition-index", "volume-index")
WORDS = {
    "typed": r"(?i)typed[- ]crossing|typed Hecke|flavou?r[- ]typed",
    "Tnn": r"T_\{?\\?(?:mathrm\{)?\{?(?:nn|mix|pp)",
    "dd": r"(?:\bdd\b|\\mathfrak\{?d\}?\s*\\?,?\s*\\mathfrak\{?d|down[- –]down|\bnn\b|neutron[- –]+neutron|n,\s*n\))"
          r".{0,120}(?:\\sigma[^$]{0,10}\^\{?-1|inverse|negative|-\s*\(q - q|- ?h\b|z ?- ?h)",
    "mixed": r"(?:mixed|p-n|pn|ud).{0,80}(?:averag|tfrac12|\\tfrac\{1\}\{2\}|h/2|\\tfrac h2)",
    "orient": r"(?i)(?:up|down|proton|neutron|flavou?r|nucleon).{0,90}(?:crossing[- ]orientation|orientation partition|"
              r"positive[- ]orientation|negative[- ]orientation|crossing sign|mirror knot)|"
              r"(?:crossing[- ]orientation|orientation partition).{0,90}(?:up|down|proton|neutron|flavou?r)",
    "type": r"(?i)crossing types?.{0,80}(?:flavou?r|isospin)|(?:flavou?r|isospin).{0,80}crossing types?|"
            r"\\mathfrak\{?d\}?\\text\{-\}\\mathfrak\{?d.{0,60}(?:negative|inverse)",
    "census": r"n_\{?\\?(?:mathrm\{)?nn|p_-|\\Delta_\\beta",
}
NUMBERS = (r"width-length|S_\{16\}|(?<!\d)0\.(?:9386|9294|4491|4447|7836|78174|6293|4751|24730|1515|03675|14379|0855|0548|15314|5231)"
           r"|(?<!\d)(?:1\.4285|2\.0710|5\.514|3\.396|6\.839)")
CORE = ("typed-crossing-operator nucleon-hecke-element beta-decay-transfer-matrix neutron-qvalue-symbolic "
        "qbeta-counit-closed-form typed-garside-element canonical-braid-interface-composition "
        "inter-nucleon-channel-color-tube ground-state-ordering deuteron-binding-dressing-proton-net calibration-lengths "
        "chi-per-irrep-cyclotomic-closed-forms spectral-decomposition-qvalue qbeta-trace-counit-convergence atomic-braid "
        "transfer-matrix-operator skein-polynomial-transfer-matrix pair-skein-mass-formula "
        "borromean-baryon-mass-formula").split()
LINKS = r"(?:def|prop|thm|cor|lem|rem|conj|ident|ex|tbl):(?:" + "|".join(CORE) + r")(?![\w-])"


def scan() -> dict[str, list[str]]:
    files = subprocess.run(["git", "ls-files", "folio/*.md"], cwd=ROOT, capture_output=True, text=True,
                           check=True).stdout.split("\n")
    hits: dict[str, list[str]] = {}
    for f in files:
        if not f or any(s in f for s in SKIP):
            continue
        md = (ROOT / f).read_text(errors="ignore")
        ts = (ROOT / f).with_suffix(".ts")
        src = md + "\n" + (ts.read_text(errors="ignore") if ts.exists() else "")
        nets = ["words"] if any(re.search(p, md) for p in WORDS.values()) else []
        nets += ["numbers"] if re.search(NUMBERS, src) else []
        nets += ["links"] if re.search(LINKS, src) else []
        if nets or Path(f).stem in CORE:
            hits[f] = nets
    return hits


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--write", action="store_true")
    a = ap.parse_args()
    table = json.loads(TABLE.read_text())
    hits = scan()
    missing = sorted(f for f in hits if f not in table)
    gone = sorted(f for f in table if not (ROOT / f).exists())
    for f in missing:
        print("not classified:", f, hits[f])
    for f in gone:
        print("listed but absent:", f)
    print(len(hits), "pages found;", dict(sorted(Counter(v[0] for v in table.values()).items())), "in the list")
    if a.write:
        head = {"i": "Theorem on given letters: only the sentence naming them changes",
                "ii": "The content is the difference itself", "iii": "Nothing to change under this ruling"}
        out = ["# Pages that use, or mention, the old flavour rule", "",
               "Companion to [the audit](2027-01-01-flavour-rule-audit.md). Written by "
               "`python3 computations/audits/flavour_rule_page_scan.py --write`; the entries are in "
               "`computations/audits/flavour_rule_pages.json`.", ""]
        for c in ("i", "ii", "iii"):
            rows = sorted((f, v) for f, v in table.items() if v[0] == c)
            full = c == "ii"
            out += [f"## ({c}) {head[c]}: {len(rows)} pages", "",
                    "| Page | What | Left if like pairs are equal and mixed pairs averaged | Advice |" if full
                    else "| Page | What |", "|---|---|---|---|" if full else "|---|---|"]
            out += [f"| [{f.removeprefix('folio/meqou-').removesuffix('.md')}](../../{f}) | "
                    + " | ".join(v[1:] if full else v[1:2]) + " |" for f, v in rows]
            out.append("")
        REPORT.write_text("\n".join(out))
    return 1 if missing or gone else 0


if __name__ == "__main__":
    sys.exit(main())
