"""Part 2 of the twist-exponent ILP probe: the bonded two-particle system (PREREGISTRATION.md).

States (k0, k1; m), k_i in 1..6, m in 1..3, group word in H_6 as in
collision_two_particle_probe.py; reading 3 on the group (H_6) and each particle (H_3).
Cost E1 = sum y chi e / sum y chi on H_6 live blocks, e = 2 * sum of contents.
Exploratory, scope (a); mathematics only; mpmath at 40 digits.
"""
from __future__ import annotations

import sys
from itertools import product
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[3]
for _p in ("tools/pyhecke/python", "tools/qou-substrate/python", "computations/substrate",
           "computations/hecke", "computations", "computations/probes"):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402

import chain_reaction_cascade_probe as P  # noqa: E402
from y_lambda_su_n import y_lambda_su_n  # noqa: E402

with mp.workdps(max(80, mp.mp.dps)):
    TOL = mp.mpf("1e-30")


def contents(lam):
    return sum(j - i for i, row in enumerate(lam) for j in range(row))


def main():
    mp.mp.dps = P.DPS
    q = mp.mpf(P.Q_50_DIGIT_STR)
    h = q - 1 / q
    C6, C3 = P.Chars(6, q), P.Chars(3, q)
    y = {tuple(k): mp.mpf(v) for k, v in y_lambda_su_n(6, q, 2).items()}
    lams = [lam for lam, _, _ in C6.blocks]
    e = {lam: 2 * contents(lam) for lam in lams}
    one, zero = mp.mpf(1), mp.mpf(0)
    ft = C6.chi([(one, zero, g) for g in range(5)] * 6, ("ft",))
    for (lam, _, dim), val in zip(C6.blocks, ft):
        if abs(val - dim * q ** e[lam]) > TOL * max(1, abs(val)):
            raise SystemExit(f"CONTROL FAILED on {lam}")
    print("control passed on", lams)
    states = [(k0, k1, m) for k0, k1 in product(range(1, 7), repeat=2) for m in range(1, 4)]
    E1, conf = {}, {}
    for s in states:
        k0, k1, m = s
        w = P.joint([k0, k1], [], h) + P.bond(0, h) * m
        ch = list(C6.chi(w, s))
        tr = sum(y[lam] * c for lam, c in zip(lams, ch))
        E1[s] = sum(y[lam] * c * e[lam] for lam, c in zip(lams, ch)) / tr
        alone = []
        for ki in (k0, k1):
            alone += list(C3.chi(P.V(0, h) * ki, ("a", ki)))
        conf[s] = all(c >= -TOL for c in ch + alone)

    def nbrs(s):
        out = []
        for i, (lo, hi) in enumerate(((1, 6), (1, 6), (1, 3))):
            for d in (-1, 1):
                t = list(s)
                t[i] += d
                if lo <= t[i] <= hi:
                    out.append(tuple(t))
        return out

    feas = [s for s in states if conf[s]]
    best = min(E1[s] for s in feas)
    argmin = [s for s in feas if abs(E1[s] - best) <= TOL]
    locmin = sorted(s for s in feas if all(E1[s] < E1[t] - TOL for t in nbrs(s)))
    print("confined states:", sorted(feas))
    for s in sorted(feas):
        print(f"  {s}: E1 = {mp.nstr(E1[s], 12)}")
    print("ILP argmin:", argmin)
    print("confined local minima:", locmin)
    p4 = argmin == [(3, 3, 1)]
    p5 = locmin == [(3, 3, 1), (3, 6, 1), (6, 3, 1), (6, 6, 1)]
    print("P4:", "SUPPORTED" if p4 else "REFUTED")
    print("P5:", "SUPPORTED" if p5 else "REFUTED")


if __name__ == "__main__":
    main()
