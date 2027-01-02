"""Exact sympy membership test for R = Z[q, q^-1][S^-1] (S: integer polynomials with leading coefficient +-1).

See PREREGISTRATION.md. Scope (b) no-go for the bulk edge share 1/2; nothing wired, no measured value.
Criterion (Gauss lemma): write v = N/D with N, D in Z[q], gcd over Q[q] equal to 1 and no common integer content.
Then v is in R iff content(D) = 1 and the leading coefficient of D is +-1.
"""
import os, json

def _gcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped, WitnessBuilder as _WB  # noqa: E402,F401
import sympy as sp

H = os.path.dirname(os.path.abspath(__file__))
q = sp.symbols("q")


def normal_form(v):
    v = sp.cancel(sp.together(v))
    n, d = sp.fraction(v)
    N, D = sp.Poly(n, q, domain="QQ"), sp.Poly(d, q, domain="QQ")
    # clear rational denominators
    L = sp.ilcm(*[sp.Rational(c).q for c in N.coeffs() + D.coeffs()])
    N, D = (N * L).set_domain("ZZ"), (D * L).set_domain("ZZ")
    g = _gcd(int(N.content()), int(D.content()))
    N, D = N.quo_ground(g), D.quo_ground(g)
    if D.LC() < 0:
        N, D = -N, -D
    return N, D


def in_R(v):
    N, D = normal_form(v)
    return int(D.content()) == 1 and abs(int(D.LC())) == 1, str(N.as_expr()), str(D.as_expr())


dl = q + 1 / q                     # [2]_q
q3 = q**2 + 1 + q**-2              # [3]_q
zD = q**3 / (q**2 + 1)
tau_e = 1 / dl
cands = {
    # built from trace values and quantum integers only (prediction: in R)
    "z_D": zD,
    "tau_e = 1/[2]": tau_e,
    "z_D^2": zD**2,
    "q^2/(1+q^2) (H_2 idempotent weight)": q**2 / (1 + q**2),
    "1/(1+q^2) (H_2 idempotent weight)": 1 / (1 + q**2),
    "[2]/[3] * z_D": dl / q3 * zD,
    "ptr(sigma) = q*[2] - 1": q * dl - 1,
    "z_D / tau_e": zD / tau_e,
    "z_D(q) * z_D(1/q)": zD * zD.subs(q, 1 / q),
    "1/(q - 1/q)": 1 / (q - 1 / q),
    # carrying an explicit classical count (prediction: not in R)
    "(z_D + z_D^2)/2 (12539 G2 level average)": (zD + zD**2) / 2,
    "(1 + 2 z_D + 2 z_D^2)/5 (TL_3 Hilbert-weighted levels)": (1 + 2 * zD + 2 * zD**2) / 5,
    "min(1, 2/t) at t = 3 (Stokes walk)": sp.Rational(2, 3),
    "1/2 (bulk share)": sp.Rational(1, 2),
    "z_D - 1/2 (the jump)": zD - sp.Rational(1, 2),
}
pred_in = {k: not any(s in k for s in ("/2 (", "/5", "2/t", "bulk share", "jump")) for k in cands}
out = {"criterion": "v = N/D reduced over Z[q]; in R iff content(D) = 1 and |LC(D)| = 1", "candidates": {}}
ok = True
for k, v in cands.items():
    r, N, D = in_R(v)
    out["candidates"][k] = {"in_R": r, "N": N, "D": D, "predicted_in_R": pred_in[k]}
    ok &= (r == pred_in[k])
# stop rule: a trace-only candidate identically equal to 1/2
out["stop_rule_triggered"] = any(pred_in[k] and sp.simplify(v - sp.Rational(1, 2)) == 0 for k, v in cands.items())
# jump factorisation (exact)
out["jump_factor"] = str(sp.factor(zD - sp.Rational(1, 2)))
out["all_predictions_hold"] = ok
assert ok and not out["stop_rule_triggered"]
print(json.dumps(out, indent=1, default=_mpfj))
_awj(os.path.join(H, "integrality-nogo.witness.json"), _WB.stamp_staleness_metadata(q0_stamped(out, "independent", 'exact sympy membership test in Z[q, q^-1][S^-1]; q stays a symbol and no pin is read'), script_path=__file__, engine="sympy", q0_anchor=False), indent=1)
