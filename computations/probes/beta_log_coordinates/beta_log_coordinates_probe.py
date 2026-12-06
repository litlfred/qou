"""Beta-decay Q as a quotient in log coordinates. Preregistration beside this file."""
import json, os, hashlib, datetime
from fractions import Fraction as F
from mpmath import mp, mpf, log, tanh, exp, nstr, sqrt
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json
set_compute_dps()
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
fr = lambda x: F(str(x))
def mf(x): x = F(x); return mpf(x.numerator) / mpf(x.denominator)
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
# T1: dQ/drho transported through three coordinates (chain rule); Q = Qn - Bp(1-rho), Bp fixed, so dQ/drho = Bp exactly
mp.dps = 60
def Qf(Bp, rho): return mf(QN) - mf(Bp) * (1 - rho)
def transported(t, coord):
    rho0 = mf(t["Bd"]) / mf(t["Bp"]); h = mpf(10) ** -25
    if coord == "ln":  x0, to, dxdr = log(rho0), exp, 1 / rho0
    elif coord == "o": x0, to, dxdr = (1 - rho0) / (1 + rho0), (lambda o: (1 - o) / (1 + o)), -2 / (1 + rho0) ** 2
    else:              x0, to, dxdr = rho0, (lambda x: x), mpf(1)
    dQdx = (Qf(t["Bp"], to(x0 + h)) - Qf(t["Bp"], to(x0 - h))) / (2 * h)
    return dQdx * dxdr          # = dQ/drho whatever the coordinate
samp = T[::max(1, len(T)//60)]
t1 = max(abs(transported(t, "ln") - mf(t["Bp"])) / mf(t["Bp"]) for t in samp)
t1b = max(abs(transported(t, "o") - mf(t["Bp"])) / mf(t["Bp"]) for t in samp)
# T2
for t in T:
    t["common"] = abs(t["dB"] * t["ep"]) / t["Q"]; t["diff"] = abs(t["Bd"] * (t["ep"] - t["ed"])) / t["Q"]
    t["tot"] = abs(t["dB"] * t["ep"] + t["Bd"] * (t["ep"] - t["ed"])) / t["Q"]
S = lambda k: sum(mf(t[k]) ** 2 for t in T)
tot2 = S("tot")
ep = [mf(t["ep"]) for t in T]; ed = [mf(t["ed"]) for t in T]
mep, med_ = sum(ep)/len(ep), sum(ed)/len(ed)
corr = sum((a-mep)*(b-med_) for a, b in zip(ep, ed)) / sqrt(sum((a-mep)**2 for a in ep) * sum((b-med_)**2 for b in ed))
# cross term share, exact
cross2 = sum(mf(t["dB"] * t["ep"] / t["Q"]) * mf(t["Bd"] * (t["ep"] - t["ed"]) / t["Q"]) for t in T)
# T3
S_Q0 = 10; EPS_Q0 = F("8.30e-13")
f2_naive = [S_Q0 * EPS_Q0 * (t["Bp"] / t["Q"]) for t in T]
f2_best = [S_Q0 * EPS_Q0 * (abs(t["dB"]) / t["Q"]) for t in T]
F1 = [t["U"] / t["Q"] for t in T]
out = dict(
 n=len(T),
 T1_max_rel_diff_cond_rho_vs_ln=nstr(t1, 5), T1_max_rel_diff_cond_rho_vs_o=nstr(t1b, 5),
 T2=dict(med_abs_ep=nstr(mf(med([abs(t["ep"]) for t in T])), 6), med_abs_ed=nstr(mf(med([abs(t["ed"]) for t in T])), 6),
         med_abs_ep_minus_ed=nstr(mf(med([abs(t["ep"] - t["ed"]) for t in T])), 6), corr_ep_ed=nstr(corr, 6),
         med_total_relQ_err=nstr(mf(med([t["tot"] for t in T])), 6),
         med_common_part=nstr(mf(med([t["common"] for t in T])), 6), med_diff_part=nstr(mf(med([t["diff"] for t in T])), 6),
         share_sq_common=nstr(S("common") / tot2, 6), share_sq_diff=nstr(S("diff") / tot2, 6), cross_term_over_tot2=nstr(2 * cross2 / tot2, 6)),
 T3=dict(med_B_over_Q=nstr(mf(med([t["Bp"] / t["Q"] for t in T])), 6), med_dB_over_Q=nstr(mf(med([abs(t["dB"]) / t["Q"] for t in T])), 6),
         med_best_case_reduction_B_over_dB=nstr(mf(med([abs(t["Bp"] / t["dB"]) for t in T])), 6),
         med_F2_naive=nstr(mf(med(f2_naive)), 6), med_F2_best=nstr(mf(med(f2_best)), 6), med_F1_AME=nstr(mf(med(F1)), 6),
         med_F2_best_over_F1=nstr(mf(med([a / b for a, b in zip(f2_best, F1)])), 6)))
checks = dict(T1_coordinate_invariant=bool(t1 < mpf("1e-30") and t1b < mpf("1e-30")),
              T2_expect_corr_gt_0p9=bool(corr > mpf("0.9")),
              T2_diff_part_dominates=bool(S("diff") / tot2 > mpf("0.5")),
              T3_F2_below_F1_even_naive=bool(med(f2_naive) < med(F1) / 1000))
wit = {"engine": "python", "computation": "beta-log-coordinates", "scriptFile": "beta_log_coordinates_probe.py",
       "scriptHash": hashlib.sha256(open(__file__, "rb").read()).hexdigest()[:12],
       "computedAt": datetime.datetime.now(datetime.timezone.utc).isoformat(), "q0Anchor": "proton",
       "description": "Beta-minus Q as binding-ratio quotient in log coordinates: coordinate invariance, common-mode vs differential model error, calibration floor. Measured values are scoring inputs only.",
       "assertions": [{"name": k, "passed": v} for k, v in checks.items()], "allPassed": all(checks.values()), "data": out}
atomic_write_json(os.path.join(HERE, "beta-log-coordinates.witness.json"), wit)
print(json.dumps(out, indent=1)); print(checks)
