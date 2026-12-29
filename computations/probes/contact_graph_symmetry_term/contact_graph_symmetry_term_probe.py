"""Contact-graph symmetry term: run the preregistered test (see PREREGISTRATION.md).

Exact closed form first, one numerical cut at the end:
  coefficient on T(T+1) = g*k/(A-1),  g = kappa = 2*alpha*ln(q0),
  a_pred (on (N-Z)^2/A, A >> 1) = g*k/4 = (k/2)*alpha*ln(q0).
"""
import json, pathlib
import sympy as sp
from qou_substrate.constants import Q_50_DIGIT_STR  # proton pin (default)

# Labelled inputs: each is a choice or an empirical value, not derived here.
INPUTS = {
    "q0": sp.Rational(Q_50_DIGIT_STR),        # substrate modulus, proton pin
    "alpha_MeV": sp.Rational("3.744"),        # log-law scale 8G*m_e, as recorded in the twist audits
    "k": 12,                                  # contact-graph degree (FCC placement)
    "a_compare_MeV": sp.Integer(23),          # classical SEMF symmetry coefficient, cited
}
q0, alpha, k, a_cmp = (INPUTS[x] for x in ("q0", "alpha_MeV", "k", "a_compare_MeV"))

kappa = 2 * alpha * sp.log(q0)                # exact symbolic
a_pred = sp.Rational(k, 4) * kappa            # exact symbolic
cut = lambda e: sp.N(e, 15)                   # the one numerical cut
passed = bool(a_cmp / 2 <= a_pred) and bool(a_pred <= 2 * a_cmp)
out = {
    "q0": str(sp.N(q0, 30)), "kappa_MeV": str(cut(kappa)), "k": k,
    "a_pred_closed_form": "(k/2)*alpha*ln(q0)", "a_pred_MeV": str(cut(a_pred)),
    "a_compare_MeV": "23 (SEMF, cited)", "short_by_factor": str(sp.N(a_cmp / a_pred, 6)),
    "pass": passed,
    "rows": [{"A": A, "coeff_TT1_MeV": str(cut(kappa * k / (A - 1)))} for A in (16, 56, 120, 208)],
    "verdict": "PASS" if passed else "scope-(a) negative: these inputs, alone, do not give the size",
}
print(json.dumps(out, indent=1))
(pathlib.Path(__file__).parent / "result.json").write_text(json.dumps(out, indent=1) + "\n")
