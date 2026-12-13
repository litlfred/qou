"""Addendum C (PREREGISTRATION.md): C2o, C2+Q6, C2o+Q6, D (load-conserving quartets)."""
import json
import sys
from pathlib import Path

import mpmath as mp
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(COMP))
sys.path.insert(0, str(COMP / "substrate"))
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator, build_fcc_shell_ordering  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from nuclear_shell_term import ShellTerm  # noqa: E402
from ame_2020_binding_energies import _binding_mev_exact  # noqa: E402
from mass_table_comprehensive import borromean_mass_prediction  # noqa: E402
from saturation_budget_probe import PRIMARY, SHAPE  # noqa: E402

mp.mp.dps = 50
HALF = mp.mpf(1) / 2
SPIKES = ("He4", "B11", "C12", "N14")
HEAVY = ("Sn120", "Pb208", "U238")
ARMS = ("prod", "C2", "C2o", "Q6", "C2+Q6", "C2o+Q6", "D")


def main():
    q = q_at(60)
    m_p = borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    mp.mp.dps = 50
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), m_p, max_a=430)
    shell = ShellTerm(m_p, q)
    a = ev.b_pair_mev
    b = a * ev.w_like_ratio
    y2 = mp.e ** (-3 * (mp.sqrt(2) - 1)) / mp.sqrt(2)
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
            wE = lambda u, v: a if is_p[u] != is_p[v] else b
            edges = [(u, v) for u, v, _c in comp["edge_caps"]]
            deg = [0] * A
            for u, v in edges:
                deg[u] += 1
                deg[v] += 1
            P = pts[:A]
            occ = set(P)
            g2 = g2o = mp.mpf(0)
            n2 = n2o = 0
            for i in range(A):
                for j in range(i + 1, A):
                    d = [P[i][k] - P[j][k] for k in range(3)]
                    if sum(x * x for x in d) != 4:
                        continue
                    n2 += 1
                    g = y2 * HALF * wE(i, j)
                    g2 += g
                    m = tuple((P[i][k] + P[j][k]) // 2 for k in range(3))
                    verts = [tuple(m[k] + (s if k == ax else 0) for k in range(3)) for ax in range(3) for s in (1, -1)]
                    if all(v in occ for v in verts):
                        n2o += 1
                        g2o += g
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
            inside = lambda u, v: owner[u] >= 0 and owner[u] == owner[v]
            gQ6 = mp.fsum(HALF * wE(u, v) for u, v in edges if inside(u, v))

            def offer(x):
                if owner[x] < 0:
                    return HALF
                ell = max(mp.mpf(deg[x]) / 2, mp.mpf(3))
                return (ell - 3) / (deg[x] - 3) if deg[x] > 3 else mp.mpf(0)
            gD = mp.fsum((1 if inside(u, v) else min(offer(u), offer(v))) * wE(u, v) - HALF * wE(u, v)
                         for u, v in edges)
            budget = ev.strong_contact_budget_mev(Z, N)
            gains = {"prod": 0, "C2": g2, "C2o": g2o, "Q6": gQ6, "C2+Q6": g2 + gQ6, "C2o+Q6": g2o + gQ6, "D": gD}
            E_C = mp.mpf(coulomb_energy_mev(Z, A))
            ame = mp.mpf(str(_binding_mev_exact(Z, A)))
            row = {"nuclide": name, "group": group, "Z": Z, "N": N, "n2": n2, "n2_complete_oct": n2o,
                   "quartets": len({o for o in owner if o >= 0}), "AME_B": mp.nstr(ame, 12)}
            for arm in ARMS:
                pre = budget + gains[arm] - E_C
                post = pre + mp.mpf(shell.delta_b(Z, N, pre))
                row[f"err_{arm}_pct"] = mp.nstr(100 * (post / ame - 1), 6)
                row[f"gain_{arm}_MeV"] = mp.nstr(mp.mpf(gains[arm]), 10)
            rows.append(row)
            print(f"{name:6} A{A:4} n2 {n2:4}/{n2o:4} " + " ".join(f"{arm} {mp.nstr(mp.mpf(row[f'err_{arm}_pct']), 4):>7}" for arm in ARMS), flush=True)
    by = {r["nuclide"]: r for r in rows}

    def mean_abs(arm, sel):
        v = [abs(mp.mpf(r[f"err_{arm}_pct"])) for r in rows if sel(r)]
        return mp.fsum(v) / len(v)
    sel = {"spikes": lambda r: r["nuclide"] in SPIKES, "flat_17_58": lambda r: 17 <= r["Z"] + r["N"] <= 58,
           "light_primary_A_le_16": lambda r: r["group"] == "primary" and r["Z"] + r["N"] <= 16,
           "heavy_primary_A_ge_40": lambda r: r["group"] == "primary" and r["Z"] + r["N"] >= 40}
    summ, verdict = {}, {}
    for arm in ARMS:
        summ[arm] = {k: mp.nstr(mean_abs(arm, f), 6) for k, f in sel.items()}
        worse = [h for h in HEAVY if abs(mp.mpf(by[h][f"err_{arm}_pct"])) > abs(mp.mpf(by[h]["err_prod_pct"])) + 2]
        c2bar = mean_abs(arm, sel["flat_17_58"]) <= mean_abs("prod", sel["flat_17_58"]) - 3 and not worse
        q6bar = (mean_abs(arm, sel["spikes"]) <= mean_abs("prod", sel["spikes"]) - 5
                 and abs(mp.mpf(by["Li6"][f"err_{arm}_pct"])) <= 5 and not worse)
        bar = {"C2": c2bar, "C2o": c2bar, "Q6": q6bar, "D": q6bar, "C2+Q6": c2bar and q6bar, "C2o+Q6": c2bar and q6bar}.get(arm)
        verdict[arm] = {"heavy_worse": worse, "Li6": by["Li6"][f"err_{arm}_pct"], "U238": by["U238"][f"err_{arm}_pct"],
                        "bar": None if bar is None else ("PASS" if bar else "FAIL")}
    print(json.dumps(summ, indent=1)); print(json.dumps(verdict, indent=1))
    (HERE / "addendum-c.witness.json").write_text(json.dumps(
        {"prereg": "PREREGISTRATION.md Addendum C", "y2": mp.nstr(y2, 20), "rows": rows, "summary": summ, "verdict": verdict}, indent=1) + "\n")


if __name__ == "__main__":
    main()
