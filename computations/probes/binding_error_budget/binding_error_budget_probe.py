"""Term-by-term binding error budget of the production contact-budget model vs AME2020 (diagnostic).
See PREREGISTRATION.md. mpmath only; re-implements strong_contact_budget_mev split into edge and cells and
checks the sum against the committed mass-table witness. Regression shapes are comparison-side diagnostics."""
from qou_substrate.witness import _mpf_strict_json_default
import os, sys, json, time
from qou_substrate.precision import set_compute_dps  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__)); R = os.path.join(HERE, "..", "..", "..")
COMP = os.path.join(R, "computations")
sys.path[:0] = [COMP, os.path.join(COMP, "substrate"), os.path.join(R, "tools", "qou-substrate", "python"), os.path.join(R, "tools", "pyhecke", "python")]
import mpmath as mp
set_compute_dps(30)
from qou_substrate.constants import q_at, M_E_MEV
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator
from coulomb_energy import coulomb_energy_mev
import mass_table_comprehensive as M
F = lambda x: mp.mpf(str(x)); T0 = time.time()
CACHE = os.path.join(HERE, "rows_cache.json")
if not os.path.exists(CACHE):
    mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))
    wit = {(r["Z"], r["N"]): r for r in mt["data"]["rows"] if r.get("B_pred_MeV")}
    ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
    q = q_at(30); mpp = M.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    ev = TetrahedralSimplicialEvaluator(q, F(M_E_MEV), mpp, max_a=430)
    zD = q ** 3 / (q ** 2 + 1)
    out = []; worst = mp.mpf(0)
    for e in ame:
        Z, N = int(e["Z"]), int(e["N"]); A = Z + N
        if A < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None or (Z, N) not in wit: continue
        comp = ev.complex_for_a(A); pp, npf = comp["p_pref"], comp["n_pref"]
        is_p = [False] * A
        for i in (pp[:Z] if Z <= len(pp) else pp + npf[: Z - len(pp)]): is_p[i] = True
        b_like = ev.b_pair_mev * ev.w_like_ratio
        eu = mp.fsum(ev.b_pair_mev if is_p[u] != is_p[v] else b_like for u, v, _c in comp["edge_caps"])
        wf, wt = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1 ** 2
        face = wf * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
        tet = wt * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
        hin = ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
        Cc = F(coulomb_energy_mev(Z, A))
        bw = F(wit[(Z, N)]["B_pred_MeV"]); shell = bw - (eu / 2 + face + tet + hin - Cc)
        worst = max(worst, abs(shell) if A < 16 else 0)
        out.append({"Z": Z, "N": N, "edge_unc": str(eu), "face": str(face), "tet": str(tet), "hinge": str(hin), "Cc": str(Cc),
                    "shell": str(shell), "n_t": len(comp["tri_caps"]), "n_e": len(comp["edge_caps"]), "Bwit": str(bw), "Bame": str(F(e["binding_energy_total_keV"]) / 1000)})
        if len(out) % 300 == 0: print(f"[{time.time()-T0:6.0f}s] {len(out)} A={A}", flush=True)
    json.dump({"zD": str(zD), "rows": out, "max_abs_shell_below_A16": str(worst)}, open(CACHE, "w"), default=_mpf_strict_json_default)
print("rows cached", flush=True)
