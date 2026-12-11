"""Exact (sympy) probe for the preregistered tests in PREREGISTRATION.md. No floats, no measured data."""
import sympy as sp
from sympy import Rational as R

q, t, lam = sp.symbols('q t lambda')
two = q + 1/q
h = q - 1/q
o = (q**2 - 1)/(q**2 + 1)
def qn(n, s=q): return sp.cancel(sum(s**(n-1-2*k) for k in range(n)))
res = []
def chk(name, cond):
    res.append((name, bool(cond))); print(("PASS " if cond else "FAIL ") + name)

NN = 21
# P1.1 Fock: sum t^n [n+1] = 1/((1-tq)(1-t/q))
ser = sp.series(1/((1-t*q)*(1-t/q)), t, 0, NN).removeO()
chk("P1.1 Fock product = sum [n+1] t^n, n<=20", all(sp.simplify(ser.coeff(t, n) - qn(n+1)) == 0 for n in range(NN)))
# P1.2 Koszul
chk("P1.2 Z_F(-t) Z_B(t) = 1", sp.simplify((1 - two*t + t**2)*(1/((1-t*q)*(1-t/q))) - 1) == 0)
# P1.3 transfer matrix
M = sp.Matrix([[two, -1], [1, 0]])
chk("P1.3 char poly x^2-[2]x+1", sp.simplify(M.charpoly(sp.Symbol('x')).as_expr() - (sp.Symbol('x')**2 - two*sp.Symbol('x') + 1)) == 0)
Minv = (sp.eye(2) - t*M).inv()
# generating vector (d_n, d_{n-1}) = M^n (1,0); sum t^n M^n applied
v = sp.simplify(Minv*sp.Matrix([1, 0]))
chk("P1.3 first row of (1-tM)^-1 e1 = 1/(1-[2]t+t^2)", sp.simplify(v[0] - 1/(1 - two*t + t**2)) == 0)
# P1.4 Gibbs vs Fock
pp = q**2/(q**2+1); pm = 1/(q**2+1)
chk("P1.4 (1/2)/p+ = 1/(1+o)", sp.simplify(R(1,2)/pp - 1/(1+o)) == 0)
chk("P1.4 (1/2)/p- = 1/(1-o)", sp.simplify(R(1,2)/pm - 1/(1-o)) == 0)
tp = -o/q; tm = o*q   # t w_+ = -o ; t w_- = +o
chk("P1.4 up mode: 1-tp*q = 1+o", sp.simplify(1 - tp*q - (1+o)) == 0)
chk("P1.4 down mode: 1-tm/q = 1-o", sp.simplify(1 - tm/q - (1-o)) == 0)
chk("P1.4 tp - tm = -h", sp.simplify(tp - tm + h) == 0)
# P1.5 convergence: q*o<1  <=>  q^3-q^2-q-1<0
chk("P1.5 1 - q o has numerator -(q^3-q^2-q-1)/(q^2+1)", sp.simplify((1 - q*o) + (q**3 - q**2 - q - 1)/(q**2+1)) == 0)
f = q**3 - q**2 - q - 1
chk("P1.5 f(1)<0<f(2)", f.subs(q, 1) < 0 < f.subs(q, 2))
# P1.6 ln expansions in lambda, q=e^lambda
sub = {q: sp.exp(lam)}
Hq = 1/(1 + h + o**2); Hs = 1/(1 + h*o - o**2); Hg = (1+o)**-2
def lnser(E, k=5): return sp.series(sp.log(E.subs(sub)), lam, 0, k).removeO()
for nm, E in (("Hq", Hq), ("Hsigma", Hs), ("(1+o)^-2", Hg), ("D2 1/(1-o^2)", 1/(1-o**2))):
    print(nm, "ln series:", sp.simplify(lnser(E)))
dq, ds, dg = [sp.expand(lnser(E)) for E in (Hq, Hs, Hg)]
chk("P1.6 ln Hq and ln(1+o)^-2 agree through lambda^2, differ at lambda^3", sp.expand(dq-dg).coeff(lam,1)==0 and sp.expand(dq-dg).coeff(lam,2)==0 and sp.expand(dq-dg).coeff(lam,3)!=0)
# S2.1
chk("S2.1 value at o=0 is 1 for all (h=o=0 at q=1)", all(sp.simplify(E.subs(q, 1)) == 1 for E in (Hq, Hs, Hg)))
# S2.2 bar parity at evaluation
bar = lambda E: sp.simplify(E.subs(q, 1/q))
chk("S2.2 H_sigma bar-even pointwise", sp.simplify(bar(Hs) - Hs) == 0)
chk("S2.2 H_q not bar-even", sp.simplify(bar(Hq) - Hq) != 0)
chk("S2.2 (1+o)^-2 not bar-even", sp.simplify(bar(Hg) - Hg) != 0)
chk("S2.2 H_sigma bar image = right image => no handedness (left twin = itself)", sp.simplify(bar(Hs) - Hs) == 0)
# S2.3 not a function of o
neg = lambda E: sp.simplify(E.subs(q, -q))
chk("S2.3 o(-q)=o(q)", sp.simplify(neg(o) - o) == 0)
chk("S2.3 H_sigma(-q) != H_sigma(q)", sp.simplify(neg(Hs) - Hs) != 0)
chk("S2.3 (1+o)^-2 is a function of o (even under q->-q)", sp.simplify(neg(Hg) - Hg) == 0)
# S2.4 first order
chk("S2.4 H_sigma denominator - 1 = h^2([2]-1)/[2]^2", sp.simplify((h*o - o**2) - h**2*(two-1)/two**2) == 0)
chk("S2.4 lambda coeff of ln: Hq -2, (1+o)^-2 -2, H_sigma 0",
    (dq.coeff(lam, 1), dg.coeff(lam, 1), ds.coeff(lam, 1)) == (-2, -2, 0))
print("   lambda^2 coeffs Hq, (1+o)^-2, Hsigma:", dq.coeff(lam,2), dg.coeff(lam,2), ds.coeff(lam,2))
# S2.5 q=1 formal limit
chk("S2.5 sigma eigenvalues at q=1: (1,-1); series 1/(1-t^2)", sp.simplify(((1/((1-t*q)*(1+t/q))).subs(q, 1)) - 1/(1-t**2)) == 0)
# S2.6 sigma eigenvalue pair common fugacity
tps = -o/q; tms = -o*q
chk("S2.6 sigma pair: t+ - t- = o h", sp.simplify(tps - tms - o*h) == 0)
chk("S2.6 H_sigma = (1+qo)^-1 (1-o/q)^-1", sp.simplify(Hs - 1/((1+q*o)*(1-o/q))) == 0)
# S2.7 inequalities at q=2 exact
vals = {"Hq": Hq, "Hsigma": Hs, "(1+o)^-2": Hg, "D2": 1/(1-o**2),
        "D1": 1/((1+q*o)**3*(1-o/q)), "D3": 1/((1+o)*(1+o/q**2)), "D4": 1 + 0*q - h + o**2,
        "D5": 1/((1+q**2*o)*(1+o/q**2))}
ev = {k: sp.nsimplify(v.subs(q, 2)) for k, v in vals.items()}
for k, v in ev.items(): print("   q=2 exact", k, v)
names = list(ev)
distinct = all(ev[a] != ev[b] for i, a in enumerate(names) for b in names[i+1:])
chk("S2.7/decoys: all 8 weights pairwise distinct at q=2 (exact rationals)", distinct)
chk("decoys D1..D5 differ from Hq and (1+o)^-2", all(ev[d] not in (ev["Hq"], ev["(1+o)^-2"]) for d in ("D1","D2","D3","D4","D5")))
print("\nSUMMARY: %d/%d pass" % (sum(1 for _, c in res if c), len(res)))
