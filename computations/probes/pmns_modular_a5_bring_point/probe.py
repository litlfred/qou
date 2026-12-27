#!/usr/bin/env python3
"""Mixing matrix of the weight-2, level-5 modular neutrino mass matrix at Bring's period point.

See PREREGISTRATION.md. Exact finite algebra, evaluated in ball arithmetic (python-flint), so every printed
digit is certified: the matrix is a finite average over the binary icosahedral group, and Bring's point
enters only through the exact values r^5 = -phi and r^5 = 2 (from t_5 = -10 and its Fricke partner -25/2).
No measured value enters until the last, labelled comparison block.
"""
import json
from fractions import Fraction
from pathlib import Path

import flint
from flint import acb, acb_mat, arb

flint.ctx.dps = 80
SHOW = 30
PHI = (1 + arb(5).sqrt()) / 2


def show(x, n=SHOW):
    return x.str(n, radius=False)


def icosahedral(j):
    """S and T of the binary icosahedral group on (x, y), e = exp(2 pi i j / 5); r = y/x."""
    e = acb(arb(2 * j) / 5).exp_pi_i()
    a, b, s = e - e**4, e**2 - e**3, arb(5).sqrt()
    return acb_mat([[a / s, b / s], [b / s, -a / s]]), acb_mat([[e**2, 0], [0, e**3]])


def sym2(g):
    """Sym^2 of a 2x2 matrix in the orthonormal basis (x^2, sqrt2 x y, y^2)."""
    a, b, c, d = g[0, 0], g[0, 1], g[1, 0], g[1, 1]
    r = arb(2).sqrt()
    return acb_mat([[a * a, r * a * b, b * b], [r * a * c, a * d + b * c, r * b * d], [c * c, r * c * d, d * d]])


def group(rho_index):
    """All pairs (g, rho(g)), by closure under S and T."""
    gens = [(g, sym2(h)) for g, h in zip(icosahedral(1), icosahedral(rho_index))]
    one = (acb_mat([[1, 0], [0, 1]]), acb_mat([[1, 0, 0], [0, 1, 0], [0, 0, 1]]))

    def key(g):
        # distinct elements differ by far more than 1e-6 in some entry; the offset avoids ties at 0
        return tuple(round(float(p.mid()) * 10**6 + 0.25) for z in g.entries() for p in (z.real, z.imag))

    seen, todo = {key(one[0]): one}, [one]
    while todo:
        g, h = todo.pop()
        for a, b in gens:
            n = (a * g, b * h)
            if key(n[0]) not in seen:
                seen[key(n[0])] = n
                todo.append(n)
    return list(seen.values())


def multiplicity(elements):
    """Dimension of the space of equivariant symmetric matrices of degree-10 forms (a character average)."""
    total = acb(0)
    for g, h in elements:
        t = g.trace()
        a, b = acb(1), t  # characters of Sym^0, Sym^1; recursion chi_(n+1) = t chi_n - chi_(n-1)
        for _ in range(9):
            a, b = b, t * b - a
        total += b * (h.trace() ** 2 + (h * h).trace()) / 2
    return (total / len(elements)).real.unique_fmpz()


def mass_matrix(elements, v):
    """M(v) = sum_g rho(g)^T M0(g v) rho(g) for the first monomial seed M0 whose average is not zero."""
    for i, k in ((0, 0), (0, 1), (0, 2), (1, 1), (1, 2), (2, 2)):
        for d in range(11):
            M = acb_mat(3, 3)
            for g, h in elements:
                gv = g * v
                f = gv[0, 0] ** (10 - d) * gv[1, 0] ** d
                seed = acb_mat(3, 3)
                seed[i, k] = seed[k, i] = f
                M += h.transpose() * seed * h
            if any(not z.contains(0) for z in M.entries()):
                return M
    raise ValueError("no equivariant matrix")


def spectrum(M):
    """Masses (ascending) and |U|^2 columns, from the certified eigenvectors of M^dagger M."""
    w, V = (M.conjugate().transpose() * M).eig(right=True)
    order = sorted(range(3), key=lambda c: float(w[c].real.mid()))
    U = [[V[i, c] for c in order] for i in range(3)]
    norm = [sum((abs(U[i][c]) ** 2 for i in range(3)), arb(0)) for c in range(3)]
    P = [[abs(U[i][c]) ** 2 / norm[c] for c in range(3)] for i in range(3)]
    J = (U[0][0] * U[1][1] * U[0][1].conjugate() * U[1][0].conjugate()).imag / (norm[0] * norm[1])
    return [abs(w[c].real).sqrt() for c in order], P, J


def r_from_tau(tau):
    """r from the certified eta quotient t5 = (eta(tau)/eta(5 tau))^6 and 1/r^5 - 11 - r^5 = t5.

    The other root is -1/r and the other fifth roots differ by T: both lie in the normaliser of the Z/5,
    so |U|^2 changes only by an order of rows.
    """
    u = (tau.modular_eta() / (5 * tau).modular_eta()) ** 6 + 11
    return ((-u + (u * u + 4).sqrt()) / 2).root(5)


def j_from_t5(t):
    return (t * t + 250 * t + 3125) ** 3 / t**5


def main():
    out = {"arithmetic": "python-flint balls, 80 digits", "exact_checks": {}, "arms": {}}
    out["exact_checks"] = {
        "j at t5 = -10 is -5*29^3/2^5": j_from_t5(Fraction(-10)) == Fraction(-5 * 29**3, 32),
        "j at t5 = -25/2 is -25/2": j_from_t5(Fraction(-25, 2)) == Fraction(-25, 2),
        "Fricke partner 125/t5": Fraction(125) / Fraction(-10) == Fraction(-25, 2),
        "t5 = -10 at r^5 = -phi": (-1 / PHI - 11 + PHI + 10).contains(0),
        "t5 = -25/2 at r^5 = 2": Fraction(1, 2) - 11 - 2 == Fraction(-25, 2),
    }
    points = {"tau0": -PHI.root(5), "fricke": arb(2).root(5)}
    for name, idx in (("3", 1), ("3prime", 2)):
        elements = group(idx)
        dim = int(multiplicity(elements))
        for pt, r in points.items():
            m, P, J = spectrum(mass_matrix(elements, acb_mat([[1], [r]])))
            low, high = m[1] ** 2 - m[0] ** 2, m[2] ** 2 - m[1] ** 2
            order, cols = ("NO", [0, 1, 2]) if low < high else ("IO", [1, 2, 0])
            ratio = (low if low < high else high) / (low + high)
            rows = [[row[c] for c in cols] for row in P]
            out["arms"][f"{name}@{pt}"] = {
                "group_order": len(elements), "equivariant_dimension": dim, "ordering": order,
                "mass_ratios_to_largest": [show(x / m[2]) for x in m],
                "small_over_large_splitting": show(ratio),
                "abs_U_sq_rows": [[show(x) for x in row] for row in rows],
                "jarlskog_contains_zero": J.contains(0),
                "row_as_electron": [{"sin2_theta13": show(x[2], 12), "sin2_theta12": show(x[1] / (1 - x[2]), 12)}
                                    for x in rows],
            }
    # --- implementation check against the published best point tau = 0.48 + 0.873 i, L in 3' (arXiv:1812.02158) ---
    tau = acb(arb(48) / 100, arb(873) / 1000)
    m, P, _ = spectrum(mass_matrix(group(2), acb_mat([[1], [r_from_tau(tau)]])))
    out["published_point_check"] = {"tau": "0.48 + 0.873 i", "triplet": "3prime",
                                    "mass_ratios_to_largest": [show(x / m[2], 8) for x in m],
                                    "third_column": [show(row[2], 8) for row in P],
                                    "published": {"masses_eV": ["0.02036", "0.02211", "0.05368"], "sin2_theta13": "0.1655"}}
    # --- comparison only (NuFIT 6.0, 3 sigma, sin^2 theta_13) ---
    lo, hi = Fraction(201, 10000), Fraction(240, 10000)
    out["comparison"] = {"range_3sigma_sin2_theta13_widened": ["0.0201", "0.0240"], "rejected": {
        a: all(not lo <= Fraction(x["sin2_theta13"]) <= hi for x in v["row_as_electron"]) for a, v in out["arms"].items()}}
    Path(__file__).with_name("out.json").write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
