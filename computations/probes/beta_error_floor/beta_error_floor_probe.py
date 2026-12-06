"""Irreducible error floor of beta-minus Q. Preregistration beside this file. Exact Fractions."""
import json, os, sys, hashlib, datetime
from fractions import Fraction as F
from mpmath import mpf, nstr
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json

set_compute_dps()

def median(xs):
    s = sorted(xs); n = len(s)
    return s[n//2] if n % 2 else (s[n//2-1] + s[n//2]) / 2

def ns(x, d=8):
    """Exact Fraction -> decimal string (display/serialisation only)."""
    x = F(x)
    return nstr(mpf(x.numerator) / mpf(x.denominator), d)
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))

def fr(x): return F(str(x))
def pct(xs, p):
    s = sorted(xs); i = (len(s)-1)*p
    lo = i.numerator // i.denominator; hi = min(lo+1, len(s)-1)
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
out = {"S_q0_assumed": S_Q0, "eps_me": ns(EPS_ME), "eps_q0": ns(EPS_Q0), "bands": {}}
# free neutron
fn = dict(Q_keV=ns(QN), F1=ns(QN_U/QN), amp_Qn="1", F2_me=ns(EPS_ME), F2_q0=ns(S_Q0*EPS_Q0))
out["bands"]["A=1 free n"] = fn
for n, lo, hi in BANDS[1:]:
    ts = [t for t in T if band(t["A"]) == n]
    if not ts: continue
    F1 = [t["U"]/t["Q"] for t in ts]; amp = [t["B"]/t["Q"] for t in ts]; ampn = [QN/t["Q"] for t in ts]
    req = [F("0.01")/a for a in amp]                         # binding accuracy needed for 1 % Q
    f2 = [S_Q0*EPS_Q0*a for a in amp]                       # q0 sensitivity amplified by B/Q; m_e is common-mode
    # Thomas-Fermi electron-binding difference 34.3 Z^1.39 eV (keV units); irrational power in mpmath, rationalised for display
    f3 = [F(str(nstr(mpf("34.3e-3") * mpf(t["Z"])**mpf("1.39"), 30))) / t["Q"] for t in ts]
    em = [t["err_model"] for t in ts if "err_model" in t]
    mF1, mem = median(F1), (median(em) if em else None)
    b = dict(N=len(ts), amp_B_over_Q_med=ns(median(amp)), amp_Qn_over_Q_med=ns(median(ampn)),
             amp_B_over_Q_p16=ns(pct(amp, F(16, 100))), amp_B_over_Q_p84=ns(pct(amp, F(84, 100))),
             F1_med=ns(mF1), F1_p16=ns(pct(F1, F(16, 100))), F1_p84=ns(pct(F1, F(84, 100))),
             F1_below_1pct=ns(F(sum(1 for x in F1 if x < F("0.01")), len(F1))), F1_below_0p1pct=ns(F(sum(1 for x in F1 if x < F("0.001")), len(F1))),
             F2_q0_med=ns(median(f2)), F2_me=ns(EPS_ME), F3_e_binding_med=ns(median(f3)),
             req_binding_for_1pct_med=ns(median(req)), req_binding_for_1pct_p16=ns(pct(req, F(16, 100))),
             N_model=len(em), model_err_med=ns(mem) if em else None,
             irreducible_share_sq=ns((mF1/mem)**2) if em else None)
    out["bands"][n] = b
ts = T
em = [t["err_model"] for t in ts if "err_model" in t]
F1 = [t["U"]/t["Q"] for t in ts]
out["all"] = dict(N=len(ts), F1_med=ns(median(F1)), F1_below_1pct=ns(F(sum(1 for x in F1 if x < F("0.01")), len(F1))),
                  model_err_med=ns(median(em)), N_model=len(em))
# assertions (preregistered expectations)
b = out["bands"]
checks = {
 "E1_F1_med_below_1pct_A_lt_151": all(mpf(b[k]["F1_med"]) < mpf("0.01") for k in ("2-16","17-56","57-150")),
 "E2_F2_much_smaller_than_F1": all(mpf(b[k]["F2_q0_med"]) < mpf("1e-3")*mpf(b[k]["F1_med"]) for k in b if k != "A=1 free n"),
 "E4_irreducible_share_lt_1e-3": all(mpf(b[k]["irreducible_share_sq"]) < mpf("1e-3") for k in b if k != "A=1 free n" and b[k]["irreducible_share_sq"] is not None),
}
out["checks"] = checks
wit = {"engine": "python", "computation": "beta-error-floor", "scriptFile": "beta_error_floor_probe.py",
       "scriptHash": hashlib.sha256(open(__file__, "rb").read()).hexdigest()[:12],
       "computedAt": datetime.datetime.now(datetime.timezone.utc).isoformat(),
       "q0Anchor": "proton",
       "description": "Irreducible error floor of beta-minus Q from AME2020 uncertainties and CODATA 2022 calibration inputs; model error uses AME Q_n so only binding enters. Measured values are scoring inputs only.",
       "assertions": [{"name": k, "passed": v} for k, v in checks.items()], "allPassed": all(checks.values()), "data": out}
atomic_write_json(os.path.join(HERE, "beta-error-floor.witness.json"), wit, indent=1)
print("checks:", checks)
