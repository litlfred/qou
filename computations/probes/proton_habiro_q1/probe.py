"""Habiro q=1 weight-0 constants of 4_1 vs the proton's 12. Exact sympy. See PREREGISTRATION.md."""
import json
import sympy as sp

t = sp.symbols('t')  # t = q - 1
q = 1 + t
ORDER = 5
# (a) S(q) = sum_n prod_{j<=n} (1-q^j)(1-q^-j); term n is O(t^{2n}), so n <= 3 is exact to t^5
S = sum(sp.prod([(1 - q**j) * (1 - q**-j) for j in range(1, n + 1)]) for n in range(0, 4))
Sser = sp.series(S, t, 0, ORDER + 1).removeO()
a = [sp.nsimplify(Sser.coeff(t, k)) for k in range(1, 5)]

# (b) cited symmetrised series (GSWZ 2412.04241 eq (2)), times sqrt(-3)
P = 1 - t**2 / 27 + t**3 / 27 - 4 * t**4 / 243 - t**5 / 243
L = sp.series(sp.log(P), t, 0, ORDER + 1).removeO()
b = [sp.Rational(L.coeff(t, k)) for k in range(2, 6)]
# cross-check order 2 from the unsymmetrised coefficients (GSWZ eq (1)), h = log q = t + O(t^2)
r = sp.sqrt(-3)
b1 = sp.Rational(11, 72) / r
b2 = sp.Rational(697, 2) / (72 * r) ** 2
check2 = sp.simplify(2 * b2 - b1**2 - sp.Rational(-1, 27)) == 0

c = [6 * x for x in b]
cands = {'a_S_coeffs': a, 'b_logPhiPhi_coeffs': b, 'c_6_times_b': c}
hits = [(k, str(v)) for k, vs in cands.items() for v in vs if v in (12, -12)]
out = {k: [str(v) for v in vs] for k, vs in cands.items()}
out.update({'order2_crosscheck': bool(check2), 'trials': 12, 'hits': hits, 'pass': bool(hits)})
json.dump(out, open('result.json', 'w'), indent=1)
print(json.dumps(out, indent=1))
