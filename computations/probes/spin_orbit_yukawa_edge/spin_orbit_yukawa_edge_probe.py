#!/usr/bin/env python3
"""Yukawa-folded edge well (closed-form shape of computations/nuclear_shell_term.py) plus corpus spin-orbit C,
closure test. Preregistered in PREREGISTRATION.md. mpmath mpf only; radial levels from a second-order
finite-difference matrix with mp.eigsy (eigenvalues only). Units: hbar^2/(m lambda_bar_pi^2) = 1."""
from __future__ import annotations
from qou_substrate.witness import _mpf_strict_json_default
import json, sys
from pathlib import Path
from mpmath import mp
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP, COMP / "substrate", COMP.parent / "tools" / "qou-substrate" / "python"):
    sys.path.insert(0, str(p))
from q_parameter import Q_MP as Q0  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()
MAGIC = [2, 8, 20, 28, 50, 82, 126]
H = Q0 - 1
HALF = mp.mpf(1) / 2
MU = 2  # 1 / range, range = lambda_bar_pi / 2
LMAX = 12


def shape(r, R):
    inside = 1 - (1 + MU * R) * mp.exp(-MU * R) * mp.sinh(MU * r) / (MU * r)
    outside = HALF * ((MU * R - 1) * mp.exp(MU * (R - r)) + (MU * R + 1) * mp.exp(-MU * (R + r))) / (MU * r)
    return inside if r <= R else outside


def radial_levels(A, l, V0, h):
    R = mp.cbrt(mp.mpf(A))
    n = int((R + 6) / h)
    f0 = 1 - (1 + MU * R) * mp.exp(-MU * R)
    M = mp.zeros(n, n)
    for i in range(n):
        r = h * (i + 1)
        M[i, i] = 1 / h ** 2 + (-V0 * shape(r, R) / f0) + mp.mpf(l * (l + 1)) / (2 * r ** 2)
        if i + 1 < n:
            M[i, i + 1] = M[i + 1, i] = -1 / (2 * h ** 2)
    ev = mp.eigsy(M, eigvals_only=True)
    return [e for e in ev if e < 0]


def build(A, C, V0, h):
    hw = mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) / mp.cbrt(mp.mpf(A))
    out = []
    for l in range(LMAX + 1):
        ev = radial_levels(A, l, V0, h)
        if not ev:
            break
        for e in ev:
            for j, d in ([(HALF, 2)] if l == 0 else [(l + HALF, 2 * l + 2), (l - HALF, 2 * l)]):
                ls = (j * (j + 1) - l * (l + 1) - mp.mpf(3) / 4) / 2
                out.append((e / hw + C * ls, d))
    out.sort(key=lambda t: t[0])
    return out


def score(lv, cmax=184):
    tot = sum(d for _, d in lv)
    cum, gaps = 0, []
    for i, (e, d) in enumerate(lv[:-1]):
        cum += d
        if cum > cmax:
            break
        gaps.append((lv[i + 1][0] - e, cum))
    top = sorted(gaps, key=lambda g: -g[0])[:7]
    cl = sorted(c for _, c in top)
    return len(set(cl) & set(MAGIC)), cl, tot


def main():
    EF = HALF * (9 * mp.pi / 8) ** (mp.mpf(2) / 3)
    Cs = (("0", mp.mpf(0)), ("-(q-1)", -H), ("-(q-1)/2", -H / 2))
    res = {}
    for A in (40, 100, 208):
        for hn, h in (("1/10", mp.mpf(1) / 10), ("1/20", mp.mpf(1) / 20)):
            if hn == "1/20" and A == 208:
                continue
            for name, C in Cs:
                hits, cl, tot = score(build(A, C, EF, h))
                res[f"A={A}, h={hn}, C={name}"] = dict(hits=hits, closures=cl, bound_states=tot)
                print(A, hn, name, hits, cl, tot, flush=True)
    sens = {}
    for fac in ("1.0", "1.1", "1.2", "1.3", "1.5", "2.0"):
        hits, cl, tot = score(build(208, -H, EF * mp.mpf(fac), mp.mpf(1) / 10))
        sens[fac] = dict(hits=hits, closures=cl, bound_states=tot)
        print("depth", fac, hits, cl, tot, flush=True)
    out = dict(E_F=mp.nstr(EF, 12), note="finite-difference O(h^2); see robustness h=1/10 vs 1/20", results=res,
               EXPLORATORY_depth_A208_C_full=sens)
    (HERE / "result.json").write_text(json.dumps(out, indent=2, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
