"""Addendum B (PREREGISTRATION.md): Q6s / Q6s+ -- saturated quartets drop their outside bonds (and cells).
Exact where possible, hold rest: see exact_held.py."""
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
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from nuclear_shell_term import ShellTerm  # noqa: E402
from mass_table_comprehensive import borromean_mass_prediction  # noqa: E402
sys.path.insert(0, str(HERE))
from exact_held import HALF, PRIMARY, SHAPE, ame_B, as_float, held, m_e_mpf, num, show  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)
SPIKES = ("He4", "B11", "C12", "N14")
HEAVY = ("Sn120", "Pb208", "U238")


def main():
    q = q_at(60)
    m_p = borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    ev = TetrahedralSimplicialEvaluator(q, m_e_mpf(), m_p, max_a=430)
    shell = ShellTerm(m_p, q)
    a = held(ev.b_pair_mev)
    b = a * held(ev.w_like_ratio)
    w_face = a * held(ev.rho_q1)
    w_tet = a * held(ev.rho_q1) ** 2
    w_hinge = held(ev.w_hinge)
    fsum = lambda xs: sum(xs, Fraction(0))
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
            deg = [0] * A
            for u, v in edges:
                deg[u] += 1
                deg[v] += 1
            tets = [t[:4] for t in comp["tet_caps"]]
            elig = [t for t in tets if sum(is_p[x] for x in t) == 2 and all(deg[x] <= 9 for x in t)]
            owner = [-1] * A
            if elig:
                M = np.zeros((A, len(elig)))
                for k, t in enumerate(elig):
                    for x in t:
                        M[x, k] = 1
                res = milp(-np.ones(len(elig)), constraints=LinearConstraint(M, -np.inf, 1),
                           integrality=np.ones(len(elig)), bounds=Bounds(0, 1))
                for k in range(len(elig)):
                    if res.x[k] > 0.5:
                        for x in elig[k]:
                            assert owner[x] == -1
                            owner[x] = k
            nq = len({o for o in owner if o >= 0})

            def coupled(vs):  # touches a promoted quartet and is not inside that one quartet
                os_ = {owner[x] for x in vs}
                return any(o >= 0 for o in os_) and len(os_) > 1
            wE = lambda u, v: a if is_p[u] != is_p[v] else b
            tri = [(t[:3], held(t[3])) for t in comp["tri_caps"] if (is_p[t[0]] + is_p[t[1]] + is_p[t[2]]) in (1, 2)]
            tet = [(t[:4], held(t[4])) for t in comp["tet_caps"] if sum(is_p[x] for x in t[:4]) == 2]
            hin = [(tuple(set(h[2]) | set(h[3])), held(h[4])) for h in comp["hinge_caps"]
                   if sum(is_p[x] for x in h[2]) == 2 and sum(is_p[x] for x in h[3]) == 2]
            E0 = HALF * fsum(wE(u, v) for u, v in edges)
            cells0 = (w_face * fsum(c for _, c in tri) + w_tet * fsum(c for _, c in tet)
                      + w_hinge * fsum(c for _, c in hin))
            budget = held(ev.strong_contact_budget_mev(Z, N))
            # budget is production's own sum, held at its working precision: agree to 1e-30.
            assert abs(E0 + cells0 - budget) < Fraction(1, 10 ** 30)
            share = lambda u, v: (1 if owner[u] >= 0 and owner[u] == owner[v] else (0 if coupled((u, v)) else HALF))
            Eq = fsum(share(u, v) * wE(u, v) for u, v in edges)
            n_cut = sum(1 for u, v in edges if coupled((u, v)))
            cells_plus = (w_face * fsum(c for vs, c in tri if not coupled(vs))
                          + w_tet * fsum(c for vs, c in tet if not coupled(vs))
                          + w_hinge * fsum(c for vs, c in hin if not coupled(vs)))
            Q6 = budget + fsum(HALF * wE(u, v) for u, v in edges if owner[u] >= 0 and owner[u] == owner[v])
            arms = {"prod": budget, "Q6": Q6, "Q6s": Eq + cells0, "Q6s+": Eq + cells_plus}
            E_C = held(coulomb_energy_mev(Z, A))
            ame = ame_B(Z, A)
            row = {"nuclide": name, "group": group, "Z": Z, "N": N, "quartets": nq, "edges_cut": n_cut,
                   "AME_B": show(ame, 12)}
            for arm, strong in arms.items():
                pre = strong - E_C
                post = pre + held(shell.delta_b(Z, N, as_float(pre)))
                row[f"err_{arm}_pct"] = show(100 * (post / ame - 1), 6)
            rows.append(row)
            print(f"{name:6} A{A:4} q{nq:3} cut{n_cut:4} | prod {row['err_prod_pct']:>9} Q6 {row['err_Q6_pct']:>9}"
                  f" Q6s {row['err_Q6s_pct']:>9} Q6s+ {row['err_Q6s+_pct']:>9}", flush=True)
    by = {r["nuclide"]: r for r in rows}
    def mean_abs(arm, sel):
        v = [abs(num(r[f"err_{arm}_pct"])) for r in rows if sel(r)]
        return sum(v, Fraction(0)) / len(v)
    summ, verdict = {}, {}
    for arm in ("prod", "Q6", "Q6s", "Q6s+"):
        summ[arm] = {k: show(mean_abs(arm, f), 6) for k, f in (
            ("spikes", lambda r: r["nuclide"] in SPIKES), ("flat_17_58", lambda r: 17 <= r["Z"] + r["N"] <= 58),
            ("light_primary_A_le_16", lambda r: r["group"] == "primary" and r["Z"] + r["N"] <= 16),
            ("heavy_primary_A_ge_40", lambda r: r["group"] == "primary" and r["Z"] + r["N"] >= 40))}
        worse = [h for h in HEAVY if abs(num(by[h][f"err_{arm}_pct"])) > abs(num(by[h]["err_prod_pct"])) + 2]
        ok = (mean_abs(arm, lambda r: r["nuclide"] in SPIKES) <= mean_abs("prod", lambda r: r["nuclide"] in SPIKES) - 5
              and abs(num(by["Li6"][f"err_{arm}_pct"])) <= 5 and not worse)
        verdict[arm] = {"heavy_worse": worse, "Li6": by["Li6"][f"err_{arm}_pct"], "Li7": by["Li7"][f"err_{arm}_pct"],
                        "bar": "PASS" if ok else "FAIL"}
    print(json.dumps(summ, indent=1, default=_mpf_strict_json_default)); print(json.dumps(verdict, indent=1, default=_mpf_strict_json_default))
    (HERE / "saturated-quartet.witness.json").write_text(json.dumps(
        q0_stamped({"prereg": "PREREGISTRATION.md Addendum B", "rows": rows, "summary": summ, "verdict": verdict}, "proton"), indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
