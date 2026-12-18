"""Route 3: non-factorised quark mass operators on W (x) V.  Exact sympy, symbolic q.
Structural part only above the line 'DATA COMPARISON'.  Conventions: PREREGISTRATION.md.
"""
import sympy as sp

q = sp.symbols('q', positive=True)
Q0 = sp.Rational('1.1099785827513808')          # corpus proton-pinned q0
QMAX = sp.Rational(6, 5)

def qn(n):  # quantum integer [n]
    return sp.simplify((q**n - q**-n) / (q - 1/q))

def rep(n):
    """dim-n module, basis i=0..n-1, weight lam=n-1-2i. E v_i=[n-i] v_{i-1}, F v_i=[i+1] v_{i+1}."""
    K = sp.diag(*[q**(n - 1 - 2*i) for i in range(n)])
    E = sp.zeros(n); F = sp.zeros(n)
    for i in range(1, n):
        E[i-1, i] = qn(n - i)
    for i in range(n - 1):
        F[i+1, i] = qn(i + 1)
    return E, F, K

def kron(A, B):
    return sp.kronecker_product(A, B)

def casimir0(E, F, K):
    n = K.shape[0]; I = sp.eye(n)
    return F*E + (q*K + K.inv()/q - (q + 1/q)*I) / (q - 1/q)**2

def check_rep(E, F, K):
    assert sp.simplify(E*F - F*E - (K - K.inv())/(q - 1/q)) == sp.zeros(K.shape[0])

def coproduct(W, V):
    (Ew, Fw, Kw), (Ev, Fv, Kv) = W, V
    Iw, Iv = sp.eye(Kw.shape[0]), sp.eye(Kv.shape[0])
    return (kron(Ew, Kv) + kron(Iw, Ev), kron(Fw, Iv) + kron(Kw.inv(), Fv), kron(Kw, Kv))

def spectral_projectors(C, eigs):
    N = C.shape[0]; P = {}
    for J, c in eigs.items():
        X = sp.eye(N)
        for J2, c2 in eigs.items():
            if J2 != J:
                X = X * (C - c2*sp.eye(N)) / (c - c2)
        P[J] = X.applyfunc(sp.simplify)
    return P

def cJ(J):  # C0 eigenvalue [J][J+1] on spin J (J may be half-integer)
    return sp.simplify((q**(2*J+1) + q**-(2*J+1) - q - 1/q) / (q - 1/q)**2)

V = rep(2); check_rep(*V)
Hv = sp.diag(1, -1)
Z = sp.simplify((V[0]*V[1] - V[1]*V[0]) * V[2].inv())       # ad_E(F) = (EF-FE)K^-1
print("Z = ad_E(F) on V:", Z.diagonal())

out = {}

def delta_family(n, label):
    """W = V_n (spin j=(n-1)/2) (x) V.  Returns dict name -> diagonal (as function idx(i,w))."""
    W = rep(n); check_rep(*W)
    dE, dF, dK = coproduct(W, V)
    N = 2*n
    dC0 = casimir0(dE, dF, dK).applyfunc(sp.simplify)
    j = sp.Rational(n - 1, 2)
    Js = [j + sp.Rational(1, 2)] + ([j - sp.Rational(1, 2)] if n > 1 else [])
    eigs = {J: cJ(J) for J in Js}
    P = spectral_projectors(dC0, eigs)
    assert sp.simplify(sum(P.values(), sp.zeros(N)) - sp.eye(N)) == sp.zeros(N)
    for J in Js:  # P_J commutes with the coproduct
        for X in (dE, dF, dK):
            assert sp.simplify(P[J]*X - X*P[J]) == sp.zeros(N)
    C0w = casimir0(*W); C0v = casimir0(*V)
    cross = (dC0 - kron(C0w, sp.eye(2)) - kron(sp.eye(n), C0v)).applyfunc(sp.simplify)
    mono = sum((q**(2*J*(J+1)) * P[J] for J in Js), sp.zeros(N))
    ops = {'C0': dC0, 'X': cross, 'R': mono, 'P': P[Js[0]], 'Rinv': sum((q**(-2*J*(J+1))*P[J] for J in Js), sp.zeros(N))}
    return ops, P, Js, W

def idx(i, w):  # w = 0 for v+, 1 for v-
    return 2*i + w

def ratios_from_array(X):
    """X[k] = (up, down).  r_k = up/down, h12, h23."""
    r = [sp.factor(sp.simplify(a/b)) if b != 0 else sp.oo for a, b in X]   # signed; masses use |r|
    return r

def ordering_report(r, name):
    """KC5 at q0 and on (1, 6/5]: r1<1, r2>1, r3>1."""
    want = [-1, 1, 1]
    res = []
    for k, rk in enumerate(r):
        if rk == sp.oo:
            res.append(('inf', False)); continue
        val = sp.Abs(sp.N(rk.subs(q, Q0), 15))
        num = sp.numer(sp.together(sp.simplify((rk - 1)*(rk + 1))))   # |r_k| = 1 crossings
        try:
            roots = [rt for rt in sp.Poly(sp.expand(num*q**40), q).real_roots() if 1 < rt <= QMAX] if num != 0 else ['identically 1']
        except Exception:
            roots = ['?']
        ok = (val - 1) * want[k] > 0
        res.append((val, ok, [sp.N(x, 8) if x not in ('identically 1', '?') else x for x in roots]))
    passed = all(x[1] for x in res) and all(len(x[2]) == 0 for x in res)
    print(f"  {name}: r(q0) = {[sp.N(x[0], 6) if x[0] != 'inf' else 'inf' for x in res]}; "
          f"sign ok = {[x[1] for x in res]}; r_k=1 crossings in (1,6/5] = {[x[2] for x in res]}; KC5 pass = {passed}")
    return passed

print("\n=== Class K: M = A (x) 1 + B (x) H, diagonal A=diag(a), B=diag(b)")
a = sp.symbols('a1:4'); b = sp.symbols('b1:4')
M = [(a[k] + b[k], a[k] - b[k]) for k in range(3)]
for j, k in [(0, 1), (1, 2), (0, 2)]:
    minor = sp.factor(M[k][0]*M[j][1] - M[j][0]*M[k][1])
    print(f"  minor_{j+1}{k+1} = {minor}")
print("  same for A(x)K + B(x)K^-1: M_u = qA + B/q, M_d = A/q + qB")
M2 = [(q*a[k] + b[k]/q, a[k]/q + q*b[k]) for k in range(3)]
print("  minor_12 =", sp.factor(M2[1][0]*M2[0][1] - M2[0][0]*M2[1][1]))
print("  K0 single term A(x)p(K): minor = p(q)p(1/q)(a_k a_j - a_j a_k) = 0 identically")

print("\n=== K1a: A = 1, B = lambda*N, N = diag(1,2,3): r_k = (1+lambda k)/(1-lambda k); lambda free -> KC1")
lam = sp.symbols('lambda')
print("  r =", [sp.simplify((1 + lam*k)/(1 - lam*k)) for k in (1, 2, 3)])

print("\n=== K1b: A = D = diag(d1,d2,d3), B = lambda (S+S^T): CKM")
d = sp.symbols('d1:4', positive=True)
D = sp.diag(*d); S = sp.Matrix([[0, 0, 0], [1, 0, 0], [0, 1, 0]])
Mu = D + lam*(S + S.T); Md = D - lam*(S + S.T)
comm = (Mu*Md - Md*Mu).applyfunc(sp.factor)
print("  [M_u, M_d] =", comm.tolist(), " (nonzero iff lambda != 0 and d not constant => CKM != 1; lambda free -> KC1)")

print("\n=== K1c: S3 commutant span{1, J}: [1+aJ, 1+bJ] = 0 => CKM = 1 always")
Jm = sp.ones(3); al, be = sp.symbols('alpha beta')
print("  commutator =", ((sp.eye(3)+al*Jm)*(sp.eye(3)+be*Jm) - (sp.eye(3)+be*Jm)*(sp.eye(3)+al*Jm)).applyfunc(sp.expand).tolist())

print("\n=== X1/X2: E(x)S + F(x)T, generic symbolic 3x3 S, T")
Ss = sp.Matrix(3, 3, sp.symbols('s0:9')); Ts = sp.Matrix(3, 3, sp.symbols('t0:9'))
Ev, Fv, Kv = V
MX = kron(Ss, Ev) + kron(Ts, Fv)           # generation (x) fibre ordering
KK = kron(sp.eye(3), Kv)
print("  [M, 1(x)K] == 0 ?", sp.simplify(MX*KK - KK*MX) == sp.zeros(6))
MX2 = (MX*MX).applyfunc(sp.expand)
Mu2 = MX2.extract([0, 2, 4], [0, 2, 4]); Md2 = MX2.extract([1, 3, 5], [1, 3, 5])
print("  M^2 up block == S T ?", sp.expand(Mu2 - Ss*Ts) == sp.zeros(3), "; down block == T S ?", sp.expand(Md2 - Ts*Ss) == sp.zeros(3))
x = sp.symbols('x')
print("  charpoly(ST) - charpoly(TS) =", sp.expand((Ss*Ts).charpoly(x).as_expr() - (Ts*Ss).charpoly(x).as_expr()))
print("  => up and down spectra equal: m_u=m_d, m_c=m_s, m_t=m_b (KC3, with r_k = 1)")
aa = sp.symbols('a0')
print("  X2: charpoly(a+ST) - charpoly(a+TS) =", sp.expand((aa*sp.eye(3)+Ss*Ts).charpoly(x).as_expr() - (aa*sp.eye(3)+Ts*Ss).charpoly(x).as_expr()))

print("\n=== Class Delta, G1: W = V_3 (spin 1)")
ops, P, Js, W3 = delta_family(3, 'G1')
for orient, gi in (('primary m=g-2', {1: 2, 2: 1, 3: 0}), ('mirror m=2-g', {1: 0, 2: 1, 3: 2})):
    print(f" orientation {orient}")
    for name in ('C0', 'X', 'R', 'Rinv', 'P'):
        Mop = ops[name]
        # K-pinch: keep entries preserving fibre weight; then the blocks are diagonal in generation weight
        arr = [(sp.simplify(Mop[idx(gi[g], 0), idx(gi[g], 0)]), sp.simplify(Mop[idx(gi[g], 1), idx(gi[g], 1)])) for g in (1, 2, 3)]
        # check pinched blocks are diagonal (total weight + fibre weight conserved)
        off = [sp.simplify(Mop[idx(i, w), idx(i2, w)]) for w in (0, 1) for i in range(3) for i2 in range(3) if i != i2]
        assert all(o == 0 for o in off)
        r = ratios_from_array(arr)
        print(f"  G1-{name}: X(g,+), X(g,-) = {[(sp.factor(u), sp.factor(dd)) for u, dd in arr]}")
        print(f"     r_k = {[sp.factor(x) for x in r]}")
        print(f"     h12 = {sp.factor(sp.simplify(r[1]/r[0]))}, h23 = {sp.factor(sp.simplify(r[2]/r[1]))}")
        out[('G1', orient, name)] = (arr, r, ordering_report(r, f'G1-{name}'))
        if name == 'R':
            cart = [(q**(2*(1-gi[g])*1), q**(-2*(1-gi[g]))) for g in (1, 2, 3)]
            print("     route-1 check: Cartan part q^{H_W (x) H_V}:", cart,
                  "; R/Cartan =", [(sp.factor(sp.simplify(u/c[0]/q**2)), sp.factor(sp.simplify(dd/c[1]/q**2))) for (u, dd), c in zip(arr, cart)])

print("\n=== Class Delta, G2: generation g <-> V_{2g+1}")
for which, pick in (('highest |g,g>', lambda n: 0), ('lowest |g,-g>', lambda n: n - 1)):
    print(f" vector {which}")
    store = {}
    for g in (1, 2, 3):
        n = 2*g + 1
        ops, P, Js, Wn = delta_family(n, 'G2')
        i = pick(n)
        for name in ('C0', 'X', 'R', 'Rinv', 'P'):
            store.setdefault(name, []).append((sp.simplify(ops[name][idx(i, 0), idx(i, 0)]), sp.simplify(ops[name][idx(i, 1), idx(i, 1)])))
        if which.startswith('highest'):
            Kw = Wn[2]
            for tname, wt in (('tr', sp.eye(n)), ('tr_K', Kw), ('tr_Kinv', Kw.inv())):
                for name in ('P', 'R'):
                    Mop = ops[name]
                    blk = sp.zeros(2)
                    for a_ in (0, 1):
                        for b_ in (0, 1):
                            blk[a_, b_] = sp.simplify(sum(wt[ii, ii]*Mop[idx(ii, a_), idx(ii, b_)] for ii in range(n)))
                    store.setdefault(f'{tname}-{name}', []).append((blk[0, 0], blk[1, 1], blk[0, 1], blk[1, 0]))
    for name, arr in store.items():
        arr2 = [(u, dd) for (u, dd, *rest) in arr]
        r = ratios_from_array(arr2)
        print(f"  G2-{name}: X = {[(sp.factor(u), sp.factor(dd)) for u, dd in arr2]}")
        if any(len(t) > 2 and (t[2] != 0 or t[3] != 0) for t in arr):
            print("     (off-diagonal partial-trace entries nonzero)")
        print(f"     r_k = {[sp.factor(x) for x in r]}")
        out[('G2', which, name)] = (arr2, r, ordering_report(r, f'G2-{name}'))

print("\n=== summary of KC5 (qualitative ordering) ===")
for kname, (arr, r, ok) in out.items():
    print(" ", kname, "KC5 pass" if ok else "KC5 FAIL")
survivors = [k for k, v in out.items() if v[2]]
print("survivors of KC1-KC5:", survivors)

print("\n" + "=" * 70 + "\nDATA COMPARISON (preregistered; run only for survivors)")
if not survivors:
    print("No candidate passed KC1-KC5. Comparison block not run (preregistered rule).")
else:
    ref = {'r1': sp.Rational('0.462'), 'r2': sp.Rational('11.76'), 'r3': sp.Rational('172.1')/sp.Rational('2.86')}
    for k in survivors:
        arr, r, _ = out[k]
        vals = [sp.Abs(sp.N(x.subs(q, Q0))) for x in r]
        pred = {'r1': vals[0], 'r2': vals[1], 'r3': vals[2]}
        refh = {'h12': ref['r2']/ref['r1'], 'h23': ref['r3']/ref['r2']}
        pred.update({'h12': vals[1]/vals[0], 'h23': vals[2]/vals[1]})
        allref = {**ref, **refh}
        ok = all(sp.Rational(4, 5) <= pred[x]/allref[x] <= sp.Rational(5, 4) for x in allref)
        print(k, {x: (sp.N(pred[x], 6), sp.N(allref[x], 6)) for x in allref}, "PASS" if ok else "FAIL")
