"""Light-band (A <= 16) overbinding decomposition (bean qou-h1e0, light band).

Diagnostic only; tests C1-C5 of PREREGISTRATION.md. Production evaluator (P = 3) and the corpus
Coulomb; AME2020 is the comparison target only. mpmath throughout.
"""
from __future__ import annotations

import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
for p in (COMP, os.path.join(COMP, "substrate"), os.path.join(COMP, "..", "tools", "qou-substrate", "python")):
    sys.path.insert(0, p)
import mpmath as mp  # noqa: E402

import tetrahedral_3d_simplicial_binding as TB  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

N = lambda x, k=5: mp.nstr(x, k)  # noqa: E731


def comps(ev, Z, Nn):
    """Split b_strong into E, F, T, H exactly as TetrahedralSimplicialEvaluator.evaluate does."""
    A = Z + Nn
    c = ev.complex_for_a(A)
    p_pref, n_pref = c["p_pref"], c["n_pref"]
    is_p = [False] * A
    sel = p_pref[:Z] if Z <= len(p_pref) else p_pref + n_pref[: Z - len(p_pref)]
    for i in sel:
        is_p[i] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    pn = mp.fsum(ce for u, v, ce in c["edge_caps"] if is_p[u] != is_p[v])
    e_like = b_like * c["sum_all_ce"]
    e_pn = (ev.b_pair_mev - b_like) * pn
    f = ev.b_pair_mev * ev.rho_q1 * mp.fsum(cf for i, j, k, cf in c["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    t = ev.b_pair_mev * ev.rho_q1 ** 2 * mp.fsum(ct for i, j, k, m, ct in c["tet_caps"] if (is_p[i] + is_p[j] + is_p[k] + is_p[m]) == 2)
    h = ev.w_hinge * mp.fsum(ch for _u, _v, t1, t2, ch in c["hinge_caps"]
                            if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    # degree data for C3
    deg = [0] * A
    for u, v, _ in c["edge_caps"]:
        deg[u] += 1
        deg[v] += 1
    return {"E": e_like + e_pn, "E_like_part": e_like, "E_pn_part": e_pn, "F": f, "T": t, "H": h,
            "n_edges": c["E"], "frac_uncapped": mp.mpf(sum(1 for d in deg if d <= 3)) / A,
            "edge_weight": c["sum_all_ce"]}


def mean(xs):
    xs = list(xs)
    return mp.fsum(xs) / len(xs) if xs else mp.nan


if __name__ == "__main__":
    with mp.workdps(max(85, mp.mp.dps)):
        s = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summary"]
        ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
        ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(s["m_p_pred_MeV"]), max_a=60)
        rows = []
        for e in ame:
            A = int(e["A"])
            if A < 2 or A > 16 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
                continue
            Z, Nn = int(e["Z"]), int(e["N"])
            Bame = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
            k = comps(ev, Z, Nn)
            S = k["E"] + k["F"] + k["T"] + k["H"]
            assert abs(S - ev.evaluate(Z, Nn)["b_strong_MeV"]) < mp.mpf(10) ** -40
            C = {sh: mp.mpf(coulomb_energy_mev(Z, A, sh, cell="one")) for sh in ("derived", "uniform_ball")}
            rows.append(dict(Z=Z, N=Nn, A=A, Bame=Bame, S=S, C=C["derived"], Cball=C["uniform_ball"], **k))

        def err(r, C=None, S=None):
            return ((r["S"] if S is None else S) - (r["C"] if C is None else C) - r["Bame"]) / r["Bame"]

        out = {"n_rows": len(rows), "band_mean_signed": N(mean(err(r) for r in rows))}
        # C1 asymmetry
        c1 = {}
        for lab, f in [("|N-Z|=0", lambda r: r["N"] == r["Z"]), ("|N-Z|=1", lambda r: abs(r["N"] - r["Z"]) == 1),
                       ("|N-Z|=2", lambda r: abs(r["N"] - r["Z"]) == 2), ("|N-Z|=3,4", lambda r: abs(r["N"] - r["Z"]) in (3, 4)),
                       ("|N-Z|>=5", lambda r: abs(r["N"] - r["Z"]) >= 5)]:
            sel = [r for r in rows if f(r)]
            c1[lab] = {"n": len(sel), "mean_signed": N(mean(err(r) for r in sel))}
        near = [r for r in rows if abs(r["N"] - r["Z"]) <= 1]
        c1["|N-Z|<=1"] = {"n": len(near), "mean_signed": N(mean(err(r) for r in near))}
        # linear fit err ~ a + b*(N-Z)^2/A^2
        xs = [mp.mpf((r["N"] - r["Z"]) ** 2) / r["A"] ** 2 for r in rows]
        ys = [err(r) for r in rows]
        xb, yb = mean(xs), mean(ys)
        b = mp.fsum((x - xb) * (y - yb) for x, y in zip(xs, ys)) / mp.fsum((x - xb) ** 2 for x in xs)
        c1["fit_err_vs_I2"] = {"intercept": N(yb - b * xb), "slope": N(b)}
        out["C1_asymmetry"] = c1
        # C2 cell-term shares, N=Z and |N-Z|<=1 rows, and per-row table
        tab = []
        for r in sorted(near, key=lambda r: (r["A"], r["Z"])):
            tab.append({"nuclide": f"Z{r['Z']}N{r['N']}", "A": r["A"], "B_ame": N(r["Bame"], 6), "E": N(r["E"], 6),
                        "F": N(r["F"], 5), "T": N(r["T"], 5), "H": N(r["H"], 5), "C": N(r["C"], 5),
                        "B_pred": N(r["S"] - r["C"], 6), "err": N(err(r), 4),
                        "edge_only_err": N(err(r, S=r["E"]), 4), "cells_share_of_S": N((r["F"] + r["T"] + r["H"]) / r["S"], 4),
                        "frac_uncapped": N(r["frac_uncapped"], 3), "edges": r["n_edges"], "edge_weight": N(r["edge_weight"], 5)})
        out["C2_near_symmetric_table"] = tab
        out["C2_summary"] = {
            "near_sym_mean_err_full": N(mean(err(r) for r in near)),
            "near_sym_mean_err_edges_only": N(mean(err(r, S=r["E"]) for r in near)),
            "near_sym_mean_err_edges_plus_faces": N(mean(err(r, S=r["E"] + r["F"]) for r in near)),
            "all_mean_err_edges_only": N(mean(err(r, S=r["E"]) for r in rows)),
        }
        # C3 uncapped fraction by A
        out["C3_frac_uncapped_by_A"] = {A: N(mean(r["frac_uncapped"] for r in rows if r["A"] == A), 3) for A in range(2, 17)}
        out["C3_edge_weight_per_nucleon_by_A"] = {A: N(mean(r["edge_weight"] / A for r in rows if r["A"] == A), 4) for A in range(2, 17)}
        # C4 coulomb
        out["C4_coulomb"] = {"derived": out["band_mean_signed"], "uniform_ball": N(mean(err(r, C=r["Cball"]) for r in rows)),
                             "zero": N(mean(err(r, C=mp.mpf(0)) for r in rows))}
        # C5 parity
        c5 = {}
        for lab, pz, pn in [("even-even", 0, 0), ("odd-odd", 1, 1)]:
            sel = [r for r in rows if r["Z"] % 2 == pz and r["N"] % 2 == pn]
            c5[lab] = {"n": len(sel), "mean_signed": N(mean(err(r) for r in sel))}
        sel = [r for r in rows if r["A"] % 2 == 1]
        c5["odd-A"] = {"n": len(sel), "mean_signed": N(mean(err(r) for r in sel))}
        for lab, pz, pn in [("even-even", 0, 0), ("odd-odd", 1, 1)]:
            sel = [r for r in near if r["Z"] % 2 == pz and r["N"] % 2 == pn]
            c5[lab + " |N-Z|<=1"] = {"n": len(sel), "mean_signed": N(mean(err(r) for r in sel))}
        sel = [r for r in near if r["A"] % 2 == 1]
        c5["odd-A |N-Z|<=1"] = {"n": len(sel), "mean_signed": N(mean(err(r) for r in sel))}
        out["C5_parity"] = c5
        # per-A residual in MeV for |N-Z|<=1 (absolute surplus)
        out["surplus_MeV_by_A_near_sym"] = {A: N(mean(r["S"] - r["C"] - r["Bame"] for r in near if r["A"] == A), 5)
                                            for A in range(2, 17) if any(r["A"] == A for r in near)}
        print(json.dumps(out, indent=1, default=str))
        from qou_substrate.witness import WitnessBuilder as _WB
        _payload = {
            "description": "Light-band (A<=16) overbinding decomposition, tests C1-C5 of PREREGISTRATION.md. Production P=3 evaluator, corpus Coulomb; AME2020 comparison only.",
            "exploratory": True, "q0Anchor": "proton", "bean": "qou-h1e0", "results": out}
        _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
        atomic_write_json(os.path.join(HERE, "light-band-overbinding.witness.json"), _payload)
