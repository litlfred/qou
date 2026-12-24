#!/usr/bin/env python3
"""Ground-level L, J and parity, Z = 1..36 (bean qou-zf2b, milestone qou-zfm0).

Route fixed in computations/benchmarks/PREREGISTRATION_ground_terms_LJ_zf2b.md
(committed before this script). Route M+H1+H2+H3:
  M, H1  as in ground_multiplicity_zf2b.py (Madelung Selected input; Hund 1 Conditional);
  H2     largest L among the largest-S terms of l^N: Selected input;
  H3     J from the sign of zeta_LS = zeta * sum(m_l m_s) / (L S) on the stretched
         determinant, Conditional on the named hypothesis H-zeta (zeta_nl > 0);
  parity (-1)^(sum l), derived.
Terms are found by exact enumeration of Slater determinants; all arithmetic is
Fraction / int. Comparison values: the NIST ASD ground levels cited in
ground_multiplicity_zf2b.py (same query, accessed 2026-12-19).
"""
from __future__ import annotations
import json
from collections import Counter
from fractions import Fraction
from itertools import combinations
from pathlib import Path
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)

from ground_multiplicity_zf2b import NIST, predict, occ

HERE = Path(__file__).resolve().parent
LVAL = {"s": 0, "p": 1, "d": 2, "f": 3}
LLET = "SPDFGHIK"
HALF = Fraction(1, 2)


def terms(l: int, n: int) -> list[tuple[Fraction, int]]:
    """(S, L) terms of l^n, by peeling the (M_L, M_S) table of all determinants."""
    orbs = [(ml, ms) for ml in range(-l, l + 1) for ms in (HALF, -HALF)]
    table = Counter()
    for det in combinations(orbs, n):
        table[(sum(o[0] for o in det), sum(o[1] for o in det))] += 1
    out = []
    while +table:
        ml = max(k[0] for k, v in table.items() if v > 0)
        ms = max(k[1] for k, v in table.items() if v > 0 and k[0] == ml)
        L, S = ml, ms
        out.append((S, L))
        for a in range(-L, L + 1):
            m = -S
            while m <= S:
                table[(a, m)] -= 1
                m += 1
    return out


def stretched(l: int, n: int, S: Fraction, L: int):
    """A determinant with M_L = L, M_S = S, if it is unique; return sum m_l m_s over it."""
    orbs = [(ml, ms) for ml in range(-l, l + 1) for ms in (HALF, -HALF)]
    hits = [d for d in combinations(orbs, n) if sum(o[0] for o in d) == L and sum(o[1] for o in d) == S]
    assert len(hits) == 1, (l, n, S, L, len(hits))
    return sum(Fraction(o[0]) * o[1] for o in hits[0])


def level(cfg: dict[str, int]) -> dict:
    parity = sum(LVAL[s[1]] * k for s, k in cfg.items()) % 2
    open_ = [(s, k) for s, k in cfg.items() if 0 < k < 2 * (2 * LVAL[s[1]] + 1)]
    if not open_:
        return dict(S=Fraction(0), L=0, J=Fraction(0), parity=parity, zeta_LS_over_zeta=None)
    if len(open_) > 1:
        # Only the unscored diagnostic reaches here (the Madelung route leaves one open
        # subshell). Handled only when every open subshell has L = 0 at H1+H2, so the
        # level is S = sum of the S values, L = 0, J = S; otherwise refused.
        parts = []
        for sub, k in open_:
            ts = terms(LVAL[sub[1]], k)
            Sm = max(S for S, _ in ts)
            parts.append((Sm, max(Lv for S, Lv in ts if S == Sm)))
        assert all(Lv == 0 for _, Lv in parts), cfg
        S = sum(S for S, _ in parts)
        return dict(S=S, L=0, J=S, parity=parity, zeta_LS_over_zeta=None)
    sub, k = open_[0]
    l = LVAL[sub[1]]
    ts = terms(l, k)
    Smax = max(S for S, _ in ts)                      # H1
    L = max(Lv for S, Lv in ts if S == Smax)          # H2
    S = Smax
    if L == 0 or S == 0:
        return dict(S=S, L=L, J=S + L, parity=parity, zeta_LS_over_zeta=None)
    r = stretched(l, k, S, L) / (L * S)               # zeta_LS / zeta, exact
    J = abs(L - S) if r > 0 else L + S                # H3 given zeta > 0
    return dict(S=S, L=L, J=J, parity=parity, zeta_LS_over_zeta=r)


def nist_level(s: str) -> dict:
    mult = int(s[0])
    L = LLET.index(s[1])
    odd = "*" in s
    j = s[s.index("<") + 1:s.index(">")] if "<" in s else s[-1]
    J = Fraction(j)
    return dict(S=Fraction(mult - 1, 2), L=L, J=J, parity=1 if odd else 0)


def fmt(d: dict) -> str:
    return f"{int(2 * d['S'] + 1)}{LLET[d['L']]}{'*' if d['parity'] else ''}{d['J']}"


def run(use_nist_config: bool):
    rows, c = [], Counter()
    for z, (sym, shells, lev) in NIST.items():
        cfg = occ(shells) if use_nist_config else predict(z)[0]
        p, t = level(cfg), nist_level(lev)
        ok = {k: p[k] == t[k] for k in ("L", "J", "parity")}
        ok["full"] = all(ok.values()) and p["S"] == t["S"]
        c.update(k for k, v in ok.items() if v)
        rows.append(dict(Z=z, symbol=sym, predicted=fmt(p), nist=fmt(t), nist_string=lev,
                         zeta_LS_over_zeta=None if p["zeta_LS_over_zeta"] is None else str(p["zeta_LS_over_zeta"]),
                         **{f"{k}_match": v for k, v in ok.items()}))
    counts = {k: f"{c[k]}/36" for k in ("L", "J", "parity", "full")}
    misses = [r["symbol"] for r in rows if not r["full_match"]]
    return rows, counts, misses


if __name__ == "__main__":
    rows, counts, misses = run(False)
    drows, dcounts, dmisses = run(True)
    out = dict(bean="qou-zf2b",
               preregistration="computations/benchmarks/PREREGISTRATION_ground_terms_LJ_zf2b.md",
               route="M+H1+H2+H3 (Madelung, H2 Selected input; cost separation, Hund 1 Conditional; "
                     "H3 Conditional on H-zeta: zeta_nl > 0; parity derived)",
               scored_counts=counts, full_misses=misses, rows=rows,
               diagnostic_unscored=dict(note="steps 4-6 on the NIST configuration (measured input)",
                                        counts=dcounts, full_misses=dmisses))
    (HERE / "ground-terms-LJ-zf2b.witness.json").write_text(json.dumps(q0_stamped(out, "independent",
    reason="reads no value of q0: L, J and parity from integer shell occupancies"), indent=1) + "\n")
    print("scored:", counts, "misses:", misses)
    print("diagnostic (NIST config):", dcounts, "misses:", dmisses)
    for r in rows:
        print(f"{r['Z']:3} {r['symbol']:3} pred {r['predicted']:8} nist {r['nist']:8} zLS/z={r['zeta_LS_over_zeta']}")
