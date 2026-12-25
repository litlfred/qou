"""Colour-coupling check of the four Weinberg-period candidates.

Preregistration: PREREGISTRATION_weinberg_period_colour_consistency.md.
t_c = (alpha_U^-1 - alpha_s^-1)/7 under premise P-col (alpha_3 meets alpha_U at the
same M_U, b3 = -7). Inputs are copied from PR 13905 (witness data.meta.arms and its
audit doc); nothing is chosen here. Exact, no floats: inputs are rationals, ln and pi stay
symbolic (sympy); sp.N(x, 60) is used only to order and to print.
"""
import json
import os
import sympy as sp
from mpmath import mp
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)

ALPHA_U_INV = {"kashaev": sp.Rational("42.276"), "t_ew": sp.Rational("41.765")}
ALPHA_S = {
    "bare|2loop_lambertw|continuous": "0.114914537007",
    "bare|2loop_lambertw|cks2": "0.115019987613",
    "bare|pdg2loop_lambertw|cks2": "0.115815813448",
    "bare|4loop_rundec|cks3": "0.117192571019",
    "bare|2loop_4loop_midpoint": "0.116504192233",
    "dressed|2loop_lambertw|continuous": "0.116164379908",
    "dressed|2loop_lambertw|cks2": "0.116275052828",
    "dressed|pdg2loop_lambertw|cks2": "0.117300216495",
    "dressed|4loop_rundec|cks3": "0.118594800979",
    "dressed|2loop_4loop_midpoint": "0.117947508737",
}


def nstr(x, k):
    """Print only: k significant digits of the exact value x (sp.N at 60 digits)."""
    return mp.nstr(mp.mpf(str(sp.N(x, 60)), prec=230), k)


def le(a, b):
    """a <= b: exact for rationals, else ordered by sp.N at 60 digits."""
    d = b - a
    return bool(d >= 0) if d.is_Rational else bool(sp.N(d, 60) >= 0)


def q0():
    try:
        from qou_substrate.constants import Q_50_DIGIT_STR
        return sp.Rational(Q_50_DIGIT_STR), "qou_substrate.Q_50_DIGIT_STR (proton)"
    except Exception:
        # proton pin, 50 digits, as recorded in the predecessor probe of this thread
        return sp.Rational("1.1099785827513808"), "proton pin literal (qou_substrate unavailable)"


def main():
    q, qsrc = q0()
    h = q - 1 / q
    s = q + 1 / q
    cands = {
        "S_sweedler_4hop": 4 * sp.log(1 / (q**2 - 1)) / (2 * sp.pi),
        "G_genus": sp.Integer(4),
        "F_two_sq": 4 + h**2,
        "Q_quantum_four": s * (2 + h**2),
    }
    rows = []
    tcs = []
    for ua, uinv in ALPHA_U_INV.items():
        for sa, a in ALPHA_S.items():
            tc = (uinv - 1 / sp.Rational(a)) / 7
            tcs.append(tc)
            rows.append({"alpha_U": ua, "alpha_s": sa, "t_c": nstr(tc, 12),
                         "gap_pct": {k: nstr(100 * (v - tc) / tc, 6) for k, v in cands.items()}})
    lo, hi = min(tcs), max(tcs)  # exact rationals
    verdict = {k: ("inside envelope" if le(lo, v) and le(v, hi) else "outside envelope (scope-a negative under P-col)")
               for k, v in cands.items()}
    implied = {ua: {k: nstr(1 / (uinv - 7 * v), 8) for k, v in cands.items()}
               for ua, uinv in ALPHA_U_INV.items()}
    out = {
        "premise": "P-col: alpha_3 meets alpha_U at the same M_U, b3 = -7; not derived",
        "q0_source": qsrc,
        "candidates_t": {k: nstr(v, 12) for k, v in cands.items()},
        "t_c_envelope": [nstr(lo, 12), nstr(hi, 12)],
        "verdict": verdict,
        "alpha_s_implied_by_candidate": implied,
        "rows": rows,
        "selected": None,
        "wired": False,
    }
    path = os.path.join(os.path.dirname(__file__), "weinberg_period_colour_consistency_probe.out.json")
    with open(path, "w") as f:
        json.dump(out, f, indent=1, default=_mpf_strict_json_default)
    print(json.dumps({k: out[k] for k in ("candidates_t", "t_c_envelope", "verdict", "alpha_s_implied_by_candidate")}, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
