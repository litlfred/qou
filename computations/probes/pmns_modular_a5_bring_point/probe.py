#!/usr/bin/env python3
"""Mixing matrix of the weight-2, level-5 modular neutrino mass matrix at Bring's period point.

See PREREGISTRATION.md. No measured value enters until the last, labelled comparison block.
"""
import json
from pathlib import Path

import mpmath as mp

mp.mp.dps = 60
SHOW = 30


def icosahedral(j):
    """S and T of the binary icosahedral group on (x, y), eps = exp(2 pi i j / 5); y/x has T-charge 1 (j = 1)."""
    e = mp.expjpi(mp.mpf(2 * j) / 5)
    T = mp.matrix([[e**2, 0], [0, e**3]])
    S = mp.matrix([[e - e**4, e**2 - e**3], [e**2 - e**3, -(e - e**4)]]) / mp.sqrt(5)  # r(-1/tau) = (1 - phi r)/(phi + r)
    return S, T


def sym2(g):
    """Sym^2 of a 2x2 matrix in the orthonormal basis (x^2, sqrt2 x y, y^2)."""
    a, b, c, d = g[0, 0], g[0, 1], g[1, 0], g[1, 1]
    r = mp.sqrt(2)
    return mp.matrix([[a * a, r * a * b, b * b], [r * a * c, a * d + b * c, r * b * d], [c * c, r * c * d, d * d]])


def equivariant_matrix(rho_index):
    """Nullspace of M(g v) = rho(g)^(-T) M(v) rho(g)^(-1) over symmetric matrices of degree-10 forms."""
    S2, T2 = icosahedral(1)
    Sj, Tj = icosahedral(rho_index)
    R = {"S": (S2, sym2(Sj)), "T": (T2, sym2(Tj))}
    slots = [(i, k) for i in range(3) for k in range(i, 3)]
    n = 11 * len(slots)
    raw = [(mp.mpc(k + 1, 2 * k - 3) / 7, mp.mpc(3 - k, k * k + 1) / 9) for k in range(13)]
    pts = [(x / mp.sqrt(abs(x) ** 2 + abs(y) ** 2), y / mp.sqrt(abs(x) ** 2 + abs(y) ** 2)) for x, y in raw]
    rows = []
    for g, rho in R.values():
        ri = rho**-1
        for x, y in pts:
            gx, gy = g[0, 0] * x + g[0, 1] * y, g[1, 0] * x + g[1, 1] * y
            before = [x ** (10 - d) * y**d for d in range(11)]
            after = [gx ** (10 - d) * gy**d for d in range(11)]
            for a, b in slots:
                row = []
                for i, k in slots:
                    c = ri[i, a] * ri[k, b] + (ri[k, a] * ri[i, b] if i != k else 0)
                    row += [(after[d] if (i, k) == (a, b) else 0) - c * before[d] for d in range(11)]
                rows.append(row)
    A = mp.matrix(rows)
    G = A.H * A
    w, V = mp.eighe(G)
    dim = sum(1 for v in w if abs(v) < mp.mpf(10) ** -40)
    gap = min(abs(v) for v in w if abs(v) >= mp.mpf(10) ** -40)
    return slots, dim, gap, [V[i, 0] for i in range(n)]


def evaluate(slots, vec, r):
    M = mp.matrix(3, 3)
    for s, (i, k) in enumerate(slots):
        M[i, k] = M[k, i] = sum(vec[11 * s + d] * r**d for d in range(11))
    return M


def rogers_ramanujan(tau):
    q = mp.expjpi(2 * tau)
    p = mp.mpf(1)
    for n in range(1, 400):
        p *= ((1 - q ** (5 * n - 1)) * (1 - q ** (5 * n - 4)) / ((1 - q ** (5 * n - 2)) * (1 - q ** (5 * n - 3))))
    return mp.expjpi(2 * tau / 5) * p


def j_invariant(tau):
    q = mp.expjpi(2 * tau)
    e4 = 1 + 240 * mp.nsum(lambda n: n**3 * q**n / (1 - q**n), [1, 300], method="d")
    d = q
    for n in range(1, 400):
        d *= (1 - q**n) ** 24
    return e4**3 / d


def main():
    out = {"dps": mp.mp.dps, "q_series_checks": {}, "arms": {}}
    S, T = icosahedral(1)
    st3 = (S * T) ** 3
    out["group_checks"] = {
        "S^2 off scalar": mp.nstr(abs((S * S)[0, 1]) + abs((S * S)[0, 0] - (S * S)[1, 1]), 5),
        "(ST)^3 off scalar": mp.nstr(abs(st3[0, 1]) + abs(st3[1, 0]) + abs(st3[0, 0] - st3[1, 1]), 5),
    }
    # tau_0 = -1/2 + i y from j(tau_0) = -5*29^3/2^5 (literature value of y used only as a start)
    y = mp.findroot(lambda y: mp.re(j_invariant(mp.mpc(-0.5, y))) + mp.mpf(5 * 29**3) / 32, mp.mpf("0.186676"))
    tau0 = mp.mpc(-0.5, y)
    r0, rF = rogers_ramanujan(tau0), rogers_ramanujan(-1 / (5 * tau0))
    phi = (1 + mp.sqrt(5)) / 2
    out["q_series_checks"] = {
        "tau0": mp.nstr(tau0, SHOW),
        "j(5 tau0) + 25/2": mp.nstr(j_invariant(5 * tau0) + mp.mpf(25) / 2, 5),
        "r(tau0)^5 + phi": mp.nstr(r0**5 + phi, 5),
        "Fricke r^5": mp.nstr(rF**5, SHOW),
        "S acts as tau -> -1/tau on r": mp.nstr(abs(rogers_ramanujan(-1 / tau0)
            - (S[1, 0] + S[1, 1] * r0) / (S[0, 0] + S[0, 1] * r0)), 5),
        "t5(tau0)": mp.nstr(1 / r0**5 - 11 - r0**5, SHOW),
        "t5(Fricke)": mp.nstr(1 / rF**5 - 11 - rF**5, SHOW),
    }
    for name, idx in (("3", 1), ("3prime", 2)):
        slots, dim, gap, vec = equivariant_matrix(idx)
        for pt, r in (("tau0", r0), ("fricke", rF)):
            M = evaluate(slots, vec, r)
            rho = sym2(icosahedral(idx)[0])
            rS = (S[1, 0] + S[1, 1] * r) / (S[0, 0] + S[0, 1] * r)
            ri = rho**-1
            MS = ri.T * M * ri / (S[0, 0] + S[0, 1] * r) ** 10
            dev = mp.norm(evaluate(slots, vec, rS) - MS) / mp.norm(MS)
            # Takagi: |U| from the eigenvectors of M^dagger M
            w, V = mp.eighe(M.H * M)
            m = [mp.sqrt(abs(v)) for v in w]
            d = [w[1] - w[0], w[2] - w[1]]
            order, cols = ("NO", [0, 1, 2]) if d[0] < d[1] else ("IO", [1, 2, 0])
            ratio = min(d) / (max(d) + min(d))
            P = [[abs(V[i, c]) ** 2 for c in cols] for i in range(3)]
            J = mp.im(V[0, 0] * V[1, 1] * mp.conj(V[0, 1]) * mp.conj(V[1, 0]))
            rows = []
            for row in P:
                rows.append({"sin2_theta13": mp.nstr(row[2], 12), "sin2_theta12": mp.nstr(row[1] / (1 - row[2]), 12)})
            out["arms"][f"{name}@{pt}"] = {
                "equivariance_residual": mp.nstr(dev, 5), "nullspace_dim": dim, "nullspace_gap": mp.nstr(gap, 5),
                "r5": mp.nstr(r**5, 20), "ordering": order,
                "mass_ratios_to_largest": [mp.nstr(x / m[2], SHOW) for x in m],
                "small_over_large_splitting": mp.nstr(ratio, 15),
                "abs_U_sq_rows": [[mp.nstr(x, SHOW) for x in row] for row in P],
                "jarlskog": mp.nstr(J, 5), "row_as_electron": rows,
            }
    # --- comparison only (NuFIT 6.0, 3 sigma, sin^2 theta_13) ---
    lo, hi = mp.mpf("0.0201"), mp.mpf("0.0240")
    out["comparison"] = {"range_3sigma_sin2_theta13_widened": ["0.0201", "0.0240"], "rejected": {
        a: all(not lo <= mp.mpf(x["sin2_theta13"]) <= hi for x in v["row_as_electron"]) for a, v in out["arms"].items()}}
    Path(__file__).with_name("out.json").write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
