#!/usr/bin/env python3
"""Stage 3 of PREREGISTRATION.md: B, Q_beta- and Q_alpha from ONE B table per state (G, E, H, T) on C*.

Q from the arm's own B: Q_beta(Z,N) - Q_AME = [B(Z+1,N-1) - B(Z,N)] - [B_AME(Z+1,N-1) - B_AME(Z,N)]
(Q_n = m_n - m_p - m_e is common and cancels); Q_alpha = B(Z-2,N-2) + B_AME(4He) - B(Z,N).
mpmath for every reported number. Scope (a); nothing wired, nothing fitted."""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
PROBES = HERE.parent
sys.path.insert(0, str(PROBES / "one_density_three_radii"))
import one_density_probe as OD  # noqa: E402
from one_density_probe import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(OD.WORK_DPS)
ROOT = HERE.parents[2]

RAW = json.loads((PROBES / "strong_fixes_isoscalar" / "raw-counts.json").read_text()); META = RAW.pop("_meta")
KEYS = sorted(tuple(map(int, k.split(","))) for k in RAW)
F = {k: {n: (v if isinstance(v, (int, list)) else mp.mpf(v)) for n, v in RAW[f"{k[0]},{k[1]}"].items()} for k in KEYS}
AME = {k: F[k]["AME"] for k in KEYS}
SS = json.loads((HERE / "strong-by-state.json").read_text()); SMETA = SS.pop("_meta")
TH_P = HERE / "thermal-by-nuclide.json"
TH = json.loads(TH_P.read_text()) if TH_P.exists() else None
CSTAR = json.loads((PROBES / "strong_fixes_isoscalar" / "binding-by-arm.json").read_text())
MT = json.loads(OD.MASS_TABLE.read_text())["data"]
SHELL = OD.ShellAtCell(mp.mpf(MT["summary"]["m_p_pred_MeV"]), OD.Q0, OD.C_FCC); set_compute_dps(OD.WORK_DPS)
HE4 = next(mp.mpf(str(e["binding_energy_total_keV"])) / 1000 for e in json.loads((ROOT / "computations/data/ame2020.json").read_text())["entries"]
           if e["Z"] == 2 and e["A"] == 4)
BANDS = ((2, 16), (17, 56), (57, 150), (151, 300))
b, bl = mp.mpf(META["b_pair"]), mp.mpf(SMETA["b_like"])


def B_of(S, ks=None):
    out = {}
    for x in (ks or KEYS):
        d = F[x]; Z, N = x[1], x[0] - x[1]
        pre = d["rest"] + d["oct"] + S[x] - d["ecv"]
        out[x] = pre + SHELL.delta_b(Z, N, pre) - d["lad"]
        set_compute_dps(OD.WORK_DPS)
    return out


def med(v):
    v = sorted(v); n = len(v); return (v[(n - 1) // 2] + v[n // 2]) / 2 if n else mp.nan


def mean(v):
    v = list(v); return mp.fsum(v) / len(v)


KS = set(KEYS)
TR = [t for t in json.loads((PROBES / "beta_conversion_charge_symmetric" / "per_transition.json").read_text())
      if (t["A"], t["Z"]) in KS and (t["A"], t["Z"] + 1) in KS]
ALPHA = []
for (A, Z) in KEYS:
    d = (A - 4, Z - 2)
    if d in KS:
        qa = AME[d] + HE4 - AME[(A, Z)]
        if qa > mp.mpf("0.5"): ALPHA.append(((A, Z), d, qa))


def scores(Bt, ks=None):
    ks = set(ks or KEYS)
    r = {"n_B": len(ks)}
    e = {x: (Bt[x] - AME[x]) / AME[x] for x in ks}
    r["B_mean_pct"] = 100 * mean(abs(v) for v in e.values()); r["B_median_pct"] = 100 * med([abs(v) for v in e.values()])
    for lo, hi in BANDS:
        sel = [e[x] for x in ks if lo <= x[0] <= hi]
        if sel: r[f"B_signed_{lo}-{hi}_pct"] = 100 * mean(sel)
    dq = [((Bt[(t["A"], t["Z"] + 1)] - Bt[(t["A"], t["Z"])]) - (AME[(t["A"], t["Z"] + 1)] - AME[(t["A"], t["Z"])]), mp.mpf(t["Q_AME"]), t["A"]) for t in TR
          if (t["A"], t["Z"]) in ks and (t["A"], t["Z"] + 1) in ks]
    r["Qb_n"] = len(dq)
    r["Qb_median_rel_pct"] = 100 * med([abs(x) / q for x, q, _a in dq]); r["Qb_median_abs_MeV"] = med([abs(x) for x, _q, _a in dq])
    r["Qb_median_signed_MeV"] = med([x for x, _q, _a in dq])
    for lo, hi in BANDS:
        sel = [abs(x) / q for x, q, a in dq if lo <= a <= hi]
        if sel: r[f"Qb_median_rel_{lo}-{hi}_pct"] = 100 * med(sel)
    da = [((Bt[dd] - Bt[p]) - (AME[dd] - AME[p]), qa, p[0]) for p, dd, qa in ALPHA if p in ks and dd in ks]
    r["Qa_n"] = len(da)
    r["Qa_median_rel_pct"] = 100 * med([abs(x) / q for x, q, _a in da]); r["Qa_median_abs_MeV"] = med([abs(x) for x, _q, _a in da])
    r["Qa_median_signed_MeV"] = med([x for x, _q, _a in da])
    sel = [abs(x) / q for x, q, a in da if a > 150]
    if sel: r["Qa_median_rel_A>150_pct"] = 100 * med(sel)
    return r


def square_defect(Bbeta, Balpha):
    """Q_beta(Z,N) + Q_alpha(Z+1,N-1) - Q_alpha(Z,N) - Q_beta(Z-2,N-2), beta read from Bbeta, alpha from Balpha."""
    out = []
    for (A, Z) in KEYS:
        need = [(A, Z), (A, Z + 1), (A - 4, Z - 1), (A - 4, Z - 2)]
        if all(k in Bbeta and k in Balpha for k in need):
            qb1 = Bbeta[(A, Z + 1)] - Bbeta[(A, Z)]
            qa2 = Balpha[(A - 4, Z - 1)] - Balpha[(A, Z + 1)]
            qa1 = Balpha[(A - 4, Z - 2)] - Balpha[(A, Z)]
            qb2 = Bbeta[(A - 4, Z - 1)] - Bbeta[(A - 4, Z - 2)]
            out.append(qb1 + qa2 - qa1 - qb2)
    return out


def main():
    S = {n: {x: mp.mpf(SS[f"{x[0]},{x[1]}"][n]) for x in KEYS} for n in ("G", "E", "H", "pref")}
    res = {"prereg": "PREREGISTRATION.md", "n_B": len(KEYS), "R_F12": SMETA["R_F12"], "He4_AME_MeV": mp.nstr(HE4, 10)}
    # K0: p_pref reproduces C*
    k0s = max(abs(S["pref"][x] - (b * F[x]["tf_pn"] + bl * F[x]["tf_like"] + F[x]["cells"])) for x in KEYS)
    Bp = B_of(S["pref"])
    k0b = max(abs(Bp[x] - mp.mpf(CSTAR[f"{x[0]},{x[1]}"]["B0+F1+F2"])) for x in KEYS)
    res["K0"] = {"max_abs_strong_MeV": mp.nstr(k0s, 3), "max_abs_B_vs_Cstar_table_MeV (table has 10 digits)": mp.nstr(k0b, 3),
                 "pass": bool(k0s < mp.mpf("1e-6") and k0b < mp.mpf("1e-5"))}
    Bt = {n: B_of(S[n]) for n in S}
    fmt = lambda r: {k: (mp.nstr(v, 5) if not isinstance(v, int) else v) for k, v in r.items()}
    res["arms"] = {n: fmt(scores(Bt[n])) for n in Bt}
    SUB = None
    if TH:
        SUB = sorted(tuple(map(int, k.split(","))) for k in TH)
        S["T"] = {x: mp.mpf(TH[f"{x[0]},{x[1]}"]["T"]) for x in SUB}
        Bt["T"] = B_of(S["T"], SUB)
        full = len(SUB) == len(KEYS)
        if full: res["arms"]["T"] = fmt(scores(Bt["T"]))
        res["T_subset"] = {"n": len(SUB), "rule": "full set (timing projected under 90 min)" if full else "PREREGISTRATION feasibility fallback: A <= 60 or 96..104 or 204..212",
                           "arms_on_subset": {n: fmt(scores(Bt[n], SUB)) for n in ("G", "E", "H", "T")}}
    # two-state reading of the earlier audits, for reference (B and alpha from G, beta step from E): not one state
    two = scores(Bt["G"]); te = scores(Bt["E"])
    res["two_state_reference"] = {"B_median_pct": mp.nstr(two["B_median_pct"], 5), "Qb_median_rel_pct (from E)": mp.nstr(te["Qb_median_rel_pct"], 5),
                                  "Qa_median_rel_pct (from G)": mp.nstr(two["Qa_median_rel_pct"], 5)}
    # K1: decay square
    k1 = {}
    for n in Bt:
        k1[n + "_single_max_abs"] = mp.nstr(max(abs(v) for v in square_defect(Bt[n], Bt[n])), 3)
    dd = square_defect(Bt["E"], Bt["G"])
    k1["two_state_beta_E_alpha_G"] = {"n_squares": len(dd), "median_abs_MeV": mp.nstr(med([abs(v) for v in dd]), 5),
                                      "mean_abs_MeV": mp.nstr(mean(abs(v) for v in dd), 5)}
    res["K1_square"] = k1
    res["hybrid_strong_step_equals_E_max_abs_MeV"] = mp.nstr(max(abs((S["H"][(t["A"], t["Z"] + 1)] - S["H"][(t["A"], t["Z"])]) - (S["E"][(t["A"], t["Z"] + 1)] - S["E"][(t["A"], t["Z"])])) for t in TR), 3)
    # R: is H the expectation of a state?
    zc = [x for x in KEYS if x[1] != x[0] // 2]
    above = [x for x in zc if S["H"][x] > S["G"][x] + mp.mpf("1e-9")]
    below_E = [x for x in KEYS if S["H"][x] < S["E"][x] - mp.mpf("1e-9")]
    res["R_H_state"] = {"n_Z_ne_Z0": len(zc), "H_above_best_found_placement": len(above),
                        "fraction": mp.nstr(mp.mpf(len(above)) / len(zc), 4),
                        "median_excess_MeV_where_above": mp.nstr(med([S["H"][x] - S["G"][x] for x in above]), 5) if above else "0",
                        "H_below_uniform_average": len(below_E), "prediction_gt_50pct": bool(len(above) > len(zc) / 2)}
    if TH:
        KEYS_T = SUB
        better = [x for x in KEYS_T if TH[f"{x[0]},{x[1]}"]["best_seen"] > float(S["G"][x]) + 1e-6]
        ses = [mp.mpf(TH[f"{x[0]},{x[1]}"]["se"]) for x in KEYS_T if TH[f"{x[0]},{x[1]}"]["how"] == "mc"]
        res["T_diag"] = {"n_enum": sum(1 for x in KEYS_T if TH[f"{x[0]},{x[1]}"]["how"] == "enum"), "n_mc": len(ses),
                         "median_se_MeV": mp.nstr(med(ses), 4), "max_se_MeV": mp.nstr(max(ses), 4),
                         "chain_found_above_G": len(better),
                         "median_gap_above_G_MeV": mp.nstr(med([mp.mpf(TH[f"{x[0]},{x[1]}"]["best_seen"]) - S["G"][x] for x in better]), 4) if better else "0",
                         "tau_MeV": {str(a): mp.nstr(mp.mpf(TH[f"{a},{z}"]["tau"]), 4) for a, z in ((16, 8), (40, 20), (100, 44), (208, 82)) if f"{a},{z}" in TH},
                         "mean_G_minus_T_MeV_by_band": {f"{lo}-{hi}": mp.nstr(mean(S["G"][x] - S["T"][x] for x in KEYS_T if lo <= x[0] <= hi), 4) for lo, hi in BANDS if any(lo <= x[0] <= hi for x in KEYS_T)}}
        # post hoc (not preregistered): R against the best placement seen by either the swap search or the chain
        zt = [x for x in zc if f"{x[0]},{x[1]}" in TH]
        bestx = {x: max(S["G"][x], mp.mpf(TH[f"{x[0]},{x[1]}"]["best_seen"])) for x in zt}
        ab2 = [x for x in zt if S["H"][x] > bestx[x] + mp.mpf("1e-6")]
        res["R_H_state_vs_best_seen_posthoc"] = {"n_Z_ne_Z0": len(zt), "H_above_best_seen": len(ab2),
                                                 "fraction": mp.nstr(mp.mpf(len(ab2)) / len(zt), 4) if zt else "0",
                                                 "median_excess_MeV_where_above": mp.nstr(med([S["H"][x] - bestx[x] for x in ab2]), 5) if ab2 else "0"}
    a = {n: {k: mp.mpf(v) for k, v in r.items() if not isinstance(v, int)} for n, r in res["arms"].items()}
    if TH:
        aT = {n: {k: mp.mpf(v) for k, v in r.items() if not isinstance(v, int)} for n, r in res["T_subset"]["arms_on_subset"].items()}
    P = {"P-G": bool(a["G"]["B_median_pct"] < 4 and a["G"]["Qb_median_rel_pct"] > 40),
         "P-E": bool(a["E"]["B_median_pct"] > 20 and a["E"]["Qb_median_rel_pct"] < 35 and a["E"]["Qa_median_rel_pct"] > a["G"]["Qa_median_rel_pct"]),
         "P-H": bool(abs(a["H"]["B_median_pct"] - a["G"]["B_median_pct"]) <= 1 and abs(a["H"]["Qb_median_rel_pct"] - a["E"]["Qb_median_rel_pct"]) < mp.mpf("1e-9"))}
    if TH:
        P["P-T (on the subset, against G on the subset)"] = bool(abs(aT["T"]["B_median_pct"] - aT["G"]["B_median_pct"]) <= 1 and abs(aT["T"]["Qb_median_rel_pct"] - aT["G"]["Qb_median_rel_pct"]) <= 5)
    P["P-one (no state arm has B<5 and Qb<30)"] = not any(a[n]["B_median_pct"] < 5 and a[n]["Qb_median_rel_pct"] < 30 for n in ("G", "E") if n in a) and not (
        TH and aT["T"]["B_median_pct"] < 5 and aT["T"]["Qb_median_rel_pct"] < 30)
    res["predictions"] = P
    (HERE / "result.json").write_text(json.dumps(res, indent=1) + "\n")
    (HERE / "binding-by-state.json").write_text(json.dumps({f"{x[0]},{x[1]}": {n: mp.nstr(Bt[n][x], 12) for n in Bt if x in Bt[n]} | {"AME": mp.nstr(AME[x], 12)} for x in KEYS}, indent=0) + "\n")
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
