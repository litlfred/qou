"""Irreducible error floor of beta-minus Q. Preregistration beside this file. Exact Fractions."""
import json, os, sys, hashlib, datetime
from fractions import Fraction as F
from statistics import median
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))

def fr(x): return F(repr(x)) if isinstance(x, float) else F(x)
def pct(xs, p):
    s = sorted(xs); i = (len(s)-1)*p
    lo = int(i); hi = min(lo+1, len(s)-1)
    return s[lo] + (s[hi]-s[lo])*(i-lo)

ame = json.load(open(os.path.join(ROOT, "qou-mass/src/qou_mass/data/ame2020.json")))["entries"]
idx = {(e["Z"], e["N"]): e for e in ame}
QN = fr(idx[(0, 1)]["beta_decay_energy_keV"]); QN_U = fr(idx[(0, 1)]["beta_decay_energy_unc_keV"])
rows = {}
for r in json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")))["data"]["rows"]:
    if r.get("B_pred_MeV") is not None and r.get("B_AME_MeV") is not None:
        rows[(r["Z"], r["N"])] = r

BANDS = [("A=1 free n", 1, 1), ("2-16", 2, 16), ("17-56", 17, 56), ("57-150", 57, 150), (">=151", 151, 400)]
S_Q0 = 10          # ASSUMED bound on |d ln B / d ln q0| and |d ln Q_n / d ln q0| (stated, not derived)
EPS_ME = F("3.131e-10"); EPS_Q0 = F("8.30e-13")   # relative, from ACCURACY.md section 1 (CODATA 2022)

T = []
for e in ame:
    if e.get("beta_decay_type") != "B-" or e.get("beta_decay_energy_estimated") or e["beta_decay_energy_keV"] is None: continue
    if e["mass_excess_estimated"] or e["A"] < 2: continue
    Q = fr(e["beta_decay_energy_keV"]); U = fr(e["beta_decay_energy_unc_keV"])
    if Q <= 10: continue
    Z, N = e["Z"], e["N"]
    dau = idx.get((Z+1, N-1))
    if dau is None or dau["binding_energy_total_keV"] is None: continue
    B = fr(e["binding_energy_total_keV"]); dB = B - fr(dau["binding_energy_total_keV"])
    t = dict(A=e["A"], Z=Z, Q=Q, U=U, B=B, dB=dB)
    m = rows.get((Z, N)); d = rows.get((Z+1, N-1))
    if m and d:
        dBp = (fr(m["B_pred_MeV"]) - fr(d["B_pred_MeV"])) * 1000
        t["err_model"] = abs((QN - dBp - Q) / Q)
    T.append(t)

def band(a): 
    for n, lo, hi in BANDS:
        if lo <= a <= hi: return n
out = {"S_q0_assumed": S_Q0, "eps_me": float(EPS_ME), "eps_q0": float(EPS_Q0), "bands": {}}
# free neutron
fn = dict(Q_keV=float(QN), F1=float(QN_U/QN), amp_Qn=1.0, F2_me=float(EPS_ME), F2_q0=float(S_Q0*EPS_Q0))
out["bands"]["A=1 free n"] = fn
for n, lo, hi in BANDS[1:]:
    ts = [t for t in T if band(t["A"]) == n]
    if not ts: continue
    F1 = [t["U"]/t["Q"] for t in ts]; amp = [t["B"]/t["Q"] for t in ts]; ampn = [QN/t["Q"] for t in ts]
    req = [F("0.01")/a for a in amp]                         # binding accuracy needed for 1 % Q
    f2 = [S_Q0*EPS_Q0*a + EPS_ME*0 for a in amp]            # q0 sensitivity amplified by B/Q; m_e is common-mode
    f3 = [F("34.3e-3")*F(t["Z"])**F("1.39") / t["Q"] for t in ts] if False else [ (34.3e-3*float(t["Z"])**1.39)/float(t["Q"]) for t in ts]
    em = [t["err_model"] for t in ts if "err_model" in t]
    b = dict(N=len(ts), amp_B_over_Q_med=float(median(amp)), amp_Qn_over_Q_med=float(median(ampn)),
             amp_B_over_Q_p16=float(pct(amp,.16)), amp_B_over_Q_p84=float(pct(amp,.84)),
             F1_med=float(median(F1)), F1_p16=float(pct(F1,.16)), F1_p84=float(pct(F1,.84)),
             F1_below_1pct=sum(1 for x in F1 if x < F("0.01"))/len(F1), F1_below_0p1pct=sum(1 for x in F1 if x < F("0.001"))/len(F1),
             F2_q0_med=float(median(f2)), F2_me=float(EPS_ME), F3_e_binding_med=float(median(f3)),
             req_binding_for_1pct_med=float(median(req)), req_binding_for_1pct_p16=float(pct(req,.16)),
             N_model=len(em), model_err_med=float(median(em)) if em else None,
             irreducible_share_sq=(float(median(F1))/float(median(em)))**2 if em else None)
    out["bands"][n] = b
ts = T
em = [t["err_model"] for t in ts if "err_model" in t]
F1 = [t["U"]/t["Q"] for t in ts]
out["all"] = dict(N=len(ts), F1_med=float(median(F1)), F1_below_1pct=sum(1 for x in F1 if x<F("0.01"))/len(F1),
                  model_err_med=float(median(em)), N_model=len(em))
# assertions (preregistered expectations)
b = out["bands"]
checks = {
 "E1_F1_med_below_1pct_A_lt_151": all(b[k]["F1_med"] < 0.01 for k in ("2-16","17-56","57-150")),
 "E2_F2_much_smaller_than_F1": all(b[k]["F2_q0_med"] < 1e-3*b[k]["F1_med"] for k in b if k != "A=1 free n"),
 "E4_irreducible_share_lt_1e-3": all(b[k]["irreducible_share_sq"] < 1e-3 for k in b if k != "A=1 free n" and b[k]["irreducible_share_sq"] is not None),
}
out["checks"] = checks
wit = {"engine": "python", "computation": "beta-error-floor", "scriptFile": "beta_error_floor_probe.py",
       "scriptHash": hashlib.sha256(open(__file__, "rb").read()).hexdigest()[:12],
       "computedAt": datetime.datetime.now(datetime.timezone.utc).isoformat(),
       "q0Anchor": "proton",
       "description": "Irreducible error floor of beta-minus Q from AME2020 uncertainties and CODATA 2022 calibration inputs; model error uses AME Q_n so only binding enters. Measured values are scoring inputs only.",
       "assertions": [{"name": k, "passed": v} for k, v in checks.items()], "allPassed": all(checks.values()), "data": out}
json.dump(wit, open(os.path.join(HERE, "beta-error-floor.witness.json"), "w"), indent=1)
print(json.dumps(out, indent=1))
