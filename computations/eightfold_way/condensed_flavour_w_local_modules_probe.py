#!/usr/bin/env python3
"""Flavour W as a local module of a Frobenius algebra in SU(2)_k.

Preregistered in PREREGISTRATION_condensed_flavour_w.md (commit fc1eeb8909).

For D-type A = L0 + Lk (4 | k) the local modules are the orbits of the simple
current on even labels; the fixed point L_{k/2} splits into f+ and f-.  The
resolved entries S(f e, f e') = (S_ff + e e' x)/2 are solved from unitarity
and (ST)^3 = S^2.  Duality is read off C = S^2.  For E6 (k=10) and E8 (k=28)
the local modules are taken from Kirillov-Ostrik (2002) and checked by rank
and quantum dimension.  mpmath at 50 dps throughout; no measured input.
"""
import json, os, sys
from mpmath import mp, mpf, mpc, sin, pi, exp, sqrt, matrix, fabs, nstr

mp.dps = 50
TOL = mpf(10) ** -40


def su2_S(k, a, b):
    return sqrt(mpf(2) / (k + 2)) * sin(pi * (a + 1) * (b + 1) / (k + 2))


def h(k, j):
    return mpf(j * (j + 2)) / (4 * (k + 2))


def qdim(k, j):
    return sin(pi * (j + 1) / (k + 2)) / sin(pi / (k + 2))


def d_type(k):
    f = k // 2
    reps = list(range(0, f, 2))          # one label per free orbit {j, k-j}
    n = len(reps) + 2
    c = mpf(3 * k) / (k + 2)

    def build(x):
        S = matrix(n, n)
        for i, a in enumerate(reps):
            for jj, b in enumerate(reps):
                S[i, jj] = 2 * su2_S(k, a, b)
            S[i, n - 2] = S[i, n - 1] = su2_S(k, a, f)
            S[n - 2, i] = S[n - 1, i] = su2_S(k, a, f)
        sff = su2_S(k, f, f)
        for e1, r in ((1, n - 2), (-1, n - 1)):
            for e2, s in ((1, n - 2), (-1, n - 1)):
                S[r, s] = (sff + e1 * e2 * x) / 2
        return S

    labels = reps + [f, f]
    T = matrix(n, n)
    for i, j in enumerate(labels):
        T[i, i] = exp(2j * pi * (h(k, j) - c / 24))

    def resid(x):
        S = build(x)
        U = S * S.H - mp.eye(n)
        M = (S * T) ** 3 - S * S
        return max(max(abs(U[i, j]) for i in range(n) for j in range(n)),
                   max(abs(M[i, j]) for i in range(n) for j in range(n)))

    # |x| from unitarity of the f+ row
    sff = su2_S(k, f, f)
    s2 = sum(su2_S(k, a, f) ** 2 for a in reps)
    rr = 2 * (1 - s2) - sff ** 2  # unitarity of the f+ row
    r = sqrt(rr) if rr > 0 else mpf(0)
    # The resolved phase is a fourth root of unity (fixed-point resolution of a
    # Z/2 simple current); test all four exactly and keep the one that solves
    # unitarity and (ST)^3 = S^2.
    cands = [(resid(r * u), u) for u in (mpc(1, 0), mpc(0, 1), mpc(-1, 0), mpc(0, -1))]
    cands.sort(key=lambda t: t[0])
    x = r * cands[0][1]
    unique = cands[1][0] > mpf(10) ** -10
    S = build(x)
    res = resid(x)
    C = S * S
    swaps = abs(C[n - 2, n - 1] - 1) < mpf(10) ** -30 and abs(C[n - 2, n - 2]) < mpf(10) ** -30
    fixes = abs(C[n - 2, n - 2] - 1) < mpf(10) ** -30
    # Verlinde fusion f+ (x) f+ restricted to the fixed pair and vacuum
    def N_(a, b, cc):
        return sum(S[a, m] * S[b, m] * S[cc, m].conjugate() / S[0, m] for m in range(n))
    ffp = [N_(n - 2, n - 2, cc) for cc in range(n)]
    return {
        "k": k, "n": k // 4, "rank": n,
        "residual": nstr(res, 5),
        "phase_unique": bool(unique), "abs_x": nstr(r, 20),
        "fixed_pair_non_self_dual": bool(swaps),
        "fixed_pair_self_dual": bool(fixes),
        "h_fixed": nstr(h(k, f), 20),
        "dim_fixed_local": nstr(qdim(k, f) / 2, 20),
        "classical_dim_of_restriction": f + 1,
        "fplus_x_fplus": [nstr(v.real, 8) for v in ffp],
        "resolved_x": nstr(x, 20),
    }


def e_type():
    out = {}
    # Kirillov-Ostrik local modules
    e6 = {"k": 10, "modules": [[0, 6], [4, 10], [3, 7]]}
    e8 = {"k": 28, "modules": [[0, 10, 18, 28], [6, 12, 16, 22]]}
    for name, d in (("E6", e6), ("E8", e8)):
        k = d["k"]
        dA = sum(qdim(k, j) for j in d["modules"][0])
        dims = [sum(qdim(k, j) for j in m) / dA for m in d["modules"]]
        hs = [[nstr(h(k, j) % 1, 10) for j in m] for m in d["modules"]]
        rank = len(dims)
        noninvertible = sum(1 for v in dims if fabs(v - 1) > TOL)
        # rank 2: the one non-unit object is its own dual.  rank 3 with a
        # non-self-dual pair is pointed Z/3 (all dims 1): Rowell-Stong-Wang 2009.
        self_dual = rank <= 2 or noninvertible > 0
        out[name] = {"k": k, "rank": rank, "dims": [nstr(v, 15) for v in dims],
                     "twists_mod1": hs, "all_self_dual": bool(self_dual)}
    return out


def main():
    d = [d_type(4 * n) for n in range(1, 7)]
    e = e_type()
    checks = []
    k4 = d[0]
    checks.append(("P1 k=4 resolved data consistent", mp.mpf(k4["residual"]) < TOL))
    checks.append(("P1 k=4 fixed pair non-self-dual", k4["fixed_pair_non_self_dual"]))
    checks.append(("P1 k=4 h = 1/3", fabs(h(4, 2) - mpf(1) / 3) < TOL))
    checks.append(("P1 k=4 local dims 1", fabs(qdim(4, 2) / 2 - 1) < TOL))
    checks.append(("all D levels solved", all(mp.mpf(r["residual"]) < TOL for r in d)))
    parity = [(r["n"], r["fixed_pair_non_self_dual"]) for r in d]
    p2 = all(nsd == (nn % 2 == 1) for nn, nsd in parity)
    checks.append(("P3 E6, E8 all self-dual", e["E6"]["all_self_dual"] and e["E8"]["all_self_dual"]))
    for name, ok in checks:
        print(("PASS " if ok else "FAIL ") + name)
    print("P2 (open) non-self-dual iff n odd:", p2, parity)
    for r in d:
        print(r)
    print(e)
    wit = {
        "schema": "witness/v1",
        "producer": "computations/eightfold_way/condensed_flavour_w_local_modules_probe.py",
        "preregistration": "computations/eightfold_way/PREREGISTRATION_condensed_flavour_w.md",
        "q0Anchor": "independent",
        "mp_dps": mp.dps,
        "fitted_parameters": 0,
        "checks": {n_: bool(ok) for n_, ok in checks},
        "P2_nonselfdual_iff_n_odd": bool(p2),
        "D_type": d, "E_type": e,
        "allPassed": all(ok for _, ok in checks),
    }
    path = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                        "condensed-flavour-w-local-modules.witness.json")
    with open(path, "w") as fh:
        json.dump(wit, fh, indent=2, sort_keys=True)
        fh.write("\n")
    return 0 if wit["allPassed"] else 1


if __name__ == "__main__":
    sys.exit(main())
