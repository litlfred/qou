"""qou-o16c: which part of the asymmetry energy is missing on the contact-budget base. Trials in PREREGISTRATION.md.
Diagnostic only (scope a); AME2020 is the comparison boundary; nothing wired. mpmath at 30 dps, no float64 arithmetic."""
import sys, os, json, time
from collections import defaultdict
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import tetrahedral_3d_simplicial_binding as TB
from coulomb_energy import coulomb_energy_mev
from q_parameter import q_at
from codata_constants import M_E_MEV

summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ame = json.load(open(os.path.join(COMPD, "data", "ame2020.json")), parse_float=str)["entries"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=430)
ev._fcc_pts = TB.build_fcc_shell_ordering(430, layers=False); ev._comp_cache.clear(); ev._zn_cache.clear()  # radial = production
bl = ev.b_pair_mev * ev.w_like_ratio
half = mp.mpf(1) / 2
t0 = time.time(); rows = []
for e in ame:
    A = int(e["A"])
    if A < 16 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    Z, N = int(e["Z"]), int(e["N"])
    c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]; isp = [False] * A
    for i in (pp[:Z] if Z <= len(pp) else pp + npf[:Z - len(pp)]): isp[i] = True
    n_pn = sum(1 for u, v, _ in c["edge_caps"] if isp[u] != isp[v]); n_all = len(c["edge_caps"])
    edge = half * (ev.b_pair_mev * n_pn + bl * (n_all - n_pn))
    S = ev.strong_contact_budget_mev(Z, N)
    C = mp.mpf(coulomb_energy_mev(Z, A))
    rows.append(dict(Z=Z, N=N, A=A, B=mp.mpf(str(e["binding_energy_total_keV"])) / 1000, S=S, edge=edge, cells=S - edge, C=C))
    if len(rows) % 300 == 0: print(len(rows), f"{time.time()-t0:.0f}s", flush=True)
print(len(rows), "nuclides", f"{time.time()-t0:.0f}s", flush=True)

def lsq(xs_list, ys):
    """exact (30 dps) normal equations for y = sum_k b_k * x_k; xs_list = list of columns; returns coeffs and R2."""
    k = len(xs_list); n = len(ys)
    M = mp.matrix(k, k); v = mp.matrix(k, 1)
    for i in range(k):
        for j in range(k): M[i, j] = mp.fsum(a * b for a, b in zip(xs_list[i], xs_list[j]))
        v[i] = mp.fsum(a * b for a, b in zip(xs_list[i], ys))
    b = mp.lu_solve(M, v)
    ym = mp.fsum(ys) / n
    sst = mp.fsum((y - ym) ** 2 for y in ys)
    sse = mp.fsum((y - mp.fsum(b[i] * xs_list[i][t] for i in range(k))) ** 2 for t, y in enumerate(ys))
    return [b[i] for i in range(k)], (1 - sse / sst) if sst != 0 else mp.mpf(1)

med = lambda xs: sorted(xs)[len(xs) // 2] if xs else None
bp = ev.b_pair_mev
def analyse(sel_rows, strong, lin=False):
    """strong=True: compare S with B_AME + C (corpus Coulomb removed from both sides); else production B = S - C."""
    chains = defaultdict(list)
    for r in sel_rows: chains[r["A"]].append(r)
    per_A = []
    for A, ch in sorted(chains.items()):
        if len(ch) < 4: continue
        tz = [mp.mpf(r["N"] - r["Z"]) / 2 for r in ch]
        one = [mp.mpf(1)] * len(ch); t2 = [t * t for t in tz]; ta = [abs(t) for t in tz]
        mod = (lambda r: r["S"]) if strong else (lambda r: r["S"] - r["C"])
        obs = (lambda r: r["B"] + r["C"]) if strong else (lambda r: r["B"])
        d = {"A": A, "n": len(ch)}
        for name, key in (("model", mod), ("AME", obs), ("edge", lambda r: r["edge"]), ("cells", lambda r: r["cells"]), ("C", lambda r: r["C"]), ("resid", lambda r: obs(r) - mod(r))):
            b, _ = lsq(([one, tz, t2] if lin else [one, t2]), [key(r) for r in ch]); d[name + "_c2"] = b[-1]
        ys = [obs(r) - mod(r) for r in ch]
        b2, R2a = lsq([one, t2], ys); b3, R2b = lsq([one, ta, t2], ys)
        d["resid_c1"], d["resid_c2_full"], d["R2_c2only"], d["R2_c1c2"] = b3[1], b3[2], R2a, R2b
        per_A.append(d)
    o = {"n_chains": len(per_A)}
    o["T1_c2_times_A_median"] = {k: mp.nstr(med([d[k + "_c2"] * d["A"] for d in per_A]), 6) for k in ("model", "AME", "edge", "cells", "C", "resid")}
    o["T1_fraction_captured_median"] = mp.nstr(med([d["model_c2"] / d["AME_c2"] for d in per_A]), 6)
    o["T2"] = {"median_resid_c1_times_A": mp.nstr(med([d["resid_c1"] * d["A"] for d in per_A]), 6),
               "median_resid_c2full_times_A": mp.nstr(med([d["resid_c2_full"] * d["A"] for d in per_A]), 6),
               "median_R2_c2only": mp.nstr(med([d["R2_c2only"] for d in per_A]), 6), "median_R2_c1c2": mp.nstr(med([d["R2_c1c2"] for d in per_A]), 6),
               "chains_c1_gains_R2_gt_0.05": sum(1 for d in per_A if d["R2_c1c2"] - d["R2_c2only"] > mp.mpf("0.05"))}
    o["T3"] = {}
    for lo, hi in ((16, 40), (41, 90), (91, 150), (151, 250)):
        sel = [d for d in per_A if lo <= d["A"] <= hi]
        if sel: o["T3"][f"{lo}-{hi}"] = {"n": len(sel), **{k + "_c2_times_A": mp.nstr(med([d[k + "_c2"] * d["A"] for d in sel]), 6) for k in ("AME", "model", "resid")}}
    rc = mp.mpf(o["T1_c2_times_A_median"]["resid"])
    o["T4"] = {"b_pair_MeV": mp.nstr(bp, 8), "resid_c2A_over_b_pair": mp.nstr(rc / bp, 6), "resid_c2A_over_-0.786": mp.nstr(rc / mp.mpf("-0.786"), 6),
               "AME_c2A_over_b_pair": mp.nstr(mp.mpf(o["T1_c2_times_A_median"]["AME"]) / bp, 6), "model_c2A_over_b_pair": mp.nstr(mp.mpf(o["T1_c2_times_A_median"]["model"]) / bp, 6)}
    return o, per_A
out = {"n_rows": len(rows)}
odd = [r for r in rows if r["A"] % 2]
out["PREREGISTERED_production_allA"], per_A = analyse(rows, False)
out["EXTENSION_production_oddA"], _ = analyse(odd, False)   # post hoc: odd A removes pairing
out["EXTENSION_strong_allA"], _ = analyse(rows, True)       # post hoc: corpus Coulomb removed from both sides
out["EXTENSION_strong_oddA"], per_Ao = analyse(odd, True)
# post hoc, and the one to read: a one-sided isobar chain (heavy A never reaches N=Z) makes T_z and T_z^2 nearly collinear, so a fit
# without a linear term turns the Coulomb slope into fake curvature (the corpus C itself comes out with the wrong sign of c2 below).
# Free linear term absorbs the odd part (charge-asymmetric: Coulomb scale or placement), leaving the even curvature.
out["EXTENSION_strong_oddA_free_linear"], per_Al = analyse(odd, True, lin=True)
per_A = per_Al
chains_odd = defaultdict(list)
for r in odd: chains_odd[r['A']].append(r)

# post hoc (read this one for the Wigner / SU(4) question): odd-A chains that straddle N = Z (A <= 80), where Tz and |Tz| and Tz^2 are separable.
# Basis [1, Tz, Tz^2, |Tz|]: Tz^2 = bulk Bethe-Weizsacker, |Tz| = Wigner cusp; T(T+1) with T = |Tz| is c2 = cusp (ground state of an odd-A chain).
strad = {}
for A, c in sorted(chains_odd.items()):
    tz = [mp.mpf(r["N"] - r["Z"]) / 2 for r in c]
    if len(c) < 6 or min(tz) >= 0 or A > 80: continue
    cols = [[mp.mpf(1)] * len(c), tz, [t * t for t in tz], [abs(t) for t in tz]]
    ba, _ = lsq(cols, [r["B"] + r["C"] for r in c]); bm, _ = lsq(cols, [r["S"] for r in c])
    strad[A] = {"n": len(c), "AME_c2": ba[2], "AME_cusp": ba[3], "model_c2": bm[2], "model_cusp": bm[3]}
out["EXTENSION_straddling_chains"] = {"chains": len(strad), "A_range": [min(strad), max(strad)],
    "median_AME_c2": mp.nstr(med([v["AME_c2"] for v in strad.values()]), 5), "median_AME_cusp": mp.nstr(med([v["AME_cusp"] for v in strad.values()]), 5),
    "median_model_c2": mp.nstr(med([v["model_c2"] for v in strad.values()]), 5), "median_model_cusp": mp.nstr(med([v["model_cusp"] for v in strad.values()]), 5),
    "per_A": {A: {k: (mp.nstr(x, 6) if isinstance(x, mp.mpf) else x) for k, x in v.items()} for A, v in strad.items()}}
out["per_A_strong_oddA"] = [{k: (mp.nstr(v, 8) if isinstance(v, mp.mpf) else v) for k, v in d.items()} for d in per_A]
from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json, _mpf_strict_json_default as _mj
_w = {"probe": "asymmetry_on_contact_base", "bean": "qou-o16c", "data": out, "scriptFile": os.path.basename(__file__),
      "status": "diagnostic scope (a); preregistered; nothing wired; shell term excluded"}
_WB.stamp_staleness_metadata(_w, script_path=__file__, q0_anchor="proton", q0_anchor_reason="evaluator at q_at(85), proton pin")
atomic_write_json(os.path.join(HERE, "asymmetry-on-contact-base.witness.json"), _w)
print(json.dumps({k: v for k, v in out.items() if not k.startswith("per_A")}, indent=1, default=_mj))
