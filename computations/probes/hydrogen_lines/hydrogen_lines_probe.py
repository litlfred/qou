"""Hydrogen Lyman/Balmer lines from the model Rydberg Form C value. See PREREGISTRATION.md.
Diagnostic only. Experimental values are the comparison column, never inputs."""
import json, sys
from fractions import Fraction as Fr  # exact rationals; no floating or arbitrary-precision arithmetic
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-rlqb)
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)

def nstr(x, d):
    # decimal rendering of an exact rational, d significant digits (display only)
    return _fmt(x, d)

def _fmt(x, d):
    if x == 0:
        return '0'
    sign = '-' if x < 0 else ''
    x = abs(x)
    e = 0
    while x >= 10: x /= 10; e += 1
    while x < 1: x *= 10; e -= 1
    digits = (x.numerator * 10**(d - 1)) // x.denominator
    t = str(digits)
    return sign + t[0] + '.' + t[1:] + 'e' + str(e)

class mp:
    nstr = staticmethod(nstr)

RY_MODEL = Fr("13.605693124")        # eV, ACCURACY.md Table 3.3a Form C (model)
RY_CODATA = Fr("13.605693123")       # eV, comparison only
HC_EV_NM = Fr("1239.841984")         # eV nm, unit conversion constant
MP_OVER_ME = Fr(_codata_value("proton-electron mass ratio"))    # calibration ratio
# Measured vacuum wavelengths (nm), comparison column
EXP = {("L", 2): Fr("121.5670"), ("L", 3): Fr("102.5722"), ("L", 4): Fr("97.2537"),
       ("B", 3): Fr("656.4696"), ("B", 4): Fr("486.2721"), ("B", 5): Fr("434.1692")}

def lam(n1, n2, reduced):
    mu = 1 / (1 + 1 / MP_OVER_ME) if reduced else Fr(1)
    return HC_EV_NM / (RY_MODEL * mu * (Fr(1) / n1**2 - Fr(1) / n2**2))

rows, ok, rels = [], True, {}
for (s, n2), e in EXP.items():
    n1 = 1 if s == "L" else 2
    a, b = lam(n1, n2, False), lam(n1, n2, True)
    rows.append({"series": s, "n2": n2, "lambda_inf_nm": mp.nstr(a, 12),
                 "lambda_reduced_nm": mp.nstr(b, 12), "exp_nm": mp.nstr(e, 10),
                 "rel_err_reduced": mp.nstr((b - e) / e, 4)})
    print(rows[-1])
    rels[(s, n2)] = (b - e) / e
ratio = (RY_MODEL - RY_CODATA) / RY_CODATA
print("Rydberg row relative error", mp.nstr(ratio, 4))
rel_h = rels[("B", 3)]
p3 = abs(rel_h) < Fr(1, 10**6)
print("prediction 3 (H-alpha within 1e-6):", p3)
json.dump(_WB.stamp_staleness_metadata(q0_stamped({"rows": rows, "rydberg_rel_err": mp.nstr(ratio, 4), "pred3_holds": bool(p3),
           "status": "diagnostic, scope (a), nothing wired"}, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"),
          open(sys.argv[1] if len(sys.argv) > 1 else "/tmp/hydrogen-lines.witness.json", "w"), indent=1)
