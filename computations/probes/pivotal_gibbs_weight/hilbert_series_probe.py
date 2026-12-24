#!/usr/bin/env python3
"""H_q(t) = sum_n [n+1]_q t^n (graded character of Sym(V_1/2)) at t=-o vs classical (1+o)^-2.
Scope (a): exact sympy identities + one 30-digit numeric comparison at the proton pin string."""
import json, sympy as sp
q, t = sp.symbols("q t", positive=True)
o = (q**2-1)/(q**2+1); h = q-1/q
br = lambda n: sp.simplify((q**n-q**-n)/(q-1/q))
# series check to order 8
H = 1/((1-q*t)*(1-t/q))
ser = sp.series(H, t, 0, 9).removeO()
ok_series = all(sp.simplify(ser.coeff(t, n) - br(n+1)) == 0 for n in range(9))
Hm = sp.simplify(H.subs(t, -o))
res = {
 "series_coeffs_equal_[n+1]_q_(n<=8)": ok_series,
 "H_q(t)=1/(1-[2]t+t^2)": sp.simplify(H - 1/(1-(q+1/q)*t+t**2)) == 0,
 "[2]*o == h": sp.simplify((q+1/q)*o - h) == 0,
 "H_q(-o)=1/(1+h+o^2)": sp.simplify(Hm - 1/(1+h+o**2)) == 0,
 "(1+o)^2-(1+h+o^2) = 2o-h = -(q-1)^3(q+1)/(q(q^2+1))": sp.simplify(2*o-h + (q-1)**3*(q+1)/(q*(q**2+1))) == 0,
 "o = p+ - p- (Gibbs polarisation)": sp.simplify(o - (q/(q+1/q) - (1/q)/(q+1/q))) == 0,
}
qq = sp.Rational("1.1099785827513808076")
num = {"q": str(qq), "o": str(sp.N(o.subs(q, qq), 20)), "h": str(sp.N(h.subs(q, qq), 20)),
       "H_q(-o)": str(sp.N(Hm.subs(q, qq), 20)),
       "(1+o)^-2": str(sp.N(((1+o)**-2).subs(q, qq), 20)),
       "rel_diff_Hq_over_classical_minus_1": str(sp.N((Hm*(1+o)**2).subs(q, qq) - 1, 6))}
res["numeric_at_proton_pin"] = num
print(json.dumps(res, indent=1))
open(__file__.replace(".py", ".out.json"), "w").write(json.dumps(res, indent=1))
