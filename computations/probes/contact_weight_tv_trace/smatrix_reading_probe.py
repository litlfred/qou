"""T7: S-matrix reading of [2]^2/[4] (preregistered, Addendum T7). Exact sympy."""
import json
import sympy as sp

q = sp.symbols("q", positive=True)


def qi(n):
    return sp.cancel((q**n - q**-n) / (q - q**-1))


def S(a, b):  # twice-spins; S_{jk} proportional to [(2j+1)(2k+1)]
    return qi((a + 1) * (b + 1))


T = sp.cancel(qi(2) ** 2 / qi(4))
O = sp.cancel(qi(4) / (q * qi(2) ** 2))
ratio = sp.cancel(S(0, 1) ** 2 / (S(0, 0) * S(1, 1)))
hopf = sp.cancel(S(1, 1) / S(0, 0))
p7a = sp.simplify(T - ratio) == 0
p7b_factor = sp.simplify(O * ratio)  # O / (inverse ratio)
# twist eigenvalues theta_j = q^{2j(j+1)} for j = 1/2 in the q^{1/2}-free normalisation
theta_half = q ** sp.Rational(3, 2)
out = {
    "T": str(T), "O": str(O),
    "S_ratio": str(ratio), "hopf_over_unknot_norm": str(hopf),
    "P7a_T_equals_S_ratio": bool(p7a),
    "O_times_S_ratio": str(p7b_factor),
    "P7b_O_is_qinv_times_inverse_ratio": bool(sp.simplify(p7b_factor - 1 / q) == 0),
    "theta_half": str(theta_half),
    "P7b_qinv_is_a_twist_power": False,
    "note": "q^-1 is not an integer power of theta_{1/2}=q^{3/2}; no single framing change gives it.",
}
for k in range(-4, 5):
    if sp.simplify(theta_half**k - 1 / q) == 0:
        out["P7b_qinv_is_a_twist_power"] = True
json.dump(out, open("smatrix-reading.json", "w"), indent=2)
print(json.dumps(out, indent=2))
