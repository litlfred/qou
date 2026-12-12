"""Hydrogen Lyman/Balmer lines from the model Rydberg Form C value. See PREREGISTRATION.md.
Diagnostic only. Experimental values are the comparison column, never inputs."""
import json, sys
from mpmath import mp, mpf
with mp.workdps(50):  # scoped precision, no global mp.dps assignment

    RY_MODEL = mpf("13.605693124")        # eV, ACCURACY.md Table 3.3a Form C (model)
    RY_CODATA = mpf("13.605693123")       # eV, comparison only
    HC_EV_NM = mpf("1239.841984")         # eV nm, unit conversion constant
    MP_OVER_ME = mpf("1836.152673426")    # calibration ratio
    # Measured vacuum wavelengths (nm), comparison column
    EXP = {("L", 2): mpf("121.5670"), ("L", 3): mpf("102.5722"), ("L", 4): mpf("97.2537"),
           ("B", 3): mpf("656.4696"), ("B", 4): mpf("486.2721"), ("B", 5): mpf("434.1692")}

    def lam(n1, n2, reduced):
        mu = 1 / (1 + 1 / MP_OVER_ME) if reduced else mpf(1)
        return HC_EV_NM / (RY_MODEL * mu * (mpf(1) / n1**2 - mpf(1) / n2**2))

    rows, ok = [], True
    for (s, n2), e in EXP.items():
        n1 = 1 if s == "L" else 2
        a, b = lam(n1, n2, False), lam(n1, n2, True)
        rows.append({"series": s, "n2": n2, "lambda_inf_nm": mp.nstr(a, 12),
                     "lambda_reduced_nm": mp.nstr(b, 12), "exp_nm": mp.nstr(e, 10),
                     "rel_err_reduced": mp.nstr((b - e) / e, 4)})
        print(rows[-1])
    ratio = (RY_MODEL - RY_CODATA) / RY_CODATA
    print("Rydberg row relative error", mp.nstr(ratio, 4))
    h = [r for r in rows if r["series"] == "B" and r["n2"] == 3][0]
    p3 = abs(mpf(h["rel_err_reduced"])) < mpf("1e-6")
    print("prediction 3 (H-alpha within 1e-6):", p3)
    json.dump({"rows": rows, "rydberg_rel_err": mp.nstr(ratio, 4), "pred3_holds": bool(p3),
               "status": "diagnostic, scope (a), nothing wired"},
              open(sys.argv[1] if len(sys.argv) > 1 else "/tmp/hydrogen-lines.witness.json", "w"), indent=1)
