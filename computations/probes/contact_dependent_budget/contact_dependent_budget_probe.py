"""Route A (owner card 2026-12-05): contact-dependent bond budget. Readings fixed in PREREGISTRATION.md.
Diagnostic only; AME2020 is the comparison boundary. Nothing enters production or a proof. mpmath."""
import sys, os, json, time
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
HERE = os.path.dirname(os.path.abspath(__file__))
COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(30)
import tetrahedral_3d_simplicial_binding as TB
from coulomb_energy import coulomb_energy_mev
from q_parameter import q_at
from codata_constants import M_E_MEV

summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ame = json.load(open(os.path.join(COMPD, "data", "ame2020.json")), parse_float=str)["entries"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=430)
bl = ev.b_pair_mev * ev.w_like_ratio
w_face, w_tet = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1**2


def parts(Z, N, ev=ev):
    """Uncapped (share 1) weighted simplex sums and production capped cell sums."""
    A = Z + N; c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]; isp = [False] * A
    for i in (pp[:Z] if Z <= len(pp) else pp + npf[:Z - len(pp)]): isp[i] = True
    e1 = mp.fsum(ev.b_pair_mev if isp[u] != isp[v] else bl for u, v, _ in c["edge_caps"])
    f1 = w_face * sum(1 for i, j, k, _ in c["tri_caps"] if (isp[i] + isp[j] + isp[k]) in (1, 2))
    t1 = w_tet * sum(1 for i, j, k, m, _ in c["tet_caps"] if isp[i] + isp[j] + isp[k] + isp[m] == 2)
    h1 = ev.w_hinge * sum(1 for _u, _v, a, b, _ in c["hinge_caps"]
                          if sum(isp[x] for x in a) == 2 and sum(isp[x] for x in b) == 2)
    r = ev.evaluate(Z, N)
    e_prod = bl * c["sum_all_ce"] + (ev.b_pair_mev - bl) * mp.fsum(ce for u, v, ce in c["edge_caps"] if isp[u] != isp[v])
    cells_prod = r["b_strong_MeV"] - e_prod
    return e1, f1 + t1 + h1, cells_prod, r["b_strong_MeV"]


t0 = time.time(); rows = []
for e in ame:
    if int(e["A"]) < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    Z, N = int(e["Z"]), int(e["N"]); A = Z + N
    B = mp.mpf(str(e["binding_energy_total_keV"])) / 1000; C = mp.mpf(coulomb_energy_mev(Z, A))
    e1, c1, cp, sp = parts(Z, N)
    rows.append(dict(Z=Z, N=N, A=A, B=B, C=C, e1=e1, c1=c1, cp=cp, sp=sp))
print(f"{len(rows)} nuclides in {time.time()-t0:.0f} s", flush=True)

S = {"production": lambda x: x["sp"]}
for s, lab in ((mp.mpf(1) / 4, "1/4"), (mp.mpf(1) / 2, "1/2")):
    S[f"R-a s={lab}"] = (lambda s: lambda x: s * (x["e1"] + x["c1"]))(s)
    S[f"R-b s={lab}"] = (lambda s: lambda x: s * x["e1"] + x["cp"])(s)


def semf(pairs):  # y = a_v - a_s A^-1/3 least squares on A >= 16
    X = [mp.mpf(a) ** (-mp.mpf(1) / 3) for a, _ in pairs]; Y = [y for _, y in pairs]
    n = len(X); sx, sy = mp.fsum(X), mp.fsum(Y); sxx = mp.fsum(t * t for t in X); sxy = mp.fsum(a * b for a, b in zip(X, Y))
    sl = (n * sxy - sx * sy) / (n * sxx - sx * sx); av = (sy - sl * sx) / n
    return av, -sl


big = [x for x in rows if x["A"] >= 16]
av_d, as_d = semf([(x["A"], (x["B"] + x["C"]) / x["A"]) for x in big])
res = {"n_rows": len(rows), "AME_plus_C": {"a_v": mp.nstr(av_d, 5), "a_s": mp.nstr(as_d, 5), "ratio": mp.nstr(as_d / av_d, 5)}}
for name, f in S.items():
    av, as_ = semf([(x["A"], f(x) / x["A"]) for x in big])
    rel = [(f(x) - x["C"] - x["B"]) / x["B"] for x in rows]
    a = sorted(abs(r) for r in rel)
    d = {"T1_a_v": mp.nstr(av, 5), "T1_a_s": mp.nstr(as_, 5), "T1_ratio": mp.nstr(as_ / av, 5),
         "T2_mean_abs_pct": mp.nstr(100 * mp.fsum(a) / len(a), 4), "T2_median_abs_pct": mp.nstr(100 * a[len(a) // 2], 4)}
    for lo, hi in [(2, 16), (17, 56), (57, 150), (151, 400)]:
        sel = [r for r, x in zip(rel, rows) if lo <= x["A"] <= hi]
        d[f"signed_pct_{lo}-{hi}"] = mp.nstr(100 * mp.fsum(sel) / len(sel), 4)
    # diagnostic only, not adopted: scale on S that would match AME's a_v
    d["diag_scale_to_AME_a_v"] = mp.nstr(av_d / av, 4)
    res[name] = d

from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json
# Radial (shell-free) placement, requested by the shell thread (qou-jn4w): same rule, layers=False.
ev_rad = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=430)
ev_rad._fcc_pts = TB.build_fcc_shell_ordering(430, layers=False); ev_rad._comp_cache.clear(); ev_rad._zn_cache.clear()
rad = []
for x in rows:
    e1, c1, cp, sp = parts(x["Z"], x["N"], ev_rad)
    rad.append((x, mp.mpf(1) / 2 * e1 + cp - x["C"], sp - x["C"]))
rr = sorted(abs((b - x["B"]) / x["B"]) for x, b, _ in rad)
res["radial_Rb_half"] = {"T2_mean_abs_pct": mp.nstr(100 * mp.fsum(rr) / len(rr), 4), "T2_median_abs_pct": mp.nstr(100 * rr[len(rr) // 2], 4)}
for lo, hi in [(2, 16), (17, 56), (57, 150), (151, 400)]:
    sel = [(b - x["B"]) / x["B"] for x, b, _ in rad if lo <= x["A"] <= hi]
    res["radial_Rb_half"][f"signed_pct_{lo}-{hi}"] = mp.nstr(100 * mp.fsum(sel) / len(sel), 4)
per_rad = [[x["Z"], x["N"], mp.nstr(b, 10), mp.nstr(bp, 10)] for x, b, bp in rad]
per = [[x["Z"], x["N"], mp.nstr(mp.mpf(1) / 2 * x["e1"] + x["cp"] - x["C"], 10)] for x in rows]
_w = {"probe": "contact_dependent_budget", "beans": ["qou-h1e0", "qou-brng", "qou-jn4w"], "data": res,
      "per_nucleus_Rb_half": {"columns": ["Z", "N", "B_model_MeV = S(R-b, s=1/2) - C_corpus"], "rows": per,
                              "placement": "production FCC shell ordering (build_fcc_shell_ordering, layers=True)"},
      "per_nucleus_Rb_half_radial": {"columns": ["Z", "N", "B_model_MeV = S(R-b, s=1/2) - C_corpus", "B_production_rule_MeV = S_prod - C_corpus"],
                                     "rows": per_rad, "placement": "radial FCC ordering (build_fcc_shell_ordering, layers=False), shell-free"},
      "status": "diagnostic; readings preregistered; nothing wired; AME comparison only"}
_w.setdefault("scriptFile", os.path.basename(__file__))
_WB.stamp_staleness_metadata(_w, script_path=__file__, q0_anchor="proton", q0_anchor_reason="evaluator at q_at(85), proton pin")
atomic_write_json(os.path.join(HERE, "contact-dependent-budget.witness.json"), _w)
print(json.dumps(res, indent=2, default=_mpf_json_default))
