"""Scale g of the SU(4) two-coupling class vs measured asymmetry curvature. Preregistration beside this file. mpmath at the project compute precision, no float64."""
import json, pathlib
from mpmath import mp, mpf as D, log, sqrt, nstr
import qou_substrate.precision as _P; setattr(mp, "dps", _P.COMPUTE_DPS)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
HERE = pathlib.Path(__file__).resolve().parent
r = json.loads((HERE.parent / "n14_isospin_gap_size" / "n14-isospin-gap-size.result.json").read_text(), parse_float=str)
E0 = D("4.22748335562903055"); W = D(r["w0"]) + D(r["w1"]); wbar = D(r["wbar"])
rho = D("0.7860815798587181991564887266363847301127")
kap_E0 = E0 * W / 32
A = [28, 65, 120, 200]
T1 = [D("25.8"), D("56.2"), D("71.2"), D("69.6")]
T2 = [D("20.9"), D("-9.54"), D("-24.5"), D("-22.9")]
c = 4 * (1 + rho)  # c2 = c * kappa
def G_req(tgt):  # g_needed*A, MeV
    out = []
    for a, t in zip(A, tgt):
        kappa_needed = abs(t) / (a * c)          # MeV
        g_needed = kappa_needed / (kap_E0 / E0)  # MeV
        out.append(g_needed * a)
    return out
G1, G2 = G_req(T1), G_req(T2)
spread = lambda x: max(x) / min(x)
res = {"label": "comparison only; scope (a); nothing wired", "W": str(W), "kappa_at_g_E0": str(kap_E0),
       "c2_over_kappa": str(c), "bands_A": A,
       "T1_G_req_MeV": [str(x) for x in G1], "T1_G_req_over_E0": [str(x / E0) for x in G1], "T1_spread_max_over_min": str(spread(G1)),
       "T1_g_needed_over_E0_at_band": [str(g / a / E0) for g, a in zip(G1, A)],
       "T2_G_req_MeV": [str(x) for x in G2], "T2_signs": [("+" if t > 0 else "-") for t in T2], "T2_spread_abs": str(spread(G2)),
       "P1_nonconstant_spread_gt_2": spread(G1) > 2, "P2_T2_not_single_signed": len({t > 0 for t in T2}) == 2}
# P4 comparison: window +-10% around band-mean G_req (T1 heavy bands), unit x factor
units = {"E0": E0, "m_pi": D("139.57"), "hbar_c_over_d": D("93.05"), "2m_pi": D("279.14")}
fac = {"1": D(1), "1/2": D(1) / 2, "1/4": D(1) / 4, "1/8": D(1) / 8, "1/32": D(1) / 32, "W": W, "dimq27": D("29.43"),
       "1/(1+rho)": 1 / (1 + rho), "4(1+rho)": c, "wbar": wbar}
tgt = sum(G1) / 4
vals = {f"{u}*{f}": uv * fv for u, uv in units.items() for f, fv in fac.items()}
hits = {k: str(v) for k, v in vals.items() if abs(v / tgt - 1) <= D("0.10")}
lg = [log(v) for v in vals.values()]; sp = max(lg) - min(lg)
null = len(vals) * (log(D("1.1")) - log(D("0.9"))) / sp
res["P4"] = {"target_G_mean_MeV": str(tgt), "N": len(vals), "hits": hits, "n_hits": len(hits), "null_expected": str(null),
             "null_2sigma": str(null + 2 * sqrt(null))}
(HERE / "result.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default)); print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
