"""Score preregistered reading C1 (PREREGISTRATION.md, pushed in f9c5eeb8c before this file).
Residual R = B_AME + E_C - B_strong (production strong part, corpus Coulomb) against
inter-quartet contacts. AME2020 is the comparison boundary; nothing is wired. mpmath."""
import sys, os, json
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD); sys.path.insert(0, os.path.join(COMPD, "probes", "strong_deficit_port_cap"))
import strong_deficit_port_cap_probe as S
mp, TB = S.mp, S.TB
from qou_substrate.precision import set_compute_dps
set_compute_dps(40)
from coulomb_energy import coulomb_energy_mev
from q_parameter import q_at
from codata_constants import M_E_MEV
geo = json.load(open(os.path.join(HERE, "quartet-geometry.witness.json")))
import quartet_geometry_probe as G  # reuses counts (geometry only)
summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ame = json.load(open(os.path.join(COMPD, "data", "ame2020.json")), parse_float=str)["entries"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=300)
geo_rows = {r["A"]: r for r in G.rows}
rows = []
for e in ame:
    if e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    Z, N = int(e["Z"]), int(e["N"]); A = Z + N
    if A < 4 or A > 300: continue
    r = ev.evaluate(Z, N); B = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
    R = B + mp.mpf(coulomb_energy_mev(Z, A, cell="one")) - r["b_strong_MeV"]
    g = geo_rows[A]; inter = {o: g["E"] - v for o, v in g["intra"].items()}
    rows.append(dict(Z=Z, N=N, A=A, B=B, Bp=r["b_pred_MeV"] if "b_pred_MeV" in r else None, R=R, E=g["E"], X=inter["000"], Xs=inter))

def r2(xs, ys):
    w = mp.fsum(a*b for a, b in zip(xs, ys)) / mp.fsum(a*a for a in xs)
    yb = mp.fsum(ys)/len(ys); ss = mp.fsum((y-yb)**2 for y in ys)
    return w, 1 - mp.fsum((y-w*x)**2 for x, y in zip(xs, ys))/ss
big = [x for x in rows if x["A"] >= 16]
ys = [x["R"] for x in big]
wX, rX = r2([mp.mpf(x["X"]) for x in big], ys)
wE, rE = r2([mp.mpf(x["E"]) for x in big], ys)
wA, rA = r2([mp.mpf(x["A"]) for x in big], ys)
bands = {}
for lo, hi in [(16, 40), (41, 100), (101, 160), (161, 300)]:
    sel = [x for x in big if lo <= x["A"] <= hi]
    bands[f"{lo}-{hi}"] = mp.fsum(x["R"]/x["X"] for x in sel)/len(sel)
flat = [bands["41-100"], bands["101-160"], bands["161-300"]]
q2 = (max(flat)-min(flat))/(mp.fsum(flat)/3)
X = [mp.mpf(x["A"])**(-mp.mpf(1)/3) for x in big]; Y = [x["R"]/x["A"] for x in big]
n = len(X); sx, sy = mp.fsum(X), mp.fsum(Y); sxx = mp.fsum(a*a for a in X); sxy = mp.fsum(a*b for a, b in zip(X, Y))
sl = (n*sxy - sx*sy)/(n*sxx - sx*sx); mV = (sy - sl*sx)/n; mS = -sl
ws = {}
heavy = [x for x in rows if x["A"] > 40]
for o in big[0]["Xs"]:
    ws[o], _ = r2([mp.mpf(x["Xs"][o]) for x in heavy], [x["R"] for x in heavy])
q4 = (max(ws.values()) - min(ws.values()))/(mp.fsum(ws.values())/len(ws))
# error with w_x (measured, diagnostic only) added, by band
def err_band(w, lo, hi):
    sel = [x for x in rows if lo <= x["A"] <= hi]
    return mp.fsum((x["R"] - w*x["X"])/x["B"] for x in sel)/len(sel)   # positive = still under-bound
mabs = mp.fsum(abs(x["R"] - wX*x["X"])/x["B"] for x in big)/len(big)
mabs0 = mp.fsum(abs(x["R"])/x["B"] for x in big)/len(big)
light = [x for x in rows if x["A"] <= 16]
res = {
 "rows_A_ge_16": len(big), "b_pair_MeV": mp.nstr(ev.b_pair_mev, 10),
 "Q1_R2_inter": mp.nstr(rX, 6), "Q1_R2_raw": mp.nstr(rE, 6), "Q1_R2_A": mp.nstr(rA, 6), "Q1_pass": bool(rX > rE and rX > rA),
 "w_x_MeV_measured": mp.nstr(wX, 6), "w_x_over_b_pair": mp.nstr(wX/ev.b_pair_mev, 6),
 "Q2_band_R_per_X": {k: mp.nstr(v, 6) for k, v in bands.items()}, "Q2_spread": mp.nstr(q2, 5), "Q2_pass": bool(q2 < mp.mpf("0.03")),
 "Q3_mV": mp.nstr(mV, 6), "Q3_mS": mp.nstr(mS, 6), "Q3_inter_s_over_v": geo["result"]["inter_quartet_000"]["s_over_v"],
 "Q3_pass": bool(mS > 0 and mp.mpf(1) <= mp.mpf(geo["result"]["inter_quartet_000"]["s_over_v"]) <= mp.mpf("1.6")),
 "Q4_w_by_tiling": {k: mp.nstr(v, 6) for k, v in ws.items()}, "Q4_spread": mp.nstr(q4, 5), "Q4_pass": bool(q4 < mp.mpf("0.05")),
 "Q5_light_mean_signed_after": mp.nstr(err_band(wX, 4, 16), 5), "Q5_light_mean_signed_before": mp.nstr(err_band(0, 4, 16), 5),
 "mean_abs_strong_residual_over_B_before": mp.nstr(mabs0, 5), "mean_abs_after_w_x": mp.nstr(mabs, 5),
 "signed_after_by_band": {f"{lo}-{hi}": mp.nstr(err_band(wX, lo, hi), 5) for lo, hi in [(17, 56), (57, 150), (151, 300)]},
 "note": "w_x is measured against AME (comparison boundary), not derived. Not wired.",
}
json.dump(q0_stamped({"probe": "strong_volume_inter_quartet/score", "beans": ["qou-h1e0", "qou-brng"], "issue": 11836,
           "preregistration_commit": "f9c5eeb8c", "result": res}, "proton"), open(os.path.join(HERE, "inter-quartet-score.witness.json"), "w"), indent=1, default=_mpf_json_default)
for k, v in res.items(): print(k, v)
