"""S1-S3 of PREREGISTRATION.md: split arm J's gaps into bonded, unbonded and cell terms. Diagnostic only;
AME2020 is the comparison boundary; nothing enters production or a proof. Same pipeline as
probes/unbonded_contact_jones/score_probe.py."""
import sys, os, json, time
HERE = os.path.dirname(os.path.abspath(__file__))
COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(30)
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
import tetrahedral_3d_simplicial_binding as TB
from coulomb_energy import coulomb_energy_mev
from q_parameter import q_at
from codata_constants import M_E_MEV

summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ame = json.load(open(os.path.join(COMPD, "data", "ame2020.json")), parse_float=str)["entries"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=430)
bl = ev.b_pair_mev * ev.w_like_ratio
q0 = ev.q0
J = 1 / (q0 + 1 / q0) ** 2


def parts(Z, N):
    A = Z + N; c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]; isp = [False] * A
    for i in (pp[:Z] if Z <= len(pp) else pp + npf[:Z - len(pp)]): isp[i] = True
    w = lambda u, v: ev.b_pair_mev if isp[u] != isp[v] else bl
    e1 = mp.fsum(w(u, v) for u, v, _ in c["edge_caps"])
    ep = mp.fsum(w(u, v) * ce for u, v, ce in c["edge_caps"])
    r = ev.evaluate(Z, N)
    return e1, ep, r["b_strong_MeV"] - ep, r["b_strong_MeV"]


t0 = time.time(); rows = []
for e in ame:
    if int(e["A"]) < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    Z, N = int(e["Z"]), int(e["N"]); A = Z + N
    B = mp.mpf(str(e["binding_energy_total_keV"])) / 1000; C = mp.mpf(coulomb_energy_mev(Z, A))
    e1, ep, cells, sp_ = parts(Z, N)
    rows.append(dict(Z=Z, N=N, A=A, B=B, C=C, bond=ep, unb=J * (e1 - ep), cells=cells, sp=sp_))
    if len(rows) % 500 == 0: print(f"{len(rows)} rows, {time.time()-t0:.0f} s", flush=True)
print(f"{len(rows)} nuclides in {time.time()-t0:.0f} s", flush=True)


def semf(pairs):
    X = [mp.mpf(a) ** (-mp.mpf(1) / 3) for a, _ in pairs]; Y = [y for _, y in pairs]
    n = len(X); sx, sy = mp.fsum(X), mp.fsum(Y); sxx = mp.fsum(t * t for t in X); sxy = mp.fsum(a * b for a, b in zip(X, Y))
    sl = (n * sxy - sx * sy) / (n * sxx - sx * sx); return (sy - sl * sx) / n, -sl


Jarm = lambda x: x["bond"] + x["unb"] + x["cells"]
res = {"n_rows": len(rows)}
bands = [(2, 16), (17, 56), (57, 150), (151, 400)]
for lo, hi in bands:
    sel = [x for x in rows if lo <= x["A"] <= hi]; n = len(sel)
    pe = mp.fsum((x["sp"] - x["C"] - x["B"]) / x["B"] for x in sel) / n
    je = mp.fsum((Jarm(x) - x["C"] - x["B"]) / x["B"] for x in sel) / n
    d = {"P_signed_pct": mp.nstr(100 * pe, 5), "J_signed_pct": mp.nstr(100 * je, 5)}
    for t in ("bond", "unb", "cells"):
        d[f"{t}_per_A_MeV"] = mp.nstr(mp.fsum(x[t] / x["A"] for x in sel) / n, 6)
    if lo == 2:
        d["S1_P_over_J"] = mp.nstr(pe / je, 5)
    res[f"band_{lo}-{hi}"] = d

big = [x for x in rows if x["A"] >= 16]
av_d, as_d = semf([(x["A"], (x["B"] + x["C"]) / x["A"]) for x in big])
avJ, asJ = semf([(x["A"], Jarm(x) / x["A"]) for x in big])
s3 = {"AME_plus_C_a_v": mp.nstr(av_d, 6), "J_a_v": mp.nstr(avJ, 6), "deficit_MeV": mp.nstr(av_d - avJ, 6)}
for t in ("bond", "unb", "cells"):
    av, as_ = semf([(x["A"], x[t] / x["A"]) for x in big]); s3[f"{t}_a_v"] = mp.nstr(av, 6); s3[f"{t}_a_s"] = mp.nstr(as_, 6)
res["S3"] = s3

sl = res["band_2-16"]
res["P1_holds"] = bool(mp.mpf(sl["S1_P_over_J"]) >= mp.mpf(2) / 3)
res["P2_holds"] = bool(mp.mpf(sl["unb_per_A_MeV"]) < min(mp.mpf(sl["bond_per_A_MeV"]), mp.mpf(sl["cells_per_A_MeV"])))

from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json
_w = {"probe": "contact_weight_gap_split", "beans": ["qou-h1e0"], "data": res,
      "status": "diagnostic; preregistered (PREREGISTRATION.md); nothing wired; AME comparison only",
      "scriptFile": os.path.basename(__file__)}
_WB.stamp_staleness_metadata(_w, script_path=__file__, q0_anchor="proton", q0_anchor_reason="evaluator at q_at(85), proton pin")
atomic_write_json(os.path.join(HERE, "contact-weight-gap-split.witness.json"), _w)
print(json.dumps(res, indent=2, default=_mpf_json_default))
