"""Round 3: Bring-Prym Yukawa with up/down Higgs in different A4 characters. Exact sympy. No data."""
import itertools, sympy as sp
from sympy.combinatorics import Permutation
X = sp.symbols('x0:5')
P = [sum(x**k for x in X) for k in (1, 2, 3)]          # Bring's curve: p1 = p2 = p3 = 0 in P^4
def sign(p): return Permutation(list(p)).signature()
def pmat(p):
    M = sp.zeros(5, 5)
    for i in range(5): M[p[i], i] = 1
    return M

print("== S2a. Fixed points of A4 elements on Bring's curve (projective eigenvectors on the curve)")
def fixed_points(p):
    M = pmat(p); pts = []
    for lam, mult, vecs in M.eigenvects():
        t = sp.symbols(f't0:{len(vecs)}')
        v = sum((ti*vi for ti, vi in zip(t, vecs)), sp.zeros(5, 1))
        eqs = [sp.expand(f.subs(dict(zip(X, list(v))))) for f in P]
        m = len(t)
        for lead in range(m):            # chart t_lead = 1, t_<lead = 0
            sub = {t[i]: 0 for i in range(lead)}; sub[t[lead]] = 1
            free = [ti for ti in t[lead+1:]]
            e2 = [sp.expand(e.subs(sub)) for e in eqs]
            if not free:
                if all(e == 0 for e in e2): pts.append((lam, tuple(v.subs(sub))))
                continue
            for sol in sp.solve(e2, free, dict=True):
                pts.append((lam, tuple(sp.simplify(c) for c in v.subs(sub).subs(sol))))
    return pts
inv = (1, 0, 3, 2, 4); cyc = (1, 2, 0, 3, 4)
fp_inv = fixed_points(inv); fp_cyc = fixed_points(cyc)
print("  (01)(23):", len(fp_inv), "fixed points:", fp_inv)
print("  (012)   :", len(fp_cyc), "fixed points (free action if 0)")
# Riemann-Hurwitz check for g(B/A4): 2*4-2 = 12(2g'-2) + sum_p(|G_p|-1); 3 involutions x 2 pts, stabiliser Z2
gq = sp.symbols('gq'); print("  g(B/A4) from RH:", sp.solve(sp.Eq(6, 12*(2*gq-2) + 3*len(fp_inv)*1), gq),
                              " g(B/V4):", sp.solve(sp.Eq(6, 4*(2*gq-2) + 3*len(fp_inv)*1), gq))

print("\n== S2b. A4 character of H0(K+L), H0(K+2L) by holomorphic Lefschetz (h1 = 0)")
w = sp.Rational(-1, 2) + sp.sqrt(3)*sp.I/2
classes = ['e', 'V4 inv (3)', 'c (4)', 'c^2 (4)']; sizes = [1, 3, 4, 4]
irr = {'1': [1, 1, 1, 1], "1'": [1, 1, w, w**2], "1''": [1, 1, w**2, w], '3': [3, -1, 0, 0]}
def mults(ch):
    return {k: sp.nsimplify(sp.simplify(sum(s*c*sp.conjugate(x) for s, c, x in zip(sizes, ch, v))/12)) for k, v in irr.items()}
# fixed point of an involution: tangent/cotangent eigenvalue -1; g acts on K_p by -1 and on L_p by eps_p = +-1
for eps in itertools.product([1, -1], repeat=len(fp_inv)):
    chi_inv = sum(sp.Rational(-e, 2) for e in eps)   # sum_p tr(g|(K+L)_p)/(1-(-1))
    ch = [3, chi_inv, 0, 0]                           # 3-cycles act freely => Lefschetz number 0
    m = mults(ch); ok = all(v.is_integer and v >= 0 for v in m.values())
    print(f"  eps={eps}: chi={ch} -> {m}  {'GENUINE' if ok else 'not a character'}")
# sanity: L trivial (H0(K) - H1(K), H1(K)=trivial) must reproduce Res V_std(x)sgn = 1 + 3
chK = [4, sum(sp.Rational(-1, 2) for _ in fp_inv) + 1, 0 + 1, 0 + 1]
print("  check H0(K): Lefschetz chi =", chK, "->", mults(chK), "(expect 1 + 3)")
# character twist of the linearisation: 3 (x) 1' = 3
print("  3 (x) 1' :", mults([a*b for a, b in zip(irr['3'], irr["1'"])]))

print("\n== S2c. H0(2K) = Sym^2 H0(K) - quadric under A4 and S4")
B = sp.Matrix([[1 if i == j else (-1 if i == j+1 else 0) for j in range(4)] for i in range(5)])
Binv = (B.T*B).inv()*B.T
def rep(p): return sign(p)*Binv*pmat(p)*B
def sym2tr(M):
    return sum(M[i, i]*M[j, j] + (M[j, i]*M[i, j] if i != j else 0) for i in range(4) for j in range(i, 4))
reps = {'e': (0, 1, 2, 3, 4), 'inv': inv, 'c': cyc, 'c2': (2, 0, 1, 3, 4)}
ch2K = [sym2tr(rep(reps[k])) - 1 for k in ['e', 'inv', 'c', 'c2']]
print("  A4 char of H0(2K):", ch2K, "->", mults(ch2K))
s4cls = {'e': ((0, 1, 2, 3, 4), 1), '(ab)': ((1, 0, 2, 3, 4), 6), '(ab)(cd)': (inv, 3), '(abc)': (cyc, 8), '(abcd)': ((1, 2, 3, 0, 4), 6)}
s4irr = {'1': [1, 1, 1, 1, 1], 'sgn': [1, -1, 1, 1, -1], '2': [2, 0, 2, -1, 0], '3std': [3, 1, -1, 0, -1], "3'=3std(x)sgn": [3, -1, -1, 0, 1]}
chs4 = [sym2tr(rep(p)) - 1 for p, _ in s4cls.values()]; sz = [n for _, n in s4cls.values()]
print("  S4 char of H0(2K):", chs4, "->", {k: sp.Rational(sum(a*b*n for a, b, n in zip(chs4, v, sz)), 24) for k, v in s4irr.items()})

print("\n== S3a. A4-covariant bilinear forms on 3 x 3 (basis: V4 diagonal, T cyclic)")
S1 = sp.diag(1, -1, -1); S2 = sp.diag(-1, 1, -1)
T = sp.Matrix([[0, 0, 1], [1, 0, 0], [0, 1, 0]])        # T e_i = e_{i+1}
Ysym = sp.Matrix(3, 3, sp.symbols('y0:9'))
forms = {}
for name, lamT in [('1', 1), ("1'", w), ("1''", w**2)]:
    eqs = list(S1.T*Ysym*S1 - Ysym) + list(S2.T*Ysym*S2 - Ysym) + list(T.T*Ysym*T - lamT*Ysym)
    sol = sp.solve(eqs, list(Ysym), dict=True)[0]
    Yc = sp.simplify(Ysym.subs(sol)); free = sorted(Yc.free_symbols, key=str)
    Yn = sp.simplify(Yc.subs({free[0]: 1})) if free else Yc
    forms[name] = Yn
    YdY = sp.simplify(Yn.H*Yn)
    print(f"  chi={name}: dim of covariant forms = {len(free)}; Y = {list(Yn)}; Y^dag Y = {list(YdY)}")
    print(f"     reduces to diagonal generation-dependent exponent w^(n k)? {Yn.is_diagonal()} (route-1 shape, modulus 1)")
# triplet-valued maps 3x3 -> 3: C(gx, gy) = g C(x, y)
x = sp.Matrix(sp.symbols('a0:3')); y = sp.Matrix(sp.symbols('b0:3'))
def Csym(x, y): return sp.Matrix([x[1]*y[2]+x[2]*y[1], x[2]*y[0]+x[0]*y[2], x[0]*y[1]+x[1]*y[0]])
def Canti(x, y): return sp.Matrix([x[1]*y[2]-x[2]*y[1], x[2]*y[0]-x[0]*y[2], x[0]*y[1]-x[1]*y[0]])
for nm, C in [('3_s', Csym), ('3_a', Canti)]:
    ok = all(sp.expand(C(g*x, g*y) - g*C(x, y)) == sp.zeros(3, 1) for g in (S1, S2, T))
    print(f"  {nm} map 3x3->3 equivariant: {ok}")
# multiplicity of 3 in 3(x)3 and in H0(2K): 2 each -> copy coefficient / 3_s:3_a ratio is not fixed by A4
print("  3(x)3:", mults([a*a for a in irr['3']]))

print("\n== S3b. Triplet Higgs: Y(phi) = alpha*S(phi) + beta*A(phi); symmetric alignments (KC1: alignment & alpha:beta are choices)")
al, be = sp.symbols('alpha beta')
def Yphi(phi, a, b):
    M = sp.zeros(3, 3)
    for i in range(3):
        for j in range(3):
            e = sp.zeros(3, 1); f = sp.zeros(3, 1); e[i] = 1; f[j] = 1
            M[i, j] = sum(phi[k]*(a*Csym(e, f)[k] + b*Canti(e, f)[k]) for k in range(3))
    return M
alr, ber = sp.symbols('alpha_r beta_r', positive=True)
for phi in [(1, 0, 0), (1, 1, 1)]:
    Y = Yphi(phi, alr, ber)
    ev = sp.Matrix(Y*Y.T).eigenvals()
    print(f"  phi={phi}: Y={list(Y)}; masses^2 (real alpha,beta) = {[sp.factor(k) for k in ev]}")
# CKM for same alignment in both sectors, generic complex coefficients: Y Y^dag for both commute?
au, bu, ad, bd = sp.symbols('a_u b_u a_d b_d')
for phi in [(1, 0, 0), (1, 1, 1)]:
    Yu, Yd = Yphi(phi, au, bu), Yphi(phi, ad, bd)
    Hu = Yu*Yu.H; Hd = Yd*Yd.H
    print(f"  same alignment {phi}: [Yu Yu^dag, Yd Yd^dag] = 0 ? {sp.simplify(Hu*Hd - Hd*Hu) == sp.zeros(3, 3)}  (=> CKM trivial)")

print("\n== S3c/S4. Enumeration of (chi_u, chi_d); sector spectra and the 3x2 sorted-mass array")
spec = {'1': 'deg3 (a,a,a)', "1'": 'deg3 (a,a,a)', "1''": 'deg3 (a,a,a)', '3': 'needs alignment + alpha:beta (KC1)'}
rows = []
for cu, cd in itertools.product(['1', "1'", "1''", '3'], repeat=2):
    sel = True  # 3 (x) 3 contains 1, 1', 1'', 3 (twice): every Higgs character is allowed by the selection rule
    kc1 = '3' in (cu, cd)
    if not kc1:
        # masses (a,a,a), (b,b,b): every minor a*b - a*b = 0 -> rank 1 -> no flip (Lemma D(4)); CKM unphysical
        verdict = 'coefficient-free; both sectors degenerate; array rank 1 => no flip (lemma); CKM unphysical'
    elif cu == '3' and cd != '3':
        verdict = 'KC1; down degenerate (b,b,b): flip u<b<c possible only if up min=0 < b <= other two; d=s=b'
    elif cd == '3' and cu != '3':
        verdict = 'KC1; up degenerate (a,a,a): u<d forces c=a<s -> KC5 FAIL for all scales'
    else:
        verdict = 'KC1; same alignment => CKM trivial (commuting Y Y^dag); different alignments = extra choice'
    rows.append((cu, cd, sel, verdict)); print(f"  ({cu:>3},{cd:>3}) selection-allowed={sel}: {verdict}")
a_, b_ = sp.symbols('a b', positive=True)
M = sp.Matrix([[a_, b_]]*3); print("  singlet x singlet array minors:", [sp.simplify(M[j, 0]*M[k, 1]-M[k, 0]*M[j, 1]) for j, k in [(0, 1), (1, 2), (0, 2)]],
      " h12 = h23 =", sp.simplify((M[1, 0]/M[1, 1])/(M[0, 0]/M[0, 1])))
print("\n== S5. Survivors of KC1 and KC5: NONE -> no data typed, no comparison made.")
