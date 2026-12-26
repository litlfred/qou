"""Bean qou-pdix. Run from the qou root:
    python3 computations/probes/energy_bridge/eigenphase_wrap_probe.py
Probe 2: is alpha = (z-1)h/2 an eigenvalue / eigenphase of a JM or Markov-conditional wrap on H3 in H4?
Exact over Q(q) in the two-row (convention D) seminormal form of computations/probes/bond_word_options/hecke_exact.py."""
import sys, itertools
sys.path.insert(0, "computations/probes/bond_word_options")
import hecke_exact as H
from sympy import sympify, Matrix, symbols, simplify, factor, cancel, sqrt, eye, zeros, nsimplify, Rational
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(max(50, mp.mp.dps))
qs = symbols('q', positive=True)
def S(x):  # field element -> sympy expr in positive q
    if isinstance(x,int): return Rational(x)
    e = x.as_expr()
    return e.subs({sym: qs for sym in e.free_symbols})
def blockmats(n):
    R = H.Rep(n); out = {}
    for (r,T,gens) in R.blocks:
        d = len(T); mats=[]
        for g in range(n-1):
            M = zeros(d,d)
            for i in range(d):
                for j,c in gens[g][i]:
                    M[j,i] += S(c)
            mats.append(M)
        out[r]=(T,mats)
    return out
q = qs; h = q-1/q; z = q**3/(q**2+1)
alpha = cancel((z-1)*h/2)
print("alpha(q) =", factor(alpha))
B3 = blockmats(3); B4 = blockmats(4)
T3, s3 = B3[1]   # V_(2,1)
# checks
for M in s3: assert simplify((M-q*eye(2))*(M+eye(2)/q)) == zeros(2,2)
assert simplify(s3[0]*s3[1]*s3[0]-s3[1]*s3[0]*s3[1]) == zeros(2,2)
def ev(M): return [simplify(e) for e in M.eigenvals()]
s1,s2 = s3
J2 = s1*s1; J3 = s2*s1*s1*s2
print("E2.2 J2 eigenvalues on V(2,1):", ev(J2), " J3:", ev(J3))
print("     s1*s2 char poly:", factor((s1*s2).charpoly().as_expr()))
L2 = (J2-eye(2))/h; L3 = (J3-eye(2))/h
print("     L2 eig:", ev(L2), " L3 eig:", ev(L3))
# H4 two-row blocks; conditional expectation onto H3 (two-row quotient)
w = lambda n,r: S(H.y(n,r))
def restrict_blocks(r4):
    T,_ = B4[r4]
    groups = {}
    for i,t in enumerate(T):
        mu = (sum(t[:3]))  # number of second-row boxes among first 3
        groups.setdefault(mu,[]).append(i)
    return groups
def E3(x4):  # x4: dict r4 -> matrix ; returns dict r3 -> matrix
    out = {r: zeros(len(B3[r][0]),len(B3[r][0])) for r in B3}
    for r4,X in x4.items():
        for mu,idx in restrict_blocks(r4).items():
            if mu not in B3: continue
            sub = X.extract(idx,idx)
            out[mu] += cancel(w(4,r4)/w(3,mu))*sub
    return {k: v.applyfunc(cancel) for k,v in out.items()}
def gen4(g): return {r: B4[r][1][g] for r in B4}
def mul(a,b): return {r: a[r]*b[r] for r in a}
def inv4(a): return {r: a[r].inv() for r in a}
ONE4 = {r: eye(len(B4[r][0])) for r in B4}
S1,S2,S3_ = gen4(0),gen4(1),gen4(2)
# sanity: E3(s3) = z, E3(1)=1 on V(2,1)
print("check E3(sigma3) on V(2,1):", [simplify(e) for e in E3(S3_)[1]], " expect z =", z)
J4 = mul(mul(mul(S3_,S2),mul(S1,S1)),mul(S2,S3_))
print("E2.3 E3(J4) on V(2,1):", E3(J4)[1].applyfunc(factor))
basis3 = {"1":ONE4,"s1":S1,"s2":S2,"s1s2":mul(S1,S2),"s2s1":mul(S2,S1),"s1s2s1":mul(mul(S1,S2),S1),
          "J3":mul(mul(S2,mul(S1,S1)),S2)}
cands = {}
for name,b in basis3.items():
    cands[f"E3(s3 {name} s3)"] = E3(mul(mul(S3_,b),S3_))[1]
    cands[f"E3(s3 {name} s3^-1)"] = E3(mul(mul(S3_,b),inv4(S3_)))[1]
    cands[f"E3(s3^-1 {name} s3)"] = E3(mul(mul(inv4(S3_),b),S3_))[1]
cands["J2"]=J2; cands["J3"]=J3; cands["L2"]=L2; cands["L3"]=L3; cands["s1s2"]=s1*s2
sys.path.insert(0, "computations"); sys.path.insert(0, "computations/substrate")
from q_parameter import Q_MP  # proton pin, mpmath
q0 = Q_MP
def num(e):  # exact rational function of q evaluated at q0 in mpmath, no float64
    return mp.mpf(str(e.subs(q, sympify(str(q0))).evalf(45)))
a0 = num(alpha)
hits = []
for name,M in cands.items():
    M = M.applyfunc(cancel)
    t = cancel(M.trace()); d = cancel(M.det())
    disc = cancel(t**2/4 - d)          # traceless part has eigenvalues +-sqrt(disc)
    exact_ev = any(simplify(e - s*alpha)==0 for e in M.eigenvals() for s in (1,-1))
    exact_tl = simplify(disc - alpha**2)==0
    tn = num(t); dn = num(d); discn = num(disc)
    # eigenphase reading: if det == 1 exactly and |tr| < 2, phase = acos(tr/2)
    ph = None
    if cancel(d - 1) == 0 and abs(tn) < 2: ph = mp.nstr(mp.acos(tn/2), 20)
    rows = (name, exact_ev, exact_tl, cancel(d-1)==0, mp.nstr(tn,12), mp.nstr(dn,12), mp.nstr(discn,12), ph)
    print("  %-26s eig=+-alpha:%s  traceless=+-alpha:%s  det==1:%s  tr=%s det=%s disc=%s phase=%s" % rows)
    if exact_ev or exact_tl: hits.append(name)
print("alpha(q0) =", mp.nstr(a0,15), " alpha^2 =", mp.nstr(a0**2,15))
print("EXACT HITS:", hits)
