"""F2d post-processing: the owner's "where could shortfall in bond words live?" descriptors.

Pre-registered (sent to the lead before running): descriptors, not selectors.
  s_a, s_b   strands of nucleon a (0..2) and nucleon b (3..5) touched by the bond letters
             (V(i) acts on strands i, i+1, i+2); exact from the word.
  brunnian   '1' if some pairwise linking number between closure components is nonzero, else
             '>=2 (all lk = 0)'; higher Milnor / Vassiliev order is not computed (no tooling).
  writhe, crossings  from the run table.
Reports beta1/[2] - 1 and beta2/[3] - 1 grouped by each descriptor (n, median, min, max).
Reads computations/probes/mtower/f2d_gg_bond_options_probe.out.txt.  Exact decimal strings
from the run are carried as mpmath numbers; nothing is recomputed or fitted.

Run from the repository root:
    python3 computations/probes/mtower/f2d_descriptors_post.py
"""
import re
from pathlib import Path

import mpmath as mp

OUT = Path(__file__).resolve().parent / "f2d_gg_bond_options_probe.out.txt"
ROW = re.compile(r"^\s{2}(V[0-3](?:V[0-3])*)\s+(\*?)\s*(\d+)\s*\|\s*(\S+)\s+(\S+)\s*\|\s*(\d+)\s+(\{.*?\})\s+(\d+)\s+(-?\d+)\s*\|(.*)$")


def shared(word):
    idx = [int(word[i + 1]) for i in range(0, len(word), 2)]
    strands = set()
    for s in idx:
        strands |= {s, s + 1, s + 2}
    return len(strands & {0, 1, 2}), len(strands & {3, 4, 5})


def summary(label, groups):
    print(f"\n  by {label}:")
    print(f"    {'class':<22} {'n':>4} | {'beta1/[2]-1 median':>18} {'min':>11} {'max':>11} |"
          f" {'beta2/[3]-1 median':>18} {'min':>11} {'max':>11}")
    for key in sorted(groups, key=str):
        rs = groups[key]
        b1 = sorted(r["b1"] for r in rs); b2 = sorted(r["b2"] for r in rs)
        print(f"    {str(key):<22} {len(rs):>4} | {mp.nstr(b1[len(b1) // 2], 6):>18} {mp.nstr(b1[0], 5):>11}"
              f" {mp.nstr(b1[-1], 5):>11} | {mp.nstr(b2[len(b2) // 2], 6):>18} {mp.nstr(b2[0], 5):>11}"
              f" {mp.nstr(b2[-1], 5):>11}")


def main():
    with mp.workdps(max(40, mp.mp.dps)):
        _run_main()


def _run_main():
    rows = []
    for line in OUT.read_text().splitlines():
        m = ROW.match(line)
        if not m:
            continue
        word, pj, cr, b1, b2, ncomp, lk, pcs, wr, rest = m.groups()
        sa, sb = shared(word)
        rows.append(dict(word=word, pj=bool(pj), cr=int(cr), b1=mp.mpf(b1), b2=mp.mpf(b2),
                         ncomp=int(ncomp), brun="1" if lk != "{}" else ">=2 (all lk=0)",
                         pcs=int(pcs), wr=int(wr), sa=sa, sb=sb))
    print(f"parsed {len(rows)} rows from {OUT.name}")
    for label, key in (("shared strands (s_a, s_b)", lambda r: (r["sa"], r["sb"])),
                       ("Brunnian order (first level only)", lambda r: r["brun"]),
                       ("bond writhe", lambda r: r["wr"]),
                       ("crossing count", lambda r: r["cr"]),
                       ("pure junction", lambda r: "pure" if r["pj"] else "touches nucleon"),
                       ("closure components", lambda r: r["ncomp"])):
        groups = {}
        for r in rows:
            groups.setdefault(key(r), []).append(r)
        summary(label, groups)
    print("\n  pure-junction rows (descriptors):")
    for r in sorted((r for r in rows if r["pj"]), key=lambda r: (r["cr"], r["word"])):
        print(f"    {r['word']:<15} s=({r['sa']},{r['sb']}) brun {r['brun']:<15} wr {r['wr']:>2} cr {r['cr']:>2}"
              f"  beta1/[2]-1 {mp.nstr(r['b1'], 6):>11}  beta2/[3]-1 {mp.nstr(r['b2'], 6):>11}")
    print("\nDescriptors only: no selection, no adoption.  Higher Milnor/Vassiliev order not computed.")


if __name__ == "__main__":
    main()
