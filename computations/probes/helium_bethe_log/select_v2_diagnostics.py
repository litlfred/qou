#!/usr/bin/env python3
"""v2 basis selection diagnostics (PREREGISTRATION-v2.md), run before any helium value.

Not certified; no prediction uses these numbers. Two scans, neither of which touches helium:

1. One electron, Z = 2 (bethe.py one-electron path): ln k0 gap to the hydrogenic reference for
   several per-set polynomial schedules I_m (i <= I_m in set m), ladder 4^(m-1) Z, K = 10.
2. Independent electrons, Z = 2, no 1/r12 (exact answer = the one-electron one), with the v1
   ladder alpha = beta = 4^(m-1) Z on BOTH electrons: shows that this ladder cannot carry the
   high-energy tail when a spectator electron is present.

The hydrogenic reference 2.984128556 + ln 4 appears here only to print gaps (as in compare.py).
"""
import json
import os
import sys

import mpmath as mp

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import bethe as b  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

Q = b.Q
def _ref():
    return mp.mpf("2.984128556") + mp.log(4)   # comparison only


def pseudo_sums(S, H, d, E0):
    E, Qm, order, Li, se = b.pseudostates(S, H)
    y = Li * mp.matrix(d)
    amps = [mp.fsum(Qm[r, k] * y[r] for r in range(len(S))) for k in order]
    num = den = trk = mp.mpf(0)
    for En, an in zip(E, amps):
        dE = En - E0
        w = an * an
        num += w * dE * mp.log(2 * dE)
        den += w * dE
        trk += w / dE
    return num / den, 3 * den, 2 * trk


def one_electron(sched):
    polys, c, E0, zeta, _ = b.ground(True)
    B = [b.PFn({1: b.mono(i, 0, 0)}, Q(4) ** (m - 1) * zeta, (m, i, 0, 0), True)
         for m, I in enumerate(sched, 1) for i in range(I + 1)]
    S, H = b.p_matrices(B, True)
    D = b.dipole_vector(B, polys, zeta, True)
    d = [b.to_mp(D[f][0]) * c[0] for f in range(len(B))]
    lnk, den, fs = pseudo_sums(S, H, d, E0)
    return {"I_per_set": sched, "n": len(B), "gap": mp.nstr(lnk - _ref(), 5),
            "denominator_vector": mp.nstr(den, 10), "exact_denominator": 32}


def indep_alpha_equals_beta(sched):
    zeta = Q(2)
    c = [1 / mp.sqrt(b.to_mp(b.integ2(b.mono(0, 0, 0), 2 * zeta)))]
    B = []
    for m, (I, J) in enumerate(sched, 1):
        for i in range(I + 1):
            for j in range(J + 1):
                A = b.mono(i, j, 0)
                B.append(b.PFn({1: A, 2: b.swap(A)}, Q(4) ** (m - 1) * zeta, (m, i, j, 0), False))
    n = len(B)
    S = [[None] * n for _ in range(n)]
    H = [[None] * n for _ in range(n)]
    V = b.padd(b.mono(-1, 0, 0, -2), b.mono(0, -1, 0, -2))
    for i in range(n):
        for j in range(i, n):
            f, g = B[i], B[j]
            ww = b.pscale(b.dot(f.W, g.W), b.THIRD)
            kin = b.padd(b.kin_k(f, g, 1), b.kin_k(f, g, 2))
            h = b.padd(b.pscale(kin, Q(1, 2)), b.pmul(V, ww))
            S[i][j] = S[j][i] = b.integ2(ww, f.alpha + g.alpha)
            H[i][j] = H[j][i] = b.integ2(h, f.alpha + g.alpha)
    D = b.dipole_vector(B, [b.mono(0, 0, 0)], zeta, False)
    d = [b.to_mp(D[f][0]) * c[0] for f in range(n)]
    lnk, den, fs = pseudo_sums(S, H, d, mp.mpf(-4))
    return {"I_J_per_set": sched, "n": n, "gap": mp.nstr(lnk - _ref(), 5),
            "denominator_vector": mp.nstr(den, 10), "exact_denominator": 64}


def main():
    with mp.workdps(60):
        out = {"note": "selection diagnostics, not certified, run before any helium value",
               "one_electron_schedules": [one_electron(s) for s in (
                   [4] * 10, [8] * 10, [6] * 10, [5] * 10, [6, 4] + [4] * 8, [6, 5] + [4] * 8,
                   [6, 5, 4] + [3] * 7, [5, 4] + [3] * 8, [5, 4] + [3] * 7)],
               "independent_electrons_alpha_equals_beta": [indep_alpha_equals_beta(s) for s in (
                   [(4, 2)] * 3, [(4, 2)] * 5)]}
        print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
        json.dump(out, open(os.path.join(HERE, "select-v2-diagnostics.json"), "w"), indent=1, default=_mpf_strict_json_default)

if __name__ == "__main__":
    main()
