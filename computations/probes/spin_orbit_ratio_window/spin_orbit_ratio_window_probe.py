#!/usr/bin/env python3
"""Which part of the (C, D) plane gives the shell closures, and do corpus pairs lie in it?

Preregistered in PREREGISTRATION.md (same directory) before the first run. mpmath mpf only.
Convention (units of hbar omega): e = n + 3/2 - C l.s - D (l(l+1) - n(n+3)/2).
"""
from __future__ import annotations
from qou_substrate.witness import _mpf_strict_json_default
import json, sys
from pathlib import Path
from mpmath import mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP, COMP / "substrate", COMP.parent / "tools" / "qou-substrate" / "python"):
    sys.path.insert(0, str(p))
from q_parameter import Q_MP as Q0  # noqa: E402  proton pin

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()
MAGIC = [2, 8, 20, 28, 50, 82, 126]
LAM = mp.log(Q0)
H = Q0 - 1


def levels(C, D, Nmax=12):
    out = []
    for n in range(Nmax + 1):
        for l in range(n % 2, n + 1, 2):
            chans = [(mp.mpf(1) / 2, 2)] if l == 0 else [(l + mp.mpf(1) / 2, 2 * l + 2), (l - mp.mpf(1) / 2, 2 * l)]
            for j, d in chans:
                ls = (j * (j + 1) - l * (l + 1) - mp.mpf(3) / 4) / 2
                out.append((n + mp.mpf(3) / 2 - C * ls - D * (l * (l + 1) - mp.mpf(n * (n + 3)) / 2), d))
    out.sort(key=lambda t: t[0])
    return out


def score(lv, cmax=184):
    cum, gaps = 0, []
    for i, (e, d) in enumerate(lv[:-1]):
        cum += d
        if cum > cmax:
            break
        gaps.append((lv[i + 1][0] - e, cum))
    top = sorted(gaps, key=lambda g: -g[0])[:7]
    cl = sorted(c for _, c in top)
    hits = len(set(cl) & set(MAGIC))
    return hits, cl


def main():
    NC, ND = 61, 41
    Cmax, Dmax = mp.mpf("0.30"), mp.mpf("0.06")
    window, best = [], (0, None)
    ncount = {}
    for i in range(NC):
        C = Cmax * i / (NC - 1)
        for k in range(ND):
            D = Dmax * k / (ND - 1)
            hits, cl = score(levels(C, D))
            ncount[hits] = ncount.get(hits, 0) + 1
            if hits > best[0]:
                best = (hits, (C, D))
            if hits >= 6:
                window.append((C, D, hits, cl))
    mho = score(levels(mp.mpf("0.14"), mp.mpf("0.024")))
    cands = {}
    for cn, C in (("q-1", H), ("(q-1)/2", H / 2), ("tanh(lam/2)", (Q0 - 1) / (Q0 + 1))):
        for dn, D in (("0", mp.mpf(0)), ("(q-1)/8", H / 8), ("(q-1)/4", H / 4), ("(q-1)/2", H / 2), ("ln q", LAM)):
            hits, cl = score(levels(C, D))
            cands[f"C={cn}, D={dn}"] = dict(C=mp.nstr(C, 8), D=mp.nstr(D, 8), hits=hits, closures=cl)
    ratios = [C / D for C, D, h, _ in window if D > 0]
    res = dict(
        grid=dict(NC=NC, ND=ND, Cmax="0.30", Dmax="0.06"),
        hit_histogram={str(k): v for k, v in sorted(ncount.items())},
        mho_208Pb_comparison=dict(hits=mho[0], closures=mho[1]),
        window_size=len(window),
        window_C_range=[mp.nstr(min(w[0] for w in window), 6), mp.nstr(max(w[0] for w in window), 6)] if window else None,
        window_D_range=[mp.nstr(min(w[1] for w in window), 6), mp.nstr(max(w[1] for w in window), 6)] if window else None,
        window_ratio_range=[mp.nstr(min(ratios), 5), mp.nstr(max(ratios), 5)] if ratios else None,
        window_samples=[dict(C=mp.nstr(w[0], 5), D=mp.nstr(w[1], 5), hits=w[2], closures=w[3]) for w in window[:12]],
        corpus_candidates=cands,
        best=dict(hits=best[0], C=mp.nstr(best[1][0], 5), D=mp.nstr(best[1][1], 5)),
    )
    print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
    (HERE / "result.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
