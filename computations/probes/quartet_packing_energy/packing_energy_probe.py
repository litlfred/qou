"""PREREGISTRATION.md (commit 22a22acd4a5): strong part + cells on placements P0 and G2, N = Z, A = 4..40."""
import json, os, sys
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate"), os.path.join(COMP, "..", "tools", "qou-substrate", "python"),
                os.path.join(H, "..", "alpha_placement_disjoint_tets"), os.path.join(H, "..", "quartet_count_shape")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(50)
from qou_substrate.constants import M_E_MEV, q_at
import mass_table_comprehensive as M
import tetrahedral_3d_simplicial_binding as T
import placement_rules as PR

def _exact_max_pack(good):
    """Exact maximum number of vertex-disjoint 4-sets (plain branch and bound).

    Replaces closable_cells._exact_max_pack, which the preregistration named: that routine never
    returns when two candidate cells share a site (its clique bound keeps a vertex in `cand`)."""
    sets = [frozenset(t) for t in good]
    best = 0
    def rec(i, used, k):
        nonlocal best
        if k + (len(sets) - i) <= best: return
        if i == len(sets):
            best = max(best, k); return
        if not (sets[i] & used): rec(i + 1, used | sets[i], k + 1)
        rec(i + 1, used, k)
    rec(0, frozenset(), 0)
    return best

def labels(P, z, n):
    a = z + n
    pp = [i for i, p in enumerate(P) if (p[0] % 2, p[1] % 2, p[2] % 2) in ((0, 0, 0), (1, 1, 0))]
    sp = set(pp); npf = [i for i in range(a) if i not in sp]
    zl = min(z, n); is_p = [False] * a
    for i in (pp[:zl] if zl <= len(pp) else pp + npf[: zl - len(pp)]): is_p[i] = True
    return [(is_p[i], P[i][0] % 2) for i in range(a)]

def n_cl(P, z, n):
    idx = {p: i for i, p in enumerate(P)}; lab = labels(P, z, n)
    good = [tuple(idx[s] for s in t) for t in PR.tets_in(P)]
    good = [t for t in good if len({lab[x] for x in t}) == 4]
    return _exact_max_pack(good)

def main():
    q0 = q_at(50); two = (q0 ** 2 + 1) / q0; ub = 2 / two ** 2
    b = mp.mpf("2.278280186514665636950444346915904955056346196806966917169850786521025")
    wl = mp.mpf("0.7880974388970851141435566642891033409380116101672681809783713303708207")
    w4 = (4 + 2 * wl) * b / 2
    EV = T.TetrahedralSimplicialEvaluator(q0, mp.mpf(str(M_E_MEV)), M.borromean_mass_prediction(q0, 1, 0)["m_p_pred_MeV"], max_a=60)
    out = {"prereg": "22a22acd4a5", "b_check": mp.nstr(EV.b_pair_mev, 20), "w_check": mp.nstr(EV.w_like_ratio, 20),
           "w4_MeV": mp.nstr(w4, 20), "u_b": mp.nstr(ub, 20), "rows": {}}
    for k in range(1, 11):
        A = 4 * k; z = n = A // 2; row = {"n_q": k}
        for name, order in (("P0", PR.order_P0), ("G2", PR.order_G2)):
            P = [tuple(p) for p in order(A)]
            EV._comp_cache[A] = T.precompute_complex_for_a(A, P, EV._inv_d_cache)
            pc = EV.strong_contact_budget_pieces(z, n, bond_share=ub)
            c = n_cl(P, z, n)
            Mv = pc["S"] + c * w4
            row[name] = {"contacts": len(EV._comp_cache[A]["edge_caps"]), "n_cl": c, "S": mp.nstr(pc["S"], 15), "M": mp.nstr(Mv, 15), "_M": Mv}
            EV._comp_cache.pop(A, None)
        row["preferred"] = "G2" if row["G2"]["_M"] > row["P0"]["_M"] else ("P0" if row["P0"]["_M"] > row["G2"]["_M"] else "tie")
        row["M_G2_minus_P0"] = mp.nstr(row["G2"]["_M"] - row["P0"]["_M"], 12)
        for nm in ("P0", "G2"): row[nm].pop("_M")
        out["rows"][A] = row
        print(A, row["P0"]["contacts"], row["P0"]["n_cl"], row["P0"]["M"], "|", row["G2"]["contacts"], row["G2"]["n_cl"], row["G2"]["M"], "| pref", row["preferred"], row["M_G2_minus_P0"], flush=True)
    R = out["rows"]
    out["P1"] = all(R[A]["G2"]["n_cl"] == R[A]["n_q"] for A in R) and all((R[A]["P0"]["n_cl"] == R[A]["n_q"]) == (A in (4, 40)) for A in R)
    out["P2"] = all(R[A]["preferred"] == "G2" for A in (8, 12, 16, 20, 24, 28))
    out["P3"] = all(R[A]["preferred"] == "P0" for A in (36, 40))
    pref_ok = {A: R[A][R[A]["preferred"] if R[A]["preferred"] != "tie" else "P0"]["n_cl"] == R[A]["n_q"] for A in R}
    out["P4"] = all(pref_ok[A] for A in R if A != 36) and not pref_ok[36]
    out["verdict"] = "premise derived against G2" if all(pref_ok.values()) else "premise fails at A = " + ", ".join(str(A) for A in R if not pref_ok[A])
    json.dump(out, open(os.path.join(H, "packing_energy.out.json"), "w"), indent=1)
    print({k: out[k] for k in ("P1", "P2", "P3", "P4", "verdict", "b_check", "w_check")})

if __name__ == "__main__":
    main()
