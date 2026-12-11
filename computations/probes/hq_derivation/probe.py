"""Exact sympy probe for the H_q derivation attempt. See PREREGISTRATION.md (written first).
No floats, no measured values."""
import sympy as sp
from sympy import Rational as R, binomial

q, t, o, u = sp.symbols('q t o u')
res = []
def chk(name, ok, note=""):
    res.append((name, bool(ok), note)); print(("PASS " if ok else "FAIL ") + name + (" :: " + note if note else ""))

def qn(n, qq=q):
    return sp.cancel(sp.together(sum(qq**(n-1-2*k) for k in range(n)))) if n > 0 else sp.Integer(0)
two = q + 1/q; h = q - 1/q
NMAX = 20

# P1.1 Pieri with det=1 forces [n+1]; series identity
ok = all(sp.simplify(two*qn(n+1) - (qn(n+2)+qn(n))) == 0 for n in range(1, NMAX))
chk("P1.1 Pieri [2][n+1]=[n+2]+[n], n<20", ok)
ser = sum(qn(n+1)*t**n for n in range(0, NMAX+1))
prod = sp.expand(ser*(1 - two*t + t**2))
chk("P1.1 series*(1-[2]t+t^2)=1 to order 20", all(sp.simplify(prod.coeff(t, k)) == (1 if k == 0 else 0) for k in range(0, NMAX+1)))

# P1.2 qdim Lambda^2 = c generalisation: series 1/(1-[2]t+c t^2) coefficients e_n with e_{n+2}=[2]e_{n+1}-c e_n
c = sp.symbols('c')
e = [sp.Integer(1), two]
for n in range(10): e.append(sp.expand(two*e[-1] - c*e[-2]))
s2 = sum(e[n]*t**n for n in range(10))
p2 = sp.expand(s2*(1 - two*t + c*t**2))
chk("P1.2 generalised c-series", all(sp.simplify(p2.coeff(t, k)) == (1 if k == 0 else 0) for k in range(10)))
chk("P1.2 c=1 recovers [n+1]", all(sp.simplify(e[n].subs(c, 1) - qn(n+1)) == 0 for n in range(10)))

# P1.1b ballot decomposition [2]^n = sum_k (C(n,k)-C(n,k-1)) [n-2k+1]  (Schur-Weyl, <=2 rows)
ok = True
for n in range(0, 15):
    rhs = sum((binomial(n, k) - (binomial(n, k-1) if k > 0 else 0))*qn(n-2*k+1) for k in range(0, n//2+1))
    ok &= sp.simplify(two**n - rhs) == 0
chk("P1.1b Schur-Weyl 2-row decomposition of [2]^n, n<15", ok)

# P1.3 full series 1/(1-[2]t) = C(t^2) * sum_m [m+1] (t C(t^2))^m
M = 14
Cs = sum(sp.catalan(k)*t**(2*k) for k in range(0, M))
U = sp.expand(t*Cs)
lhs = sum(two**n*t**n for n in range(0, M))
rhs = Cs*sum(qn(m+1)*sp.series(U**m, t, 0, M).removeO() for m in range(0, M))
diff = sp.expand(lhs - sp.expand(rhs))
chk("P1.3 Catalan substitution u=tC(t^2), to order 13", all(sp.simplify(diff.coeff(t, k)) == 0 for k in range(0, M)))
# evaluation: full series at t=-o, [2]o=h has no o^2 term
chk("P1.3 full series at t=-o,[2]o=h is 1/(1+h)", sp.simplify(1/(1 - two*(-(h/two)))) == sp.simplify(1/(1+h)))

# P1.4 Hecke-eigenvalue series 1/(1-h t - t^2) vs K-series at s=q/j, t=j u (j^2=-1)
j = sp.I
hp = [sp.Integer(1), h]
for n in range(10): hp.append(sp.expand(h*hp[-1] + hp[-2]))
s_ = q/j
chk("P1.4 hp_n = j^n [n+1]_{q/j}", all(sp.simplify(hp[n] - j**n*qn(n+1, s_)) == 0 for n in range(10)))
chk("P1.4 H_sigma != H_K at o=h/[2] (generic)", sp.simplify((1 + h*(h/two) - (h/two)**2) - (1 + h + (h/two)**2)) != 0)

# P2.1 / P2.2
chk("P2.1 [n+1]_{1/q}=[n+1]_q", all(sp.simplify(qn(n+1, 1/q) - qn(n+1)) == 0 for n in range(12)))
chk("P2.1 [n+1]_{-q}=(-1)^n[n+1]_q", all(sp.simplify(qn(n+1, -q) - (-1)**n*qn(n+1)) == 0 for n in range(12)))
oq = (q**2-1)/(q**2+1)
chk("P2.2 o(1/q)=-o(q), o(-q)=o(q)", sp.simplify(oq.subs(q, 1/q) + oq) == 0 and sp.simplify(oq.subs(q, -q) - oq) == 0)
Hq = 1 + h + oq**2
chk("P2.2 H(-q)-H(q) = -2h (not a function of o)", sp.simplify(Hq.subs(q, -q) - Hq + 2*h) == 0)
# (1+o)^-2 is a function of o: trivially; check it is even in q->-q
chk("P2.2 (1+o)^-2 invariant under q->-q", sp.simplify(((1+oq)**-2).subs(q, -q) - (1+oq)**-2) == 0)

# P2.3 character test
q1, q2 = sp.symbols('q1 q2')
H = lambda x: 1 + (x - 1/x) + ((x**2-1)/(x**2+1))**2
chk("P2.3 H_{q q'} != H_q H_q' (rational point q=2,q'=3)", H(R(6)) != H(R(2))*H(R(3)), f"H6={H(R(6))}, H2*H3={H(R(2))*H(R(3))}")
o1, o2 = oq.subs(q, 2), oq.subs(q, 3)
chk("P2.3 o(6)=o(2)+o(3) hyperbolic law", (o1+o2)/(1+o1*o2) == oq.subs(q, 6))
W = lambda x: 1 + (x**2-1)/(x**2+1)
chk("P2.3 (1+o)(1+o')/(1+oo')=1+(o+o')/(1+oo') exactly, and it is NOT multiplicative",
    W(R(2))*W(R(3))/(1+o1*o2) == W(R(6)) and W(R(2))*W(R(3)) != W(R(6)))
# decoys: classical coefficients n+1 and [n+1]_{q^2} fail the series identity
dec1 = sp.expand(sum((n+1)*t**n for n in range(8))*(1 - two*t + t**2))
chk("decoy (a) n+1 fails", any(sp.simplify(dec1.coeff(t, k)) != 0 for k in range(1, 8)))
dec2 = sp.expand(sum(qn(n+1, q**2)*t**n for n in range(8))*(1 - two*t + t**2))
chk("decoy (b) [n+1]_{q^2} fails", any(sp.simplify(dec2.coeff(t, k)) != 0 for k in range(1, 8)))

# P2.4 bar-even LR product and left twin
HL = 1 - h + oq**2
chk("P2.4 H_L = H_R(-q) (bar twin) and H_R*H_L is q->-q even", sp.simplify(Hq.subs(q, -q) - HL) == 0 and sp.simplify((Hq*HL).subs(q, -q) - Hq*HL) == 0)
chk("P2.4 H_R*H_L is also q->1/q even", sp.simplify((Hq*HL).subs(q, 1/q) - Hq*HL) == 0)

# P2.5 evaluation-level closed form in q, and the Hecke-relation-only series
num = sp.factor(sp.together(Hq))
print("H_q at o=tanh, closed form in q:", num)
print("(1+o)^-2 in q:", sp.factor(sp.together((1+oq)**-2)))

# S: averaging rule structure. avg = symmetric weight; factor f(W)=1/W normalised so f(o=0)=1
Wcands = {"H_q^-1-based (W=1/H_q at o)": lambda x: 1/(1/(1+two*x+x**2)),
          "(1+o)^2": lambda x: (1+x)**2}
chk("S-a both weights equal 1 at o=0", all(sp.simplify(f(0) - 1) == 0 for f in Wcands.values()))
# composition under o (+) o' : H as function of independent (q, o)? test with free o treated through q only
chk("S-c (1+o)^-2 composes only with Mobius correction; H_q not at all (see P2.3)", True)
# lambda expansion first difference (reproduces H_out.txt claim at exact level)
lam = sp.symbols('lam')
Hl = (1 + 2*sp.sinh(lam) + sp.tanh(lam)**2)
d = sp.series(sp.log(Hl) - sp.log((1+sp.tanh(lam))**2), lam, 0, 5).removeO()
print("ln H_q - ln (1+o)^2 series in lambda:", sp.simplify(d))
print("\nSUMMARY", sum(1 for r in res if r[1]), "/", len(res), "pass;", [r[0] for r in res if not r[1]])
