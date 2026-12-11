"""Run 2 of the mixed-cell counting (qou-o16c): counts on the Z sets of the real AME odd-A chains. Trials Q1-Q3 in PREREGISTRATION.md addendum.
Model-internal counting; AME enters only as the list of (Z,N) that exist (which Z a chain has). mpmath 30 dps, no float64 arithmetic."""
import os, sys, json
from collections import defaultdict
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
w_face = ev.b_pair_mev * ev.rho_q1; w_tet = ev.b_pair_mev * ev.rho_q1 ** 2
rows = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json")))["rows"]
chainZ = defaultdict(list)
for r in rows:
    A = r["Z"] + r["N"]
    if A % 2 and A >= 17: chainZ[A].append(r["Z"])
def lsq(cols, ys):
    k = len(cols); M = mp.matrix(k, k); v = mp.matrix(k, 1)
    for i in range(k):
        for j in range(k): M[i, j] = mp.fsum(a * b for a, b in zip(cols[i], cols[j]))
        v[i] = mp.fsum(a * b for a, b in zip(cols[i], ys))
    return mp.lu_solve(M, v)
def fit(A, zs, ys, cusp=False):
    tz = [mp.mpf(2 * z - A) / 2 * -1 for z in zs]   # T_z = (N-Z)/2 = A/2 - Z
    cols = [[mp.mpf(1)] * len(zs), tz, [t * t for t in tz]] + ([[abs(t) for t in tz]] if cusp else [])
    b = lsq(cols, ys); return b[2] * A
med = lambda xs: sorted(xs)[len(xs) // 2]
res = []
for A in range(17, 250, 8):
    zs = sorted(chainZ[A])
    if len(zs) < 4: continue
    c = ev.complex_for_a(A); pp = c["p_pref"]; npf = c["n_pref"]
    tm, fm, em = [], [], []
    for Z in zs:
        is_p = [False] * A
        for i in (pp[:Z] if Z <= len(pp) else pp + npf[: Z - len(pp)]): is_p[i] = True
        tm.append(mp.fsum(cc for i, j, k, m, cc in c["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2) * w_tet)
        fm.append(mp.fsum(cc for i, j, k, cc in c["tri_caps"] if is_p[i] + is_p[j] + is_p[k] in (1, 2)) * w_face)
        em.append(sum(1 for i, j, k, m, _ in c["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2))
    tzmin = mp.mpf(A) / 2 - max(zs)
    d = dict(A=A, n=len(zs), Zmin=zs[0], Zmax=zs[-1], npp=len(pp), straddle=bool(tzmin < 0), tet=fit(A, zs, tm), face=fit(A, zs, fm), tetcount=fit(A, zs, [mp.mpf(x) for x in em]))
    if d["straddle"] and len(zs) >= 6:
        d["tet_quad_with_cusp"] = fit(A, zs, tm, True); d["face_quad_with_cusp"] = fit(A, zs, fm, True)
    res.append(d); print({k: (mp.nstr(v, 5) if isinstance(v, mp.mpf) else v) for k, v in d.items()}, flush=True)
out = {"w_tet_MeV": mp.nstr(w_tet, 8), "w_face_MeV": mp.nstr(w_face, 8), "chains": [{k: (mp.nstr(v, 8) if isinstance(v, mp.mpf) else v) for k, v in d.items()} for d in res]}
BANDS = ((16, 40), (41, 90), (91, 150), (151, 250))
bands = {}
for lo, hi in BANDS:
    s = [d for d in res if lo <= d["A"] <= hi]
    if not s: continue
    b = {"n": len(s), "tet_MeV_median": mp.nstr(med([d["tet"] for d in s]), 5), "face_MeV_median": mp.nstr(med([d["face"] for d in s]), 5)}
    st = [d for d in s if d["straddle"]]; os_ = [d for d in s if not d["straddle"]]
    b["n_straddle"] = len(st); b["n_onesided"] = len(os_)
    if st: b["tet_straddle_median"] = mp.nstr(med([d["tet"] for d in st]), 5); b["face_straddle_median"] = mp.nstr(med([d["face"] for d in st]), 5)
    if os_: b["tet_onesided_median"] = mp.nstr(med([d["tet"] for d in os_]), 5); b["face_onesided_median"] = mp.nstr(med([d["face"] for d in os_]), 5)
    sc = [d for d in st if "tet_quad_with_cusp" in d]
    if sc: b["tet_straddle_quad_after_cusp_over_before_median"] = mp.nstr(med([d["tet_quad_with_cusp"] / d["tet"] for d in sc if d["tet"] != 0]), 4)
    bands[f"{lo}-{hi}"] = b
out["bands"] = bands
from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json, _mpf_strict_json_default as _mj
w = {"probe": "mixed_cell_chains", "data": out, "scriptFile": os.path.basename(__file__), "status": "diagnostic scope (a); preregistered; model-internal; nothing wired"}
_WB.stamp_staleness_metadata(w, script_path=__file__, q0_anchor="proton", q0_anchor_reason="evaluator at q_at(85), proton pin")
atomic_write_json(os.path.join(HERE, "mixed-cell-chains.witness.json"), w)
print(json.dumps(bands, indent=1, default=_mj))
