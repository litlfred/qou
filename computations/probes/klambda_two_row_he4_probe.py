#!/usr/bin/env python3
"""Out-of-sample 4He test of the post-hoc pattern P (qou-9f4h).

Preregistered in the addendum of docs/audits/2026-12-07-klambda-two-row-prereg.md
(commit 796e313fc) before any 4He number. P: k = 2 if lambda1 - lambda2 <= 1, else 1.
Pass iff |tower_P(4He)| <= 10. Same object and arithmetic as klambda_two_row_probe.py.

Run:  QOU_H3A_MPF=1 python3 computations/probes/klambda_two_row_he4_probe.py
"""
from __future__ import annotations

import json
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_H3A_MPF", "1")
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE))

from flint import acb  # noqa: E402

import mass_at_3A_proper as M  # noqa: E402
from klambda_rowcount_probe import phi_depth, rho, to_arb  # noqa: E402
from klambda_two_row_probe import RULES, real_ball  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402


def l2(s):
    return s[1] if len(s) > 1 else 0


ALL = {"k=1": lambda s: 1, "k=2": lambda s: 2, **RULES,
       "P": lambda s: 2 if s[0] - l2(s) <= 1 else 1}


def main() -> int:
    q, _h = M._q_pair()
    qa = to_arb(q)
    qi = 1 / qa
    Z, N = 2, 2
    n = 3 * (Z + N)
    word = M.atom_braid_word_3A(Z, N, q=q)
    ys = y_lambda_at(n, q_val=q)
    tow = {r: acb(0) for r in ALL}
    blocks = {}
    for shape, y in ys.items():
        ya = to_arb(y)
        if ya == 0:
            continue
        sigmas, dim, _ = M._cached_seminormal(tuple(shape), q)
        if dim == 0:
            continue
        shp = tuple(int(x) for x in shape)
        mus = rho(sigmas, dim, word).eig(multiple=True)
        per = {}
        for r, f in ALL.items():
            c = sum((acb(ya) * phi_depth(mu, qi, f(shp)) for mu in mus), acb(0))
            tow[r] += c
            per[r] = real_ball(c).str(12)
        blocks[str(list(shp))] = {"dim": dim, "c": per}
        print(shp, dim, {r: per[r][:16] for r in ("k=1", "k=2", "P")}, flush=True)
    res = {r: real_ball(v).str(15) for r, v in tow.items()}
    passP = bool(abs(tow["P"]) <= 10)
    out = {"q": qa.str(60), "atom": "he4", "n": n, "prereg": "796e313fc", "blocks": blocks,
           "tower": res, "P_passes": passP}
    for r, v in res.items():
        print(f"  {r:>11}: {v}")
    print("P passes:", passP)
    _awj(HERE / "klambda-two-row-he4.witness.json", q0_stamped(out, "proton"), indent=1)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
