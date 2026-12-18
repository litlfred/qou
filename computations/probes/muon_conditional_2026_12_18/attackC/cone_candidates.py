#!/usr/bin/env python3
"""Attack C: cone candidates for the muon cone sum. Preregistration: ../attackC-prereg.md.
Part 1 (exact, no q0): brute-force lattice counts vs closed-form generating functions.
Part 2 (comparison only): evaluate delta = hbar^2 * G(p0) - 1 at q0, against -2.112e-7 +- 10%.
Exact arithmetic for counts (integers); mpmath 60 digits for the q0 comparison."""
import sympy as sp
from mpmath import mp, mpf, log, sqrt, nsum, inf
mp.dps = 60
p = sp.symbols('p')
Q = lambda x, y: x*x - x*y - y*y          # RL-invariant form, RL=[[2,1],[1,1]]
inK = lambda x, y: (x == 0 and y == 0) or (x > 0 and Q(x, y) > 0)
RL = lambda v: (2*v[0]+v[1], v[0]+v[1]); RLi = lambda v: (v[0]-v[1], -v[0]+2*v[1])
N = 300
# invariance check
assert all(Q(*RL((x, y))) == Q(x, y) for x in range(-9, 10) for y in range(-9, 10))
assert any((2*x+y)**2+(2*x+y)*(x+y)-(x+y)**2 != x*x+x*y-y*y for x in range(3) for y in range(3))
print("Q = x^2-xy-y^2 is RL-invariant; x^2+xy-y^2 is not.")
# (i-a) level counts
cnt = [sum(1 for y in range(-n, n+1) for x in [n-abs(y)] if inK(x, y)) for n in range(N)]
assert cnt[0] == 1 and all(cnt[n] == n for n in range(1, N))
Ga = sp.series((1-p+p**2)/(1-p)**2, p, 0, 40).removeO()
assert all(Ga.coeff(p, n) == cnt[n] for n in range(40))
print("(i-a) #K at |g|_1=n is n (n=1..%d); G_a=(1-p+p^2)/(1-p)^2 = Phi6(p)/hbar^2" % (N-1))
# fundamental domains
Dp = lambda v: (lambda n: n >= 0 and v[0]-2*n >= 1)(v[1])          # m A0 + n A1, A1=(2,1)
Dm = lambda v: (lambda m: m >= 1 and v[0]-m >= 0)(-v[1])           # m A-1 + n A0, A-1=(1,-1)
def rep(v, D):
    hits = []
    w = v
    for _ in range(60):
        if D(w): hits.append(w)
        w = RLi(w)
    w = RL(v)
    for _ in range(5):
        if D(w): hits.append(w)
        w = RL(w)
    return hits
for x in range(1, 60):
    for y in range(-60, 60):
        if inK(x, y):
            assert len(rep((x, y), Dp)) == 1 and len(rep((x, y), Dm)) == 1, (x, y)
print("(i-b+-) D+ and D- are fundamental domains of <RL> on K\\{0} (checked |x|<60)")
def gfD(D, M=40):
    c = [0]*M
    for x in range(0, 3*M):
        for y in range(-3*M, 3*M):
            if (x, y) != (0, 0) and D((x, y)) and x+abs(y) < M: c[x+abs(y)] += 1
    return c
Gbp = p/((1-p)*(1-p**3)); Gbm = p**2/((1-p)*(1-p**2))
for G, D in [(Gbp, Dp), (Gbm, Dm)]:
    s = sp.series(G, p, 0, 40).removeO(); c = gfD(D)
    assert all(s.coeff(p, n) == c[n] for n in range(40))
print("(i-b+) G=p/((1-p)(1-p^3)); (i-b-) G=p^2/((1-p)(1-p^2)) verified to p^39")
# (i-c) Q-graded modulo RL = sum over D+ of p^Q; Q(m+2n,n)=m^2+3mn+n^2
chi5 = lambda d: {0: 0, 1: 1, 4: 1, 2: -1, 3: -1}[d % 5]
a = lambda n: sum(chi5(d) for d in range(1, n+1) if n % d == 0)
M = 400
c = [0]*M
for m in range(1, M):
    for n in range(0, M):
        v = m*m+3*m*n+n*n
        if v >= M: break
        assert v == Q(m+2*n, n); c[v] += 1
assert all(c[n] == a(n) for n in range(1, M))
print("(i-c) sum_{K/RL} p^Q = sum_n a(n) p^n, a(n)=sum_{d|n} chi_5(d) (n<%d)" % M)
# (ii) divergence: infinitely many points of N^2 with Q = -1 and Q = +1
Fib = [0, 1]
while len(Fib) < 30: Fib.append(Fib[-1]+Fib[-2])
vals = {Q(Fib[k+1], Fib[k]) for k in range(1, 28)}
assert vals == {1, -1}
print("(ii) Q(F_{k+1},F_k)=(-1)^k on N^2 for all k: each p^{+-1} occurs infinitely often -> divergent for all p")
# (iii) Markov partition
A = sp.Matrix([[2, 1], [1, 1]])
W = sp.simplify((sp.ones(1, 2)*(sp.eye(2)-p*A).inv()*sp.ones(2, 1))[0])
assert sp.simplify(W - (2-p)/(1-3*p+p**2)) == 0
Fix = [abs((sp.eye(2)-A**n).det()) for n in range(1, 25)]
# zeta = exp(sum Fix_n p^n/n)  <=>  p zeta'/zeta = sum Fix_n p^n (log-derivative, exact)
Zr = (1-p)**2/(1-3*p+p**2)
ld = sp.series(sp.simplify(p*sp.diff(Zr, p)/Zr), p, 0, 25).removeO()
assert all(ld.coeff(p, n) == Fix[n-1] for n in range(1, 25))
print("(iii) W=(2-p)/(1-3p+p^2); zeta_AM=(1-p)^2/(1-3p+p^2) = C^{-1}/det(1-p RL); radius phi^-2")

# ---------- Part 2: comparison at q0 (after the above exact work) ----------
q0 = mpf('1.1099785827513808076'); p0 = 1/q0; h = 1-p0; t = log(q0)
phi = (1+sqrt(5))/2; L1 = 2*log(phi)/sqrt(5)
target = mpf('-2.112e-7'); lo, hi = target*mpf('1.1'), target*mpf('0.9')
def F_ic(pp):  # sum over D+ of pp^(m^2+3mn+n^2)
    s = mpf(0)
    for m in range(1, 4000):
        if pp**(m*m) < mpf(10)**-70: break
        for n in range(0, 4000):
            term = pp**(m*m+3*m*n+n*n)
            if term < mpf(10)**-70: break
            s += term
    return s
rows = []
Ga_ = (1-p0+p0**2)/h**2; Gbp_ = p0/((1-p0)*(1-p0**3)); Gbm_ = p0**2/((1-p0)*(1-p0**2))
Fc = F_ic(p0); W_ = (2-p0)/(1-3*p0+p0**2); Z_ = (1-p0)**2/(1-3*p0+p0**2)
rows.append(("(i-a) golden cone, |.|_1", h**2*Ga_-1, -p0*h, "1"))
rows.append(("(i-b+) K/RL on D+, |.|_1", h**2*Gbp_-1, 3*p0/(1+p0+p0**2)-1, "1/3"))
rows.append(("(i-b-) K/RL on D-, |.|_1", h**2*Gbm_-1, 2*p0**2/(1+p0)-1, "1/2"))
rows.append(("(i-c) K/RL graded by Q", h**2*Fc-1, Fc*t/L1-1, "L(1,chi5)/t (order 1/hbar)"))
rows.append(("(ii) N^2 graded by Q", None, None, "divergent"))
rows.append(("(iii-a) Markov words W", h**2*W_-1, None, "W(1)=-1 (no pole at p=1)"))
rows.append(("(iii-b) Artin-Mazur zeta", h**2*Z_-1, None, "double zero at p=1"))
print("\nq0=%s p0=%s hbar=%s t=log q0=%s" % (mp.nstr(q0, 20), mp.nstr(p0, 20), mp.nstr(h, 20), mp.nstr(t, 20)))
print("pass band [%s, %s]" % (mp.nstr(lo, 4), mp.nstr(hi, 4)))
for name, d, own, lead in rows:
    ok = (d is not None) and lo <= d <= hi
    print("%-28s delta_vs_C=%s  own-leading-rel=%s  leading=%s  PASS=%s" % (
        name, mp.nstr(d, 8) if d is not None else "n/a", mp.nstr(own, 8) if own is not None else "n/a", lead, ok))
# (i-c) asymptotic check: F ~ L1/t - zetaK(-1) t - zetaK(-3) t^3/6, zetaK(-1)=1/30, zetaK(-3)=1/60
asym = L1/t - t/30 - t**3/360
print("(i-c) F(p0)=%s  asymptotic L1/t - t/30 - t^3/360 = %s  diff=%s" % (mp.nstr(Fc, 20), mp.nstr(asym, 20), mp.nstr(Fc-asym, 5)))
print("(i-c) relative O(t^2) correction to own leading: -t^2/(30 L1) = %s" % mp.nstr(-t**2/(30*L1), 8))
