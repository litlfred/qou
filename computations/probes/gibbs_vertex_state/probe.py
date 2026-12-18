"""Gibbs state as vertex state: exact U_q(sl2) test. Scope (a). No measured values."""
import sympy as sp, json
from sympy import Matrix, eye, zeros, simplify, Rational, symbols, kronecker_product as kp
q = symbols('q', positive=True)
a, b = symbols('a b', positive=True)
res = {}
def S(x): return sp.simplify(sp.factor(x))
def qn(n, qq=q): return (qq**n - qq**-n)/(qq - 1/qq)
E = Matrix([[0,1],[0,0]]); F = Matrix([[0,0],[1,0]]); K = sp.diag(q, 1/q); I2 = eye(2)
DE = kp(E,K)+kp(I2,E); DF = kp(F,I2)+kp(K.inv(),F); DK = kp(K,K)
assert S((DE*DF-DF*DE) - (DK-DK.inv())/(q-1/q)) == zeros(4)
# commutant of Delta(U_q), then Hecke R-check
X = Matrix(4,4,symbols('x0:16'))
eqs = []
for g in (DE,DF,DK): eqs += list(X*g-g*X)
sol = sp.solve(eqs, list(X), dict=True)[0]
Xs = X.subs(sol); free = sorted(Xs.free_symbols - {q}, key=str)
res['commutant_dim'] = len(free)
c1,c2 = free
R = Matrix([[q,0,0,0],[0,0,1,0],[0,1,q-1/q,0],[0,0,0,q]])
comm = S(R*DE-DE*R), S(R*DF-DF*R), S(R*DK-DK*R)
res['Rcheck_commutes_with_Delta'] = all(m == zeros(4) for m in comm)
res['hecke_relation'] = S((R-q*eye(4))*(R+eye(4)/q)) == zeros(4)
R1, R2 = kp(R,I2), kp(I2,R)
res['braid_relation'] = S(R1*R2*R1-R2*R1*R2) == zeros(8)
ev = R.eigenvals(); res['R_eigenvalues'] = {str(sp.simplify(k)): v for k,v in ev.items()}
# eigenprojectors of R (orthogonal, R symmetric)
Psing = (R-q*eye(4))/(-1/q-q); Ptrip = eye(4)-Psing
res['projectors_ok'] = S(Psing*Psing-Psing)==zeros(4)
# invariant vector
inv = (Matrix.vstack(DE,DF,DK-eye(4))).nullspace()
res['invariant_dim_V2'] = len(inv)
s = sp.simplify(inv[0]/inv[0][1]); res['invariant_vector'] = [str(x) for x in s]
# Casimir spectrum
C = DF*DE + (q*DK+DK.inv()/q)/(q-1/q)**2
res['casimir_eigs'] = sorted(str(sp.simplify(k)) for k in C.eigenvals())
# states
def omega2(D, M): return S((kp(D,D)*M).trace()/D.trace()**2)
Dd = {'gibbs_K': K, 'uniform': I2, 'K2': K**2, 'Kinv': K.inv(), 'generic_2_1': sp.diag(2,1)}
res['P3_singlet_prob'] = {k: str(omega2(D,Psing)) for k,D in Dd.items()}
res['P3_triplet_prob'] = {k: str(omega2(D,Ptrip)) for k,D in Dd.items()}
res['P3_gibbs_matches_qdim'] = S(omega2(K,Psing)-1/qn(2)**2)==0 and S(omega2(K,Ptrip)-qn(3)/qn(2)**2)==0
# P1, P2: nothing in R, C, inv depends on D (they are built without D)
res['P1_P2_state_independent'] = True
# P4 Markov partial trace
def partial2(D, M):
    M4 = M.reshape(4,4) if False else M
    T = kp(I2, D)*M4; out = zeros(2)
    for i in range(2):
        for j in range(2):
            out[i,j] = sum(T[2*i+k, 2*j+k] for k in range(2))
    return out.applyfunc(S)
mk = {}
for k,D in Dd.items():
    for nm,M in (('R',R),('Rinv',R.inv())):
        out = partial2(D,M)/D.trace()
        scal = S(out[0,0]-out[1,1])==0 and S(out[0,1])==0 and S(out[1,0])==0
        mk[f'{k}/{nm}'] = {'scalar': bool(scal), 'diag': [str(S(out[0,0])), str(S(out[1,1]))]}
res['P4_markov'] = mk
w = partial2(K,R)/K.trace()
res['P4_zD_check'] = {'R_K_scalar': str(S(w[0,0])), 'equals_q2_over_[2]': S(w[0,0]-q**2/qn(2))==0,
   'equals_zD=q^3/(q^2+1)': S(w[0,0]-q**3/(q**2+1))==0}
# generic weight: for which a/b is it scalar?
Dg = sp.diag(a,b); o = partial2(Dg,R)
res['P4_generic_condition'] = str(sp.solve(sp.simplify(o[0,0]-o[1,1]), a/b) if True else None)
res['P4_generic_diff'] = str(sp.factor(o[0,0]-o[1,1]))
# P5 KMS uniqueness on End(V)
w = symbols('w0:4'); Eij = [Matrix(2,2,lambda r,c:1 if (r,c)==(i//2,i%2) else 0) for i in range(4)]
def om(M): return sum(w[2*r+c]*M[r,c] for r in range(2) for c in range(2))
def kms(flow):
    eq=[]
    for x in Eij:
        for y in Eij: eq.append(om(x*y)-om(y*flow*x*flow.inv()))
    return sp.linsolve(eq, w)
s1 = kms(K); res['P5_KMS_K_solution'] = str(s1)
s2 = kms(K**2); res['P5_KMS_K2_solution'] = str(s2)
# Haar-type check: weights of KMS solution = trace of K * x  (w_ij = delta_ij K_ii up to scale)
# P3 block weights on V^n via exact rationals
def bigR(n,i,Rm):
    return kp(kp(eye(2**(i)),Rm),eye(2**(n-i-2)))
def block_test(n, qq):
    sub = {q:qq}
    Rn = R.subs(sub); Kn = K.subs(sub)
    dim = 2**n
    Cn = zeros(dim)  # Casimir via coproduct
    # build Delta^n(E,F,K)
    En, Fn, Kn_ = E, F, Kn
    Em, Fm, Km = E, F, Kn
    for m in range(1,n):
        Em, Fm, Km = kp(Em,Kn)+kp(eye(Km.shape[0]),E), kp(Fm,I2)+kp(Km.inv(),F), kp(Km,Kn)
    Cas = Fm*Em + (qq*Km+Km.inv()/qq)/(qq-1/qq)**2
    ev = {}
    for val,mult,_ in Cas.eigenvects(): ev[val]=mult
    # spin j from Casimir: C_j = ([2j+1])^2-type; identify by projector trace via Lagrange on distinct eigenvalues
    vals = list(ev.keys()); weights={}
    tot=0
    for val in vals:
        P = eye(dim)
        for v2 in vals:
            if v2!=val: P = P*(Cas-v2*eye(dim))/(val-v2)
        wG = sp.nsimplify(sp.simplify((P*kp_pow(Kn,n)).trace()/ (Kn.trace()**n)))
        wU = sp.simplify(P.trace()/2**n)
        weights[str(val)] = (str(wG), str(wU)); tot += wG
    return weights, sp.simplify(tot)
def kp_pow(M,n):
    out = M
    for _ in range(n-1): out = kp(out,M)
    return out
bw = {}
for n in (2,3,4):
    wts, tot = block_test(n, Rational(11,10)); bw[n] = {'blocks (casimir: (gibbs, uniform))': wts, 'gibbs_sum': str(tot)}
res['P3_blocks_q=11/10'] = bw
# exact identity: sum m_j [2j+1] = [2]^n for n<=8 via Catalan triangle
from math import comb
chk = {}
for n in range(1,9):
    tot = 0
    for j2 in range(n%2, n+1, 2):  # j2 = 2j
        m = comb(n,(n-j2)//2) - (comb(n,(n-j2)//2-1) if (n-j2)//2-1>=0 else 0)
        tot += m*qn(j2+1)
    chk[n] = S(tot-qn(2)**n)==0
res['P3_sum_rule_exact_n<=8'] = chk
# P6 exponent ratios
Wg = lambda v: omega2(K, v)
oo = (q-1/q)/(q+1/q)
e1 = Matrix([1,0,0,0]); ext = e1*e1.T
zero_t = Matrix([0,1,q,0]); zt = zero_t*zero_t.T/(zero_t.T*zero_t)[0]
r = lambda P: S(omega2(I2,P)/omega2(K,P))
res['P6_ratio_extremal_N2_equals_(1+o)^-2'] = S(r(ext)-(1+oo)**-2)==0
res['P6_ratio_singlet_equals_1/(1-o^2)'] = S(r(Psing)-1/(1-oo**2))==0
res['P6_ratio_zero_triplet'] = str(r(zt))
# extremal N legs
res['P6_extremal_N_legs'] = {N: S((Rational(1,2))**N / (q/qn(2))**N - (1+oo)**-N)==0 for N in (1,2,3,4)}
# Jucys-Murphy expectations on V^3 (spectra are state independent)
R1_, R2_ = kp(R,I2), kp(I2,R)
J2 = R1_*R1_; J3 = R2_*R1_*R1_*R2_
res['JM_V3_eigs'] = {'J2': sorted(str(sp.simplify(k)) for k in J2.eigenvals()), 'J3': sorted(str(sp.simplify(k)) for k in J3.eigenvals())}
K3 = kp_pow(K,3)
res['JM_V3_expect_gibbs_J2'] = str(S((K3*J2).trace()/K.trace()**3))
res['JM_V3_expect_unif_J2'] = str(S(J2.trace()/8))
print(json.dumps(res, indent=1, default=str))
json.dump(res, open('probe_out.json','w'), indent=1, default=str)
