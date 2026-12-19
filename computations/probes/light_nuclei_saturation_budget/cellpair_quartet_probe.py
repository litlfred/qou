"""Addendum A (PREREGISTRATION.md): rule C2 (octahedron-diagonal pairs at the Yukawa ratio y2)
and rule Q6 (vertex-disjoint pnpn quartets, members deg <= 9, edges promoted 1/2 -> 1).
Production assembly as saturation_budget_probe.py; HiGHS MILP only selects quartets
(the objective is a count, checked exactly). Exact where possible, hold rest: exact_held.py."""
import json
import sys
from fractions import Fraction
from pathlib import Path

import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(COMP))
sys.path.insert(0, str(COMP / "substrate"))
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator, build_fcc_shell_ordering  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from nuclear_shell_term import ShellTerm  # noqa: E402
from mass_table_comprehensive import borromean_mass_prediction  # noqa: E402
sys.path.insert(0, str(HERE))
from exact_held import HALF, PRIMARY, SHAPE, Y2, ame_B, as_float, held, m_e_mpf, num, show  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)
FLAT = lambda A: 17 <= A <= 58
SPIKES = ("He4", "B11", "C12", "N14")
HEAVY = ("Sn120", "Pb208", "U238")


def main():
    q = q_at(60)
    m_p = borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    ev = TetrahedralSimplicialEvaluator(q, m_e_mpf(), m_p, max_a=430)
    shell = ShellTerm(m_p, q)
    a = held(ev.b_pair_mev)
    b = a * held(ev.w_like_ratio)
    y2 = Y2
    pts = build_fcc_shell_ordering(430)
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
            w = lambda u, v: a if is_p[u] != is_p[v] else b
            edges = [(u, v) for u, v, _c in comp["edge_caps"]]
            eset = set(edges)
            deg = [0] * A
            for u, v in edges:
                deg[u] += 1
                deg[v] += 1
            # C2: squared distance 4 pairs
            P = pts[:A]
            n2u = n2l = 0
            for i in range(A):
                for j in range(i + 1, A):
                    if sum((P[i][k] - P[j][k]) ** 2 for k in range(3)) == 4:
                        if is_p[i] != is_p[j]:
                            n2u += 1
                        else:
                            n2l += 1
            gain_c2 = y2 * (HALF * (a * n2u + b * n2l))
            # Q6: eligible quartets
            tets = [t[:4] for t in comp["tet_caps"]]
            elig = [t for t in tets if sum(is_p[x] for x in t) == 2 and all(deg[x] <= 9 for x in t)]
            nq = 0
            gain_q6 = Fraction(0)
            if elig:
                M = np.zeros((A, len(elig)))
                for k, t in enumerate(elig):
                    for x in t:
                        M[x, k] = 1
                res = milp(-np.ones(len(elig)), constraints=LinearConstraint(M, -np.inf, 1),
                           integrality=np.ones(len(elig)), bounds=Bounds(0, 1))
                chosen = [elig[k] for k in range(len(elig)) if res.x[k] > 0.5]
                used = [x for t in chosen for x in t]
                assert len(used) == len(set(used))
                nq = len(chosen)
                for t in chosen:
                    for i in range(4):
                        for j in range(i + 1, 4):
                            u, v = sorted((t[i], t[j]))
                            assert (u, v) in eset
                            gain_q6 += HALF * w(u, v)
            budget = held(ev.strong_contact_budget_mev(Z, N))
            E_C = held(coulomb_energy_mev(Z, A))
            ame = ame_B(Z, A)
            row = {"nuclide": name, "group": group, "Z": Z, "N": N, "n2_unlike": n2u, "n2_like": n2l,
                   "eligible_quartets": len(elig), "quartets": nq, "max_deg": max(deg),
                   "gain_C2_MeV": show(gain_c2, 10), "gain_Q6_MeV": show(gain_q6, 10),
                   "AME_B": show(ame, 12)}
            for arm, g in (("prod", 0), ("C2", gain_c2), ("Q6", gain_q6)):
                pre = budget + g - E_C
                post = pre + held(shell.delta_b(Z, N, as_float(pre)))
                row[f"err_{arm}_pct"] = show(100 * (post / ame - 1), 6)
            rows.append(row)
            print(f"{name:6} A{A:4} q{nq:3}/{len(elig):3} C2 +{show(gain_c2, 5):>8} Q6 +{show(gain_q6, 5):>8}"
                  f" | prod {row['err_prod_pct']:>9} C2 {row['err_C2_pct']:>9} Q6 {row['err_Q6_pct']:>9}", flush=True)

    def mean_abs(arm, sel):
        v = [abs(num(r[f"err_{arm}_pct"])) for r in rows if sel(r)]
        return sum(v, Fraction(0)) / len(v)
    flat = lambda r: FLAT(r["Z"] + r["N"])
    spk = lambda r: r["nuclide"] in SPIKES
    byname = {r["nuclide"]: r for r in rows}
    heavy_worse = lambda arm: [h for h in HEAVY if abs(num(byname[h][f"err_{arm}_pct"]))
                               > abs(num(byname[h]["err_prod_pct"])) + 2]
    s = {arm: {"flat_17_58": show(mean_abs(arm, flat), 6), "spikes": show(mean_abs(arm, spk), 6),
               "light_primary_A_le_16": show(mean_abs(arm, lambda r: r["group"] == "primary" and r["Z"] + r["N"] <= 16), 6),
               "heavy_primary_A_ge_40": show(mean_abs(arm, lambda r: r["group"] == "primary" and r["Z"] + r["N"] >= 40), 6)}
         for arm in ("prod", "C2", "Q6")}
    c2_pass = mean_abs("C2", flat) <= mean_abs("prod", flat) - 3 and not heavy_worse("C2")
    q6_pass = (mean_abs("Q6", spk) <= mean_abs("prod", spk) - 5 and abs(num(byname["Li6"]["err_Q6_pct"])) <= 5
               and not heavy_worse("Q6"))
    print(json.dumps(s, indent=1, default=_mpf_strict_json_default))
    print("C2 heavy worse:", heavy_worse("C2"), "C2", "PASS" if c2_pass else "FAIL")
    print("Q6 heavy worse:", heavy_worse("Q6"), "Li6 Q6", byname["Li6"]["err_Q6_pct"], "Q6", "PASS" if q6_pass else "FAIL")
    out = {"prereg": "PREREGISTRATION.md Addendum A", "y2": show(y2, 20), "rows": rows, "summary": s,
           "C2": "PASS" if c2_pass else "FAIL", "Q6": "PASS" if q6_pass else "FAIL",
           "C2_heavy_worse": heavy_worse("C2"), "Q6_heavy_worse": heavy_worse("Q6")}
    (HERE / "cellpair-quartet.witness.json").write_text(json.dumps(q0_stamped(out, "proton"), indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
