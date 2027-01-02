"""Beta-decay Q as a quotient in log coordinates. Preregistration beside this file.

Exact: inputs are Fractions of their recorded decimal strings. T1 (coordinate invariance of dQ/drho) is checked
symbolically with sympy (chain rule through ln and o = (1-rho)/(1+rho)), not by finite differences. The one square
root (the correlation) is an integer square root at display. No working precision is set."""
import json, os, hashlib, datetime, pathlib
from fractions import Fraction as F
import sys
import sympy as sp
for _qou_anc in pathlib.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in sys.path:
            sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from _exact_display import show, signed_sqrt
from qou_substrate.witness import WitnessBuilder, atomic_write_json
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
fr = lambda x: F(str(x))
def med(xs):
    s = sorted(xs); n = len(s); return s[n//2] if n % 2 else (s[n//2-1] + s[n//2]) / 2
ame = json.load(open(os.path.join(ROOT, "qou-mass/src/qou_mass/data/ame2020.json")))["entries"]
idx = {(e["Z"], e["N"]): e for e in ame}
QN = fr(idx[(0, 1)]["beta_decay_energy_keV"])
rows = {(r["Z"], r["N"]): r for r in json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")))["data"]["rows"]
        if r.get("B_pred_MeV") is not None and r.get("B_AME_MeV") is not None}
T = []
for e in ame:
    if e.get("beta_decay_type") != "B-" or e.get("beta_decay_energy_estimated") or e["beta_decay_energy_keV"] is None: continue
    if e["mass_excess_estimated"] or e["A"] < 2: continue
    Q = fr(e["beta_decay_energy_keV"]); U = fr(e["beta_decay_energy_unc_keV"])
    if Q <= 10: continue
    Z, N = e["Z"], e["N"]; dau = idx.get((Z+1, N-1))
    if dau is None or dau["binding_energy_total_keV"] is None: continue
    m, d = rows.get((Z, N)), rows.get((Z+1, N-1))
    if not (m and d): continue
    Bp = fr(e["binding_energy_total_keV"]); Bd = fr(dau["binding_energy_total_keV"])
    ep = fr(m["B_pred_MeV"]) * 1000 / Bp - 1; ed = fr(d["B_pred_MeV"]) * 1000 / Bd - 1
    T.append(dict(A=e["A"], Q=Q, U=U, Bp=Bp, Bd=Bd, dB=Bp-Bd, ep=ep, ed=ed))
# T1: dQ/drho transported through three coordinates (chain rule); Q = Qn - Bp(1-rho), Bp fixed, so dQ/drho = Bp exactly.
# Checked symbolically: d/dx Q(rho(x)) * dx/drho - Bp == 0 at x = x(rho0), for x = ln rho and x = o(rho).
_x = sp.symbols("x")
def transported_residual(t, coord):
    Bp, rho0 = sp.Rational(t["Bp"].numerator, t["Bp"].denominator), sp.Rational(t["Bd"] / t["Bp"])
    Qf = lambda rho: sp.Rational(QN.numerator, QN.denominator) - Bp * (1 - rho)
    if coord == "ln":  to, x0, dxdr = sp.exp(_x), sp.log(rho0), 1 / rho0
    elif coord == "o": to, x0, dxdr = (1 - _x) / (1 + _x), (1 - rho0) / (1 + rho0), -2 / (1 + rho0) ** 2
    else:              to, x0, dxdr = _x, rho0, sp.Integer(1)
    return sp.simplify(sp.diff(Qf(to), _x).subs(_x, x0) * dxdr - Bp)
samp = T[::max(1, len(T)//60)]
t1 = max(abs(transported_residual(t, "ln")) for t in samp)
t1b = max(abs(transported_residual(t, "o")) for t in samp)
# T2
for t in T:
    t["common"] = abs(t["dB"] * t["ep"]) / t["Q"]; t["diff"] = abs(t["Bd"] * (t["ep"] - t["ed"])) / t["Q"]
    t["tot"] = abs(t["dB"] * t["ep"] + t["Bd"] * (t["ep"] - t["ed"])) / t["Q"]
S = lambda k: sum(t[k] ** 2 for t in T)
tot2 = S("tot")
ep = [t["ep"] for t in T]; ed = [t["ed"] for t in T]
mep, med_ = sum(ep)/len(ep), sum(ed)/len(ed)
_sxy = sum((a-mep)*(b-med_) for a, b in zip(ep, ed))
corr_sq = _sxy ** 2 / (sum((a-mep)**2 for a in ep) * sum((b-med_)**2 for b in ed))
corr = signed_sqrt(corr_sq if _sxy >= 0 else -corr_sq)
# cross term share, exact
cross2 = sum((t["dB"] * t["ep"] / t["Q"]) * (t["Bd"] * (t["ep"] - t["ed"]) / t["Q"]) for t in T)
# T3
S_Q0 = 10; EPS_Q0 = F("8.30e-13")
f2_naive = [S_Q0 * EPS_Q0 * (t["Bp"] / t["Q"]) for t in T]
f2_best = [S_Q0 * EPS_Q0 * (abs(t["dB"]) / t["Q"]) for t in T]
F1 = [t["U"] / t["Q"] for t in T]
out = dict(
 n=len(T),
 T1_max_rel_diff_cond_rho_vs_ln=str(t1), T1_max_rel_diff_cond_rho_vs_o=str(t1b),
 T2=dict(med_abs_ep=show(med([abs(t["ep"]) for t in T]), 6), med_abs_ed=show(med([abs(t["ed"]) for t in T]), 6),
         med_abs_ep_minus_ed=show(med([abs(t["ep"] - t["ed"]) for t in T]), 6), corr_ep_ed=show(corr, 6),
         med_total_relQ_err=show(med([t["tot"] for t in T]), 6),
         med_common_part=show(med([t["common"] for t in T]), 6), med_diff_part=show(med([t["diff"] for t in T]), 6),
         share_sq_common=show(S("common") / tot2, 6), share_sq_diff=show(S("diff") / tot2, 6), cross_term_over_tot2=show(2 * cross2 / tot2, 6)),
 T3=dict(med_B_over_Q=show(med([t["Bp"] / t["Q"] for t in T]), 6), med_dB_over_Q=show(med([abs(t["dB"]) / t["Q"] for t in T]), 6),
         med_best_case_reduction_B_over_dB=show(med([abs(t["Bp"] / t["dB"]) for t in T]), 6),
         med_F2_naive=show(med(f2_naive), 6), med_F2_best=show(med(f2_best), 6), med_F1_AME=show(med(F1), 6),
         med_F2_best_over_F1=show(med([a / b for a, b in zip(f2_best, F1)]), 6)))
out["preregistered_outcomes"] = {
    "T2_expect_corr_gt_0p9": bool(_sxy > 0 and corr_sq > F(81, 100)),
}
checks = dict(T1_coordinate_invariant=bool(t1 == 0 and t1b == 0),
              T2_diff_part_dominates=bool(S("diff") / tot2 > F(1, 2)),
              T3_F2_below_F1_even_naive=bool(med(f2_naive) < med(F1) / 1000))
wit = {"engine": "python", "computation": "beta-log-coordinates", "scriptFile": "beta_log_coordinates_probe.py",
       "scriptHash": hashlib.sha256(open(__file__, "rb").read()).hexdigest()[:12],
       "computedAt": datetime.datetime.now(datetime.timezone.utc).isoformat(), "q0Anchor": "proton",
       "description": "Beta-minus Q as binding-ratio quotient in log coordinates: coordinate invariance, common-mode vs differential model error, calibration floor. Measured values are scoring inputs only.",
       "assertions": [{"name": k, "passed": v} for k, v in checks.items()], "allPassed": all(checks.values()), "data": out}
WitnessBuilder.stamp_staleness_metadata(wit, script_path=__file__, engine="python")
atomic_write_json(os.path.join(HERE, "beta-log-coordinates.witness.json"), wit)
print(json.dumps(out, indent=1)); print(checks)
