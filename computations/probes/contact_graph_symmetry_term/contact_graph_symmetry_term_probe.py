"""Contact-graph symmetry term: run the preregistered test (see PREREGISTRATION.md).

a_pred = g*k/4 with g = kappa = 2*alpha*ln(q0) (inputs, not derived), k = 12.
Exact for finite A: coefficient on T(T+1) is g*k/(A-1).
"""
import json, pathlib
from mpmath import mp, mpf, log
mp.dps = 70
from qou_substrate.constants import Q_50_DIGIT_STR  # proton pin (default)

q0 = mpf(Q_50_DIGIT_STR)
alpha = mpf("3.744")          # corpus log-law scale 8G*m_e, MeV (as recorded in the twist audits)
kappa = 2 * alpha * log(q0)
k = 12
a_pred = kappa * k / 4
a_cmp = mpf(23)
ratio = a_cmp / a_pred
passed = a_cmp / 2 <= a_pred <= 2 * a_cmp
rows = [{"A": A, "coeff_TT1_MeV": mp.nstr(kappa * k / (A - 1), 15)} for A in (16, 56, 120, 208)]
out = {
    "q0": mp.nstr(q0, 30), "kappa_MeV": mp.nstr(kappa, 15), "k": k,
    "a_pred_MeV": mp.nstr(a_pred, 15), "a_compare_MeV": "23 (SEMF, cited)",
    "short_by_factor": mp.nstr(ratio, 6), "pass": passed, "rows": rows,
    "verdict": "PASS" if passed else "scope-(a) negative: these inputs, alone, do not give the size",
}
print(json.dumps(out, indent=1))
(pathlib.Path(__file__).parent / "result.json").write_text(json.dumps(out, indent=1) + "\n")
