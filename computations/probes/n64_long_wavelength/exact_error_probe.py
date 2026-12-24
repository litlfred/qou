"""T7/T8 probe (PREREGISTRATION-2.md). Exact sympy; no floats.
Run: python3 -I exact_error_probe.py
"""
import json
import sympy as sp

q, u = sp.symbols("q u")
h2 = sp.expand((q - 1 / q) ** 2)


def coeff(c, k):
    return sp.Rational(c, k) * sp.binomial(c + k - 1, 2 * k - 1)


res = {"T7b": [], "T8": {}}
ok = True
for c in range(1, 21):
    cs = [coeff(c, k) for k in range(1, c + 1)]
    integer = all(x.is_integer for x in cs)
    poly = sum(cs[k - 1] * u**k for k in range(1, c + 1))
    match = sp.simplify(sp.expand(poly.subs(u, h2)) - sp.expand((q**c - q**-c) ** 2)) == 0
    lead_ok = 12 * cs[1] == c**2 * (c**2 - 1) if c >= 2 else True
    ok &= integer and match and lead_ok
    res["T7b"].append({"c": c, "coeffs": [int(x) for x in cs], "integer": integer,
                       "matches": bool(match), "u2_coeff_is_c2(c2-1)/12": bool(lead_ok)})
res["T7b_all"] = bool(ok)

# T8: zeros of q^(2c) - q^(-2c) on |q| = 1, q = exp(i*pi/N): c with 4c = 0 mod 2N  (q^(4c)=1)
for N in (2, 3, 4, 6, 12):
    zeros = [c for c in range(-2 * N, 2 * N + 1) if (4 * c) % (2 * N) == 0]
    res["T8"][f"q=exp(i pi/{N})"] = zeros
print(json.dumps(res, indent=1))
