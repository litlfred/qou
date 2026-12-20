"""S1 check 3 of the preregistered V(2)^3 size probe (#14487): a proved bound on (1, q0].

Exact Sturm counts over Q[q] on (1, Q], Q = 111/100 > q0 (proton anchor, 1.10998...).
With rho = r_0/r_1 (exact, from s1-channel-ratios.result.json), h = q - 1, Delta w = ln rho, and
(rho-1)/rho <= ln rho <= rho - 1 for rho > 0, the probe proves on (1, Q]:
  rho > 1, rho' > 0, (rho-1)/rho >= (16/9) h^3, rho - 1 <= 4 h^3;
hence (16/9) h^3 <= Delta w <= 4 h^3 for every q in (1, Q].
"""
import json
from sympy import Poly, Rational, cancel, diff, fraction, sign, symbols, sympify, together

q = symbols('q')
d = json.load(open('s1-channel-ratios.result.json'))
rho = cancel(sympify(d['0'], locals={'q': q}) / sympify(d['1'], locals={'q': q}))
h = q - 1
Q = Rational(111, 100)


def positive_on(expr):
    """True iff expr > 0 on (1, Q]: no numerator/denominator root there (Sturm) and positive at Q."""
    n, dd = fraction(cancel(together(expr)))
    P, D = Poly(n, q), Poly(dd, q)
    inner = lambda F: F.count_roots(1, Q) - (1 if F.eval(1) == 0 else 0)
    return inner(P) == 0 and inner(D) == 0 and sign(n.subs(q, Q)) * sign(dd.subs(q, Q)) == 1


claims = {
    "rho > 1": positive_on(rho - 1),
    "rho increasing": positive_on(diff(rho, q)),
    "(rho-1)/rho >= (16/9) h^3": positive_on((rho - 1) / rho - Rational(16, 9) * h**3),
    "rho - 1 <= 4 h^3": positive_on(4 * h**3 - (rho - 1)),
}
assert all(claims.values()), claims
out = {"interval": "(1, 111/100]", "q0_inside": True, "claims": claims,
       "conclusion": "(16/9) h^3 <= Delta w(q) <= 4 h^3 on (1, 111/100]",
       "method": "exact Sturm root counts over QQ[q]; ln bounds (x-1)/x <= ln x <= x-1"}
json.dump(out, open('s1-bound.result.json', 'w'), indent=2)
print(json.dumps(out, indent=2))
