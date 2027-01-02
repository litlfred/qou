#!/usr/bin/env python3
"""Per-block shape depths k_lambda = l(lambda) and lambda_1 for the brane tower (qou-9f4h).

Preregistered in docs/audits/2026-12-07-klambda-rowcount-prereg.md before this ran. Same object
and arithmetic as klambda_pressure_depth_probe.py (PR #12721): ball arithmetic at 256 bits,
certified eigenvalue enclosures, no float64, no AME input.

Run:  QOU_H3A_MPF=1 python3 computations/probes/klambda_rowcount_probe.py
"""
from __future__ import annotations

import json
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped, WitnessBuilder as _WB  # noqa: E402,F401
import os
import sys
import time
from pathlib import Path

os.environ.setdefault("QOU_H3A_MPF", "1")
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))

import flint  # noqa: E402
from flint import acb, acb_mat, arb  # noqa: E402

import mass_at_3A_proper as M  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402

PREC = 256
flint.ctx.prec = PREC
ATOMS = {"deuteron": (1, 1), "tritium": (1, 2), "he3": (2, 1)}


def to_arb(x) -> arb:
    return arb(str(x)) if not isinstance(x, int) else arb(x)


def mat_from_obj(a) -> acb_mat:
    n = a.shape[0]
    return acb_mat([[acb(to_arb(a[i, j])) for j in range(n)] for i in range(n)])


def rho(sigmas, dim, word) -> acb_mat:
    eye = acb_mat([[acb(1 if i == j else 0) for j in range(dim)] for i in range(dim)])
    m = eye
    sig = [mat_from_obj(s) for s in sigmas]
    for (c, d, g) in word:
        m = m * (acb(to_arb(c)) * sig[g] + acb(to_arb(d)) * eye)
    return m


def phi_depth(mu: acb, qi: arb, k: int) -> acb:
    p = acb(1)
    t = acb(qi)
    for _ in range(k):
        p = p / (1 - t * mu)
        t = t * qi
    return p


def main() -> int:
    q, _h = M._q_pair()
    qa = to_arb(q)
    qi = 1 / qa
    out = {"q": qa.str(60), "atoms": {}}
    for name, (Z, N) in ATOMS.items():
        n = 3 * (Z + N)
        word = M.atom_braid_word_3A(Z, N, q=q)
        ys = y_lambda_at(n, q_val=q)
        tow = {"k=1": acb(0), "k=2": acb(0), "R-l rows": acb(0), "R-lambda1": acb(0)}
        blocks = []
        for shape, y in ys.items():
            ya = acb(to_arb(y))
            if ya == 0:
                continue
            sigmas, dim, _ = M._cached_seminormal(tuple(shape), q)
            if dim == 0:
                continue
            kl, k1 = len(shape), int(shape[0])
            blocks.append({"lambda": list(shape), "rows": kl, "lambda1": k1})
            for mu in rho(sigmas, dim, word).eig(multiple=True):
                tow["k=1"] += ya * phi_depth(mu, qi, 1)
                tow["k=2"] += ya * phi_depth(mu, qi, 2)
                tow["R-l rows"] += ya * phi_depth(mu, qi, kl)
                tow["R-lambda1"] += ya * phi_depth(mu, qi, k1)
        out["atoms"][name] = {"n": n, "blocks": blocks, "tower": {
            k: {"re": v.real.str(20), "im": v.imag.str(20), "abs": abs(v).str(12)}
            for k, v in tow.items()}}
        print(f"\n{name} (n={n}) blocks: {[b['lambda'] for b in blocks]}")
        for k, v in tow.items():
            print(f"  {k:>10}: {v.real.str(12):>40}  |.| = {abs(v).str(8)}")
    dst = HERE / "klambda-rowcount.witness.json"
    _awj(dst, _WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="flint", q0_anchor="proton"), indent=1)
    print(f"\nwrote {dst}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
