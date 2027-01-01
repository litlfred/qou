"""Mixed-cell counting on the production radial FCC complex (qou-o16c follow-up). Trials in PREREGISTRATION.md.
Model-internal counting, no AME. Integer counts; cap weights and fits in mpmath (30 dps), no float64 arithmetic."""
from qou_substrate.witness import _mpf_strict_json_default
import os, sys, json, random
HERE = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate"), os.path.join(COMP, "..", "tools", "qou-substrate", "python"), os.path.join(COMP, "..", "tools", "pyhecke", "python")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import tetrahedral_3d_simplicial_binding as TB
from q_parameter import q_at
from codata_constants import M_E_MEV
summ = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=430)
ev._fcc_pts = TB.build_fcc_shell_ordering(430, layers=False); ev._comp_cache.clear(); ev._zn_cache.clear()
def lsq(cols, ys):
    k = len(cols); M = mp.matrix(k, k); v = mp.matrix(k, 1)
    for i in range(k):
        for j in range(k): M[i, j] = mp.fsum(a * b for a, b in zip(cols[i], cols[j]))
        v[i] = mp.fsum(a * b for a, b in zip(cols[i], ys))
    return mp.lu_solve(M, v)
def c2A(A, zs, ys):
    tz = [mp.mpf(A) / 2 - z for z in zs]
    return lsq([[mp.mpf(1)] * len(zs), tz, [t * t for t in tz]], ys)[2] * A
out = {}; ident_ok = ident_n = 0; rng = random.Random(20261206)
for A in (24, 40, 60, 90, 121, 160, 201):
    c = ev.complex_for_a(A); pp = c["p_pref"]; npf = c["n_pref"]
    tets = c["tet_caps"]; tris = c["tri_caps"]; edges = c["edge_caps"]
    def counts(is_p):
        ep = sum(1 for u, v, _ in edges if is_p[u] and is_p[v])
        tm = sum(1 for i, j, k, m, _ in tets if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
        tw = mp.fsum(cc for i, j, k, m, cc in tets if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
        fm = sum(1 for i, j, k, _ in tris if is_p[i] + is_p[j] + is_p[k] in (1, 2))
        fw = mp.fsum(cc for i, j, k, cc in tris if is_p[i] + is_p[j] + is_p[k] in (1, 2))
        return ep, tm, tw, fm, fw
    zmax = min(len(pp), A // 2); zlo = max(2, (A * 3) // 10)
    zs = list(range(zlo, zmax + 1))
    rows = []
    for Z in zs:
        is_p = [False] * A
        for i in pp[:Z]: is_p[i] = True
        ep, tm, tw, fm, fw = counts(is_p)
        ident_n += 1; ident_ok += (tm == 2 * ep)
        rows.append((Z, ep, tm, tw, fm, fw))
    # random placement, 20 draws, same Z set: average counts
    rnd = []
    for Z in zs:
        acc = [mp.mpf(0)] * 4
        for _ in range(20):
            is_p = [False] * A
            for i in rng.sample(range(A), Z): is_p[i] = True
            _, tm, tw, fm, fw = counts(is_p)
            acc = [acc[0] + tm, acc[1] + tw, acc[2] + fm, acc[3] + fw]
        rnd.append([a / 20 for a in acc])
    d = {"n_Z": len(zs), "Zrange": [zs[0], zs[-1]], "n_pp": len(pp), "n_tets": len(tets), "n_tris": len(tris)}
    if len(zs) >= 4:
        d["c2A_mix_tet_count"] = mp.nstr(c2A(A, zs, [mp.mpf(r[2]) for r in rows]), 5)
        d["c2A_mix_tet_weighted"] = mp.nstr(c2A(A, zs, [r[3] for r in rows]), 5)
        d["c2A_mix_face_count"] = mp.nstr(c2A(A, zs, [mp.mpf(r[4]) for r in rows]), 5)
        d["c2A_epp"] = mp.nstr(c2A(A, zs, [mp.mpf(r[1]) for r in rows]), 5)
        d["c2A_mix_tet_random_count"] = mp.nstr(c2A(A, zs, [r[0] for r in rnd]), 5)
        d["c2A_mix_tet_random_weighted"] = mp.nstr(c2A(A, zs, [r[1] for r in rnd]), 5)
        d["c2A_mix_face_random_count"] = mp.nstr(c2A(A, zs, [r[2] for r in rnd]), 5)
        # slope check: e_pp ~ 2Z - P ; report e_pp/Z at the ends
        d["epp_over_Z_first_last"] = [mp.nstr(mp.mpf(rows[0][1]) / rows[0][0], 5), mp.nstr(mp.mpf(rows[-1][1]) / rows[-1][0], 5)]
        d["mix_tet_over_2epp_all_equal"] = all(r[2] == 2 * r[1] for r in rows)
    out[str(A)] = d
    print(A, d, flush=True)
out["identity_tm_eq_2epp"] = {"ok": ident_ok, "n": ident_n}
from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json, _mpf_strict_json_default as _mj
w = {"probe": "mixed_cell_counting", "data": out, "scriptFile": os.path.basename(__file__), "status": "diagnostic scope (a); preregistered; model-internal counts; nothing wired"}
_WB.stamp_staleness_metadata(w, script_path=__file__, q0_anchor="proton", q0_anchor_reason="evaluator at q_at(85), proton pin")
atomic_write_json(os.path.join(HERE, "mixed-cell-counting.witness.json"), w)
print(json.dumps(out["identity_tm_eq_2epp"], default=_mpf_strict_json_default))
