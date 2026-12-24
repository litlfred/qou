"""Diagnostic (beans qou-brng, qou-h1e0): shape of the bulk strong deficit.
Readings preregistered in PREREGISTRATION.md. Nothing here enters production or a proof.
AME2020 values are the comparison boundary only. mpmath throughout."""
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__))
COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD); sys.path.insert(0, os.path.join(COMPD, "probes", "strong_deficit_port_cap"))
import strong_deficit_port_cap_probe as S
mp, TB = S.mp, S.TB
from coulomb_energy import coulomb_energy_mev
from q_parameter import q_at
from codata_constants import M_E_MEV

with mp.workdps(max(40, mp.mp.dps)):
    summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
    ame = json.load(open(os.path.join(COMPD, "data", "ame2020.json")), parse_float=str)["entries"]
    ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=430)

    def edge_part(Z, N):
        A = Z + N; c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]; isp = [False] * A
        for i in (pp[:Z] if Z <= len(pp) else pp + npf[:Z - len(pp)]): isp[i] = True
        bl = ev.b_pair_mev * ev.w_like_ratio
        return bl * c["sum_all_ce"] + (ev.b_pair_mev - bl) * mp.fsum(ce for u, v, ce in c["edge_caps"] if isp[u] != isp[v])

    rows = []
    for e in ame:
        if int(e["A"]) < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
        Z, N = int(e["Z"]), int(e["N"]); A = Z + N
        r = ev.evaluate(Z, N); B = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
        R = B + mp.mpf(coulomb_energy_mev(Z, A, cell="one")) - r["b_strong_MeV"]
        rows.append(dict(Z=Z, N=N, A=A, E=int(r["E"]), R=R, e=edge_part(Z, N)))

    big = [x for x in rows if x["A"] >= 16]
    def r2_one(xs, ys):  # y = w x through origin
        w = mp.fsum(a*b for a, b in zip(xs, ys)) / mp.fsum(a*a for a in xs)
        ybar = mp.fsum(ys) / len(ys); ss = mp.fsum((y-ybar)**2 for y in ys)
        return w, 1 - mp.fsum((y-w*x)**2 for x, y in zip(xs, ys)) / ss
    ys = [x["R"] for x in big]
    wE, r2E = r2_one([mp.mpf(x["E"]) for x in big], ys)
    wA, r2A = r2_one([mp.mpf(x["A"]) for x in big], ys)
    eA = [x["e"]/x["A"] for x in big]
    spread = (max(eA) - min(eA)) / (mp.fsum(eA)/len(eA))
    # P3: R/A = mV - mS A^-1/3, least squares
    X = [mp.mpf(x["A"])**(-mp.mpf(1)/3) for x in big]; Y = [x["R"]/x["A"] for x in big]
    n = len(X); sx, sy = mp.fsum(X), mp.fsum(Y); sxx = mp.fsum(a*a for a in X); sxy = mp.fsum(a*b for a, b in zip(X, Y))
    slope = (n*sxy - sx*sy) / (n*sxx - sx*sx); mV = (sy - slope*sx)/n; mS = -slope
    bands = {}
    for lo, hi in [(16, 40), (41, 100), (101, 160), (161, 300)]:
        sel = [x for x in big if lo <= x["A"] <= hi]
        bands[f"{lo}-{hi}"] = {"n": len(sel), "mean_R_per_contact_MeV": mp.nstr(mp.fsum(x["R"]/x["E"] for x in sel)/len(sel), 6),
                               "mean_R_per_A_MeV": mp.nstr(mp.fsum(x["R"]/x["A"] for x in sel)/len(sel), 6)}
    res = {
        "rows_A_ge_16": len(big),
        "b_pair_MeV": mp.nstr(ev.b_pair_mev, 12),
        "P1_edge_per_A_relative_spread": mp.nstr(spread, 6), "P1_pass": bool(spread < mp.mpf("0.03")),
        "P2_w_per_contact_MeV": mp.nstr(wE, 6), "P2_R2_contacts": mp.nstr(r2E, 6),
        "P2_w_per_nucleon_MeV": mp.nstr(wA, 6), "P2_R2_A": mp.nstr(r2A, 6),
        "P2_pass": bool(r2E > r2A and mp.mpf("0.45") <= wE <= mp.mpf("0.70")),
        "P2_w_over_b_pair": mp.nstr(wE/ev.b_pair_mev, 6),
        "P3_mV_MeV": mp.nstr(mV, 6), "P3_mS_MeV": mp.nstr(mS, 6), "P3_pass": bool(mS > 0),
        "bands": bands,
        "note": "Diagnostic shape measurement against AME2020 (comparison boundary). Not a fit that enters anything.",
    }
    from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json
    _w = {"probe": "extensive_term_contact", "beans": ["qou-brng", "qou-h1e0"], "q0_pin": "proton", "result": res}
    _w.setdefault("scriptFile", os.path.basename(__file__))
    _WB.stamp_staleness_metadata(_w, script_path=__file__, q0_anchor="proton",
                                 q0_anchor_reason="evaluator built at q_at(85), the proton pin")
    atomic_write_json(os.path.join(HERE, "extensive-term-contact.witness.json"), _w)
    for _k, _v in res.items(): print(_k, _v)
