"""Rule S6 (PREREGISTRATION.md): per-nucleon budget 6 (production's bulk load), occupancy chosen by LP.

Replaces production's pair term (1/2) sum w_e by max sum w_e x_e, 0<=x_e<=1, load(v)<=6.
Cells, Coulomb and shell are production's (same assembly as PR 14202 Addendum F).
HiGHS proposes; the primal is snapped to halves and certified exactly (Fraction) by a snapped dual.
Exact where possible, hold rest: see exact_held.py for what is exact, held and measured.
"""
import json
import sys
from fractions import Fraction
from pathlib import Path

import numpy as np
from scipy.optimize import linprog

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(COMP))
sys.path.insert(0, str(COMP / "substrate"))
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from nuclear_shell_term import ShellTerm  # noqa: E402
from mass_table_comprehensive import borromean_mass_prediction  # noqa: E402
sys.path.insert(0, str(HERE))
from exact_held import HALF, PRIMARY, SHAPE, ame_B, as_float, held, m_e_mpf, show  # noqa: E402,F401
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

CAP = 6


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
    primal = a * xu + b * xl
    cands = {(m, n): (m * a + n * b) / 2 for m in range(-4, 5) for n in range(-4, 5)}
    def snap(val):
        return min(cands, key=lambda k: abs(cands[k] - Fraction(float(val))))
    ys = [snap(v) for v in -res.ineqlin.marginals]
    zs = [snap(v) for v in -res.upper.marginals]
    # Exact certificate: dual feasibility and zero duality gap, with no tolerance.
    for i, (u, v) in enumerate(edges):
        w = a if kinds[i] else b
        if cands[ys[u]] + cands[ys[v]] + cands[zs[i]] < w:
            return None
    if any(cands[k] < 0 for k in ys + zs):
        return None
    dual = CAP * sum((cands[k] for k in ys), Fraction(0)) + sum((cands[k] for k in zs), Fraction(0))
    if dual != primal:
        return None
    return primal, x, load


def main():
    q = q_at(60)
    m_p = borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    ev = TetrahedralSimplicialEvaluator(q, m_e_mpf(), m_p, max_a=430)
    shell = ShellTerm(m_p, q)
    a = held(ev.b_pair_mev)
    b = a * held(ev.w_like_ratio)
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
            pair_prod = HALF * sum(wts, Fraction(0))
            Amat = np.zeros((A, len(edges)))
            for i, (u, v) in enumerate(edges):
                Amat[u, i] = 1
                Amat[v, i] = 1
            res = linprog(-np.array([float(w) for w in wts]), A_ub=Amat, b_ub=np.full(A, CAP),
                          bounds=[(0, 1)] * len(edges), method="highs")
            cert = certify(edges, kinds, A, a, b, res)
            certified = cert is not None
            pair_s6 = cert[0] if certified else held(-res.fun)
            n_full = sum(1 for xe in cert[1] if xe == 1) if certified else None
            budget = held(ev.strong_contact_budget_mev(Z, N))
            E_C = held(coulomb_energy_mev(Z, A))
            ame = ame_B(Z, A)
            row = {"nuclide": name, "group": group, "Z": Z, "N": N, "edges": len(edges),
                   "max_deg": max(deg), "mean_deg": show(Fraction(2 * len(edges), A), 6),
                   "certified": certified, "edges_full": n_full,
                   "pair_gain_MeV": show(pair_s6 - pair_prod, 12), "AME_B": show(ame, 12)}
            for arm, pair in (("prod", pair_prod), ("S6", pair_s6)):
                pre = budget - pair_prod + pair - E_C
                post = pre + held(shell.delta_b(Z, N, as_float(pre)))
                row[f"B_{arm}"] = show(post, 12)
                row[f"err_{arm}_pct"] = show(100 * (post / ame - 1), 6)
                row[f"err_{arm}_preshell_pct"] = show(100 * (pre / ame - 1), 6)
            rows.append(row)
            print(group, name, "A", A, "deg max/mean", max(deg), row["mean_deg"], "cert", certified,
                  "gain", show(pair_s6 - pair_prod, 6), "| prod", row["err_prod_pct"],
                  "S6", row["err_S6_pct"], flush=True)

    def mean_abs(arm, sel):
        vals = [abs(Fraction(r[f"err_{arm}_pct"])) for r in rows if sel(r)]
        return show(sum(vals, Fraction(0)) / len(vals), 6)
    prim = lambda r: r["group"] == "primary"
    summary = {arm: {"light_A_le_16": mean_abs(arm, lambda r: prim(r) and r["Z"] + r["N"] <= 16),
                     "heavy_A_ge_40": mean_abs(arm, lambda r: prim(r) and r["Z"] + r["N"] >= 40)}
               for arm in ("prod", "S6")}
    worse = [r["nuclide"] for r in rows if prim(r)
             and abs(Fraction(r["err_S6_pct"])) > abs(Fraction(r["err_prod_pct"])) + 2]
    passed = (Fraction(summary["S6"]["light_A_le_16"]) < Fraction(summary["prod"]["light_A_le_16"])
              and Fraction(summary["S6"]["heavy_A_ge_40"]) < Fraction(summary["prod"]["heavy_A_ge_40"])
              and not worse)
    print(json.dumps(summary, indent=1, default=_mpf_strict_json_default), "worse_by_2pts:", worse, "PASS" if passed else "FAIL")
    out = {"prereg": "PREREGISTRATION.md rule S6", "cap": CAP, "b_pair_MeV": show(a, 20),
           "w_like_ratio": show(held(ev.w_like_ratio), 20), "m_p_pred_MeV": show(held(m_p), 20),
           "rows": rows, "mean_abs_err_pct_primary_with_shell": summary,
           "worse_by_more_than_2pts": worse, "criterion": "PASS" if passed else "FAIL"}
    (HERE / "saturation-budget.witness.json").write_text(json.dumps(q0_stamped(out, "proton"), indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
