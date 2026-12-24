import sympy as sp
q, lam = sp.symbols('q lam', positive=True)
o = (q**2-1)/(q**2+1); h = q-1/q; b2 = q+1/q
Hq = 1/(1+h+o**2)
r = {}
r['H1a'] = sp.simplify(Hq - 1/((1+q*o)*(1+o/q))) == 0
t = sp.symbols('t')
ser = sum([sp.simplify((q**n-q**-n)/(q-1/q)) * t**(n-1) for n in range(1, 8)])  # [n]_q t^(n-1)
gen = sp.series(1/(1-b2*t+t**2), t, 0, 7).removeO()
r['H1b'] = sp.simplify(sp.expand(ser - gen)) == 0
r['H2a'] = sp.simplify((1+o)**2 - (1+h+o**2) - (2*o-h)) == 0 and sp.simplify(2*o-h + h*(b2-2)/b2) == 0
Lq = sp.log(Hq.subs(q, sp.exp(lam))); Lc = sp.log((1+o)**-2).subs(q, sp.exp(lam))
s1 = sp.series(Lq, lam, 0, 4).removeO(); s2 = sp.series(Lc, lam, 0, 4).removeO()
print('ln H_q  =', s1); print('ln(1+o)^-2 =', s2)
r['H2b_linear_coeff_same_-2'] = s1.coeff(lam,1) == -2 and s2.coeff(lam,1) == -2
# PREREGISTERED PREDICTION WAS WRONG: I predicted the lambda^2 coefficients differ; the exact run shows they agree and the first difference is lambda^3 (-1 vs 0).
r['H2c_PREREG_FAILED_quad_agree_cubic_differs'] = s1.coeff(lam,2) == s2.coeff(lam,2) and s1.coeff(lam,3) != s2.coeff(lam,3)
oo = lambda x:(x**2-1)/(x**2+1); r_ = sp.symbols('r', positive=True)
F = lambda a,b:(a+b)/(1+a*b)
g = lambda x: (1+oo(x))/(1-oo(x))
r['H3_grouplike_(1+o)/(1-o)'] = sp.simplify(g(q*r_) - g(q)*g(r_)) == 0
r['H3_decoy_(1+o)_not_grouplike'] = sp.simplify((1+oo(q*r_)) - (1+oo(q))*(1+oo(r_))) != 0
bar = lambda f: f.subs(q, 1/q)
r['H4_not_bar_even'] = sp.simplify(bar(Hq)-Hq) != 0
Hm = 1/(1+(-h)+o**2)  # H_q with o -> -o (h->-h) = bar image
r['H4_LR_bar_even'] = sp.simplify(bar(Hq*bar(Hq)) - Hq*bar(Hq)) == 0
for k,v in r.items(): print(k, 'PASS' if v else 'FAIL')
print('REPORT ONLY (not scored, no target) at q0=1.1099785827513808: H_q =', sp.N(Hq.subs(q, sp.Rational('1.1099785827513808')),12), ' (1+o)^-2 =', sp.N(((1+o)**-2).subs(q, sp.Rational('1.1099785827513808')),12))
assert all(r.values())
