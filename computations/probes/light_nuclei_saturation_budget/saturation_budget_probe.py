"""Rule S6 (PREREGISTRATION.md): per-nucleon budget 6 (production's bulk load), occupancy chosen by LP.

Replaces production's pair term (1/2) sum w_e by max sum w_e x_e, 0<=x_e<=1, load(v)<=6.
Cells, Coulomb and shell are production's (same assembly as PR 14202 Addendum F).
HiGHS proposes; the primal is snapped to halves and certified exactly in mpmath by a snapped dual.
"""
import json
import sys
from fractions import Fraction
from pathlib import Path

import mpmath as mp
import numpy as np
from scipy.optimize import linprog

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(COMP))
sys.path.insert(0, str(COMP / "substrate"))
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from nuclear_shell_term import ShellTerm  # noqa: E402
from ame_2020_binding_energies import _binding_mev_exact  # noqa: E402
from mass_table_comprehensive import borromean_mass_prediction  # noqa: E402

mp.mp.dps = 50
HALF = mp.mpf(1) / 2
CAP = 6
PRIMARY = [("He4", 2, 2), ("C12", 6, 6), ("O16", 8, 8), ("Ca40", 20, 20), ("Fe56", 26, 30),
           ("Sn120", 50, 70), ("Pb208", 82, 126), ("U238", 92, 146), ("C13", 6, 7), ("N13", 7, 6)]
SHAPE = [("Li6", 3, 3), ("Li7", 3, 4), ("Be9", 4, 5), ("B10", 5, 5), ("B11", 5, 6), ("N14", 7, 7),
         ("Ne20", 10, 10), ("Mg24", 12, 12), ("Si28", 14, 14), ("S32", 16, 16), ("Ar36", 18, 18),
         ("Ca48", 20, 28), ("Ni58", 28, 30), ("Zr90", 40, 50)]


def frac(v):
    return Fraction(round(float(v) * 2), 2)


def certify(edges, kinds, A, a, b, res):
    x = [frac(v) for v in res.x]
    if any(v < 0 or v > 1 for v in x):
        return None
    load = [Fraction(0)] * A
    for (u, v), xe in zip(edges, x):
        load[u] += xe
        load[v] += xe
    if any(l > CAP for l in load):
        return None
    xu = sum((xe for xe, k in zip(x, kinds) if k), Fraction(0))
    xl = sum((xe for xe, k in zip(x, kinds) if not k), Fraction(0))
    primal = a * mp.mpf(xu.numerator) / xu.denominator + b * mp.mpf(xl.numerator) / xl.denominator
    cands = {(m, n): (m * a + n * b) / 2 for m in range(-4, 5) for n in range(-4, 5)}
    def snap(val):
        return min(cands, key=lambda k: abs(cands[k] - mp.mpf(float(val))))
    ys = [snap(v) for v in -res.ineqlin.marginals]
    zs = [snap(v) for v in -res.upper.marginals]
    tol = mp.mpf(10) ** -40
    for i, (u, v) in enumerate(edges):
        w = a if kinds[i] else b
        if cands[ys[u]] + cands[ys[v]] + cands[zs[i]] < w - tol:
            return None
    if any(cands[k] < -tol for k in ys + zs):
        return None
    dual = CAP * mp.fsum(cands[k] for k in ys) + mp.fsum(cands[k] for k in zs)
    if abs(dual - primal) > tol:
        return None
    return primal, x, load


def main():
    q = q_at(60)
    m_p = borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    mp.mp.dps = 50
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), m_p, max_a=430)
    shell = ShellTerm(m_p, q)
    a = ev.b_pair_mev
    b = a * ev.w_like_ratio
    rows = []
    for group, lst in (("primary", PRIMARY), ("shape", SHAPE)):
        for name, Z, N in lst:
            A = Z + N
            comp = ev.complex_for_a(A)
            pp, npf = comp["p_pref"], comp["n_pref"]
            zl = min(Z, N)
            is_p = [False] * A
            for idx in (pp[:zl] if zl <= len(pp) else pp + npf[: zl - len(pp)]):
                is_p[idx] = True
            edges = [(u, v) for u, v, _c in comp["edge_caps"]]
            kinds = [is_p[u] != is_p[v] for u, v in edges]
            wts = [a if k else b for k in kinds]
            deg = [0] * A
            for u, v in edges:
                deg[u] += 1
                deg[v] += 1
            pair_prod = HALF * mp.fsum(wts)
            Amat = np.zeros((A, len(edges)))
            for i, (u, v) in enumerate(edges):
                Amat[u, i] = 1
                Amat[v, i] = 1
            res = linprog(-np.array([float(w) for w in wts]), A_ub=Amat, b_ub=np.full(A, CAP),
                          bounds=[(0, 1)] * len(edges), method="highs")
            cert = certify(edges, kinds, A, a, b, res)
            certified = cert is not None
            pair_s6 = cert[0] if certified else mp.mpf(-res.fun)
            n_full = sum(1 for xe in cert[1] if xe == 1) if certified else None
            budget = ev.strong_contact_budget_mev(Z, N)
            E_C = mp.mpf(coulomb_energy_mev(Z, A))
            ame = mp.mpf(str(_binding_mev_exact(Z, A)))
            row = {"nuclide": name, "group": group, "Z": Z, "N": N, "edges": len(edges),
                   "max_deg": max(deg), "mean_deg": mp.nstr(mp.mpf(2 * len(edges)) / A, 6),
                   "certified": certified, "edges_full": n_full,
                   "pair_gain_MeV": mp.nstr(pair_s6 - pair_prod, 12), "AME_B": mp.nstr(ame, 12)}
            for arm, pair in (("prod", pair_prod), ("S6", pair_s6)):
                pre = budget - pair_prod + pair - E_C
                post = pre + mp.mpf(shell.delta_b(Z, N, pre))
                row[f"B_{arm}"] = mp.nstr(post, 12)
                row[f"err_{arm}_pct"] = mp.nstr(100 * (post / ame - 1), 6)
                row[f"err_{arm}_preshell_pct"] = mp.nstr(100 * (pre / ame - 1), 6)
            rows.append(row)
            print(group, name, "A", A, "deg max/mean", max(deg), row["mean_deg"], "cert", certified,
                  "gain", mp.nstr(pair_s6 - pair_prod, 6), "| prod", row["err_prod_pct"],
                  "S6", row["err_S6_pct"], flush=True)

    def mean_abs(arm, sel):
        vals = [abs(mp.mpf(r[f"err_{arm}_pct"])) for r in rows if sel(r)]
        return mp.nstr(mp.fsum(vals) / len(vals), 6)
    prim = lambda r: r["group"] == "primary"
    summary = {arm: {"light_A_le_16": mean_abs(arm, lambda r: prim(r) and r["Z"] + r["N"] <= 16),
                     "heavy_A_ge_40": mean_abs(arm, lambda r: prim(r) and r["Z"] + r["N"] >= 40)}
               for arm in ("prod", "S6")}
    worse = [r["nuclide"] for r in rows if prim(r)
             and abs(mp.mpf(r["err_S6_pct"])) > abs(mp.mpf(r["err_prod_pct"])) + 2]
    passed = (mp.mpf(summary["S6"]["light_A_le_16"]) < mp.mpf(summary["prod"]["light_A_le_16"])
              and mp.mpf(summary["S6"]["heavy_A_ge_40"]) < mp.mpf(summary["prod"]["heavy_A_ge_40"])
              and not worse)
    print(json.dumps(summary, indent=1), "worse_by_2pts:", worse, "PASS" if passed else "FAIL")
    out = {"prereg": "PREREGISTRATION.md rule S6", "cap": CAP, "b_pair_MeV": mp.nstr(a, 20),
           "w_like_ratio": mp.nstr(ev.w_like_ratio, 20), "m_p_pred_MeV": mp.nstr(m_p, 20),
           "rows": rows, "mean_abs_err_pct_primary_with_shell": summary,
           "worse_by_more_than_2pts": worse, "criterion": "PASS" if passed else "FAIL"}
    (HERE / "saturation-budget.witness.json").write_text(json.dumps(out, indent=1) + "\n")


if __name__ == "__main__":
    main()
