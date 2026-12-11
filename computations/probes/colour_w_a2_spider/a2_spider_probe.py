"""Colour W as a Kuperberg A2 spider in the aether category.

Exact over Q(q, t). Preregistration: PREREGISTRATION.md (commit a27c2a012).
Relations are the Cautis-Kamnitzer-Morrison ladder form of the sl3 web category:
  R1 associativity  M12 (1 x M11) = M21 (M11 x 1)       (and coassociativity of splits)
  R2 digons         M11 S11 = [2] 1_Y,  M12 S12 = [3],  M21 S21 = [3]
  R3 square switch  (M11x1)(1xS11)(1xM11)(S11x1) = 1_{YX} + S21 M21     on Y(x)X
                    (1xM11)(S11x1)(M11x1)(1xS11) = 1_{XY} + S12 M12     on X(x)Y
                    (2,2) commutation on Y(x)Y
  Z  zigzags        (M12 x 1)(1 x S21) and (1 x M21)(S12 x 1) are scalars on X.
No floating point anywhere.
"""
import itertools, json, sys
import sympy as sp

q, t = sp.symbols('q t', nonzero=True)

def qint(n, v):
    return sp.simplify((v**n - v**(-n)) / (v - 1/v))

# ---------------- U_t(sl2) modules ----------------
def sl2_irrep(n, v=t):
    d = n + 1
    E = sp.zeros(d); F = sp.zeros(d); K = sp.zeros(d)
    for i in range(d):
        K[i, i] = v**(n - 2*i)
        if i >= 1: E[i-1, i] = qint(n - i + 1, v)
        if i + 1 < d: F[i+1, i] = qint(i + 1, v)
    return dict(E=E, F=F, K=K, C=sp.zeros(d))   # C = U(1) charge (diagonal)

def direct_sum(*mods):
    out = {}
    for key in ('E', 'F', 'K', 'C'):
        out[key] = sp.diag(*[m[key] for m in mods])
    return out

def with_charge(m, c):
    m = dict(m); m['C'] = sp.eye(m['K'].shape[0]) * c; return m

def kron(A, B):
    return sp.kronecker_product(A, B)

def tensor(A, B):
    I_A = sp.eye(A['K'].shape[0]); I_B = sp.eye(B['K'].shape[0])
    return dict(E=kron(A['E'], B['K']) + kron(I_A, B['E']),
                F=kron(A['F'], I_B) + kron(A['K'].inv(), B['F']),
                K=kron(A['K'], B['K']),
                C=kron(A['C'], I_B) + kron(I_A, B['C']))

def unit():
    return dict(E=sp.zeros(1), F=sp.zeros(1), K=sp.eye(1), C=sp.zeros(1))

def hom_basis(A, B):
    """Basis of equivariant maps A -> B (E, F, K and U(1) charge)."""
    m, n = B['K'].shape[0], A['K'].shape[0]
    syms = sp.symbols(f'h0:{m*n}')
    M = sp.Matrix(m, n, syms)
    eqs = []
    for key in ('E', 'F', 'K', 'C'):
        eqs += list(M * A[key] - B[key] * M)
    sol = sp.linsolve([sp.together(e) for e in eqs if e != 0], syms)
    (gen,) = sol
    free = sorted(set().union(*[sp.sympify(x).free_symbols for x in gen]) & set(syms), key=str)
    basis = []
    for f in free:
        sub = {g: (1 if g == f else 0) for g in free}
        basis.append(sp.Matrix(m, n, [sp.simplify(sp.sympify(x).subs(sub)) for x in gen]))
    return basis

def I(mod):
    return sp.eye(mod['K'].shape[0])

# ---------------- generic relation checker ----------------
def relations(X, Y, maps, qq):
    M11, M12, M21, S11, S12, S21 = (maps[k] for k in ('M11', 'M12', 'M21', 'S11', 'S12', 'S21'))
    IX, IY = I(X), I(Y)
    out = {}
    out['R1_assoc'] = M12 * kron(IX, M11) - M21 * kron(M11, IX)
    out['R1_coassoc'] = kron(IX, S11) * S12 - kron(S11, IX) * S21
    out['R2_digon11'] = M11 * S11 - qint(2, qq) * IY
    out['R2_digon12'] = M12 * S12 - sp.Matrix([[qint(3, qq)]])
    out['R2_digon21'] = M21 * S21 - sp.Matrix([[qint(3, qq)]])
    sqYX = kron(M11, IX) * kron(IX, S11) * kron(IX, M11) * kron(S11, IX)
    out['R3_square_YX'] = sqYX - kron(IY, IX) - S21 * M21
    sqXY = kron(IX, M11) * kron(S11, IX) * kron(M11, IX) * kron(IX, S11)
    out['R3_square_XY'] = sqXY - kron(IX, IY) - S12 * M12
    lhs = kron(M11, IY) * kron(IX, S12) * kron(IX, M12) * kron(S11, IY)
    rhs = kron(IY, M11) * kron(S21, IX) * kron(M21, IX) * kron(IY, S11)
    out['R3_comm_YY'] = lhs - rhs
    Z1 = kron(M12, IX) * kron(IX, S21)
    Z2 = kron(IX, M21) * kron(S12, IX)
    out['Z1'] = Z1; out['Z2'] = Z2
    return out

# ---------------- C2 / C3: restriction of U_q(gl3) maps ----------------
def gl3_fundamental_maps():
    """q-exterior maps on C^3 for U_q(gl3), Jimbo R-matrix conventions.
    Returns (M11, S11, M12, S12, M21, S21) with Y = Lambda^2_q C^3 (3-dim)."""
    n = 3
    def e(i):
        v = sp.zeros(n, 1); v[i] = 1; return v
    # Jimbo braid on C3 x C3: R e_i e_i = q e_i e_i; R e_i e_j = e_j e_i (i<j);
    # R e_j e_i = e_i e_j + (q - 1/q) e_j e_i (i<j).
    R = sp.zeros(n*n)
    idx = lambda i, j: i*n + j
    for i in range(n):
        for j in range(n):
            if i == j: R[idx(i, i), idx(i, i)] = q
            elif i < j: R[idx(j, i), idx(i, j)] = 1
            else:
                R[idx(j, i), idx(i, j)] = 1
                R[idx(i, j), idx(i, j)] = q - 1/q
    # antisymmetric eigenspace: eigenvalue -1/q
    A = (R + sp.eye(n*n) / q).applyfunc(sp.simplify)
    ns = A.T.nullspace()  # left kernel gives projection rows? use explicit basis instead
    # explicit basis of Lambda^2: w_{ij} = e_i e_j - q e_j e_i  (i<j)  (check eigenvalue below)
    pairs = [(0, 1), (0, 2), (1, 2)]
    W = []
    for (i, j) in pairs:
        v = kron(e(i), e(j)) - q * kron(e(j), e(i))
        W.append(v)
    S11 = sp.Matrix.hstack(*W)
    chk = (R * S11 + S11 / q).applyfunc(sp.simplify)
    if chk != sp.zeros(*chk.shape):
        # try other sign convention
        W = [kron(e(i), e(j)) - (1/q) * kron(e(j), e(i)) for (i, j) in pairs]
        S11 = sp.Matrix.hstack(*W)
        chk = (R * S11 + S11 / q).applyfunc(sp.simplify)
        assert chk == sp.zeros(*chk.shape), 'Lambda^2 basis not antisymmetric'
    # M11: R-equivariant projection = (q - R)/(q + 1/q) restricted, expressed in W coords
    P = ((q * sp.eye(n*n) - R) / (q + 1/q)).applyfunc(sp.simplify)   # idempotent onto -1/q space
    # coordinates: solve S11 * c = P x
    G = (S11.T * S11).applyfunc(sp.simplify)
    M11 = (G.inv() * S11.T * P).applyfunc(sp.simplify)
    assert (M11 * S11 - sp.eye(3)).applyfunc(sp.simplify) == sp.zeros(3), 'M11 S11'
    # Lambda^3: one-dim antisymmetric part of C3^{x3}: q-antisymmetrizer vector
    R12 = kron(R, sp.eye(n)); R23 = kron(sp.eye(n), R)
    B = sp.Matrix.vstack((R12 + sp.eye(27)/q), (R23 + sp.eye(27)/q)).applyfunc(sp.simplify)
    top = B.nullspace()
    assert len(top) == 1
    v3 = top[0].applyfunc(sp.simplify)
    # S12: 1 -> X (x) Y ; S21: 1 -> Y (x) X  (coordinates of v3)
    SXY = kron(sp.eye(3), S11); SYX = kron(S11, sp.eye(3))
    S12 = (SXY.T * SXY).inv() * SXY.T * v3
    S21 = (SYX.T * SYX).inv() * SYX.T * v3
    assert (SXY * S12 - v3).applyfunc(sp.simplify) == sp.zeros(27, 1)
    assert (SYX * S21 - v3).applyfunc(sp.simplify) == sp.zeros(27, 1)
    return R, S11.applyfunc(sp.simplify), M11, S12.applyfunc(sp.simplify), S21.applyfunc(sp.simplify)

def solve_levi():
    R, S11, M11, S12, S21 = gl3_fundamental_maps()
    # M12, M21: X(x)Y -> 1 projecting onto Lambda^3; take generic multiples of the
    # unique U_q(gl3)-equivariant functionals and fix scalars by the digons.
    # Equivariant functional on X(x)Y: use U_q(gl3) generators on C^3.
    n = 3
    def gl3_gens():
        gens = []
        for k in range(2):
            Ek = sp.zeros(n); Fk = sp.zeros(n); Kk = sp.eye(n)
            Ek[k, k+1] = 1; Fk[k+1, k] = 1; Kk[k, k] = q; Kk[k+1, k+1] = 1/q
            gens.append((Ek, Fk, Kk))
        return gens
    gens = gl3_gens()
    def mod_from(Ek, Fk, Kk):
        return dict(E=Ek, F=Fk, K=Kk, C=sp.zeros(n))
    # build Y-module action from Lambda^2 inside X(x)X
    a, b, c, d = sp.symbols('a b c d')
    # functional ansatz
    fXY = sp.Matrix(1, 9, sp.symbols('f0:9'))
    fYX = sp.Matrix(1, 9, sp.symbols('g0:9'))
    eqs = []
    for (Ek, Fk, Kk) in gens:
        X = mod_from(Ek, Fk, Kk)
        XX = tensor(X, X)
        # Y action: M11 * (XX action) * S11
        Y = {k: (M11 * XX[k] * S11).applyfunc(sp.simplify) for k in ('E', 'F', 'K')}
        Y['C'] = sp.zeros(3)
        XY = tensor(X, Y); YX = tensor(Y, X)
        for key in ('E', 'F'):
            eqs += list(fXY * XY[key]); eqs += list(fYX * YX[key])
        eqs += list(fXY * XY['K'] - fXY); eqs += list(fYX * YX['K'] - fYX)
    sol = sp.solve([sp.together(e) for e in eqs], list(fXY) + list(fYX), dict=True)
    s = sol[0]
    M12 = fXY.subs(s); M21 = fYX.subs(s)
    fr12 = sorted(M12.free_symbols - {q}, key=str); fr21 = sorted(M21.free_symbols - {q}, key=str)
    assert len(fr12) == 1 and len(fr21) == 1
    c12 = sp.solve(sp.simplify((M12 * S12)[0] - qint(3, q)), fr12[0])[0]
    c21 = sp.solve(sp.simplify((M21 * S21)[0] - qint(3, q)), fr21[0])[0]
    M12 = M12.subs(fr12[0], c12).applyfunc(sp.simplify)
    M21 = M21.subs(fr21[0], c21).applyfunc(sp.simplify)
    # normalise M11, S11 so the digon is [2]
    S11n = S11 * qint(2, q)
    maps = dict(M11=M11, S11=S11n, M12=M12, M21=M21, S12=S12, S21=S21)
    return maps, gens

def check_levi(report):
    maps, gens = solve_levi()
    X = dict(K=sp.eye(3))
    Y = dict(K=sp.eye(3))
    rel = relations(X, Y, maps, q)
    res = {}
    for k, v in rel.items():
        vs = v.applyfunc(sp.simplify)
        if k in ('Z1', 'Z2'):
            diag = [vs[i, i] for i in range(3)]
            off = all(vs[i, j] == 0 for i in range(3) for j in range(3) if i != j)
            res[k] = dict(scalar=bool(off and len(set(diag)) == 1), value=str(sp.factor(diag[0])) if off else str(vs))
        else:
            res[k] = (vs == sp.zeros(*vs.shape))
    # A_q(sl2) ⊂ U_q(sl3): equivariance of every map under (E1, F1, K1) alone is
    # inherited; record it explicitly.
    E1, F1, K1 = gens[0]
    Xs = dict(E=E1, F=F1, K=K1, C=sp.zeros(3))
    XX = tensor(Xs, Xs)
    Ys = {k: (maps['M11'] / qint(2, q) * XX[k] * maps['S11'] / 1).applyfunc(sp.simplify) for k in ('E', 'F', 'K')}
    res['sl2_equivariance_M11'] = all(((maps['M11'] * XX[k]) - (Ys[k] * maps['M11'])).applyfunc(sp.simplify) == sp.zeros(3, 9) for k in ('E', 'F', 'K'))
    # decomposition of X under U_q(sl2) = <E1,F1,K1>: weights of K1 on e1,e2,e3
    res['K1_on_X'] = [str(K1[i, i]) for i in range(3)]
    # pivotal comparison: web pivotal K_{2rho} = K1^2 K2^2 ~ diag(q^2, 1, q^-2)
    E2, F2, K2 = gens[1]
    piv_web = (K1 * K1 * K2 * K2)
    # careful: K1 = diag(q,1/q,1), K2 = diag(1,q,1/q); K_{2rho}=K1^2 K2^2 = diag(q^2,1,q^-2)
    res['web_pivotal_on_X'] = [str(sp.simplify(piv_web[i, i])) for i in range(3)]
    res['web_loop'] = str(sp.factor(piv_web.trace()))
    res['D_loop_candidates_standard_sl2'] = [str(sp.expand(1 + qint(2, q))), str(sp.expand(1 - qint(2, q)))]
    res['D_loop_conventionD_rank2'] = str(sp.expand(qint(2, q)))
    res['loop_eq_[3]_web'] = sp.simplify(piv_web.trace() - qint(3, q)) == 0
    res['loop_eq_[3]_standard_sl2'] = [sp.simplify(1 + s*qint(2, q) - qint(3, q)) == 0 for s in (1, -1)]
    # ratio web pivotal / sl2 pivotal on simple summands V=span(e1,e2), 1=span(e3)
    res['ratio_on_V'] = str(sp.simplify(piv_web[0, 0] / K1[0, 0])), str(sp.simplify(piv_web[1, 1] / K1[1, 1]))
    res['ratio_on_1'] = str(sp.simplify(piv_web[2, 2] / K1[2, 2]))
    report['C2_C3_levi'] = res
    return maps

# ---------------- fullness counts ----------------
def hom_dims(report):
    V = sl2_irrep(1); one = unit(); V2 = sl2_irrep(2)
    out = {}
    # C1
    X = V2
    out['C1_Hom(1,X^3)'] = len(hom_basis(one, tensor(tensor(X, X), X)))
    out['C1_Hom(1,X^2)'] = len(hom_basis(one, tensor(X, X)))
    # C2
    X = direct_sum(V, one)
    out['C2_Hom(1,X^3)'] = len(hom_basis(one, tensor(tensor(X, X), X)))
    out['C2_Hom(1,X^2)'] = len(hom_basis(one, tensor(X, X)))
    # C3: V charge 1, det^-1 charge -2 (sl2 trivial)
    X = direct_sum(with_charge(V, 1), with_charge(one, -2))
    out['C3_Hom(1,X^3)'] = len(hom_basis(one, tensor(tensor(X, X), X)))
    out['C3_Hom(1,X^2)'] = len(hom_basis(one, tensor(X, X)))
    out['A2_Hom(1,W^3)'] = 1; out['A2_Hom(1,W^2)'] = 0
    report['fullness'] = out

# ---------------- C1: spin-1, Groebner over all scalars ----------------
def check_principal(report):
    V2 = sl2_irrep(2); one = unit()
    X = Y = V2
    XX = tensor(X, X)
    b = dict(M11=hom_basis(XX, Y), S11=hom_basis(Y, XX),
             M12=hom_basis(tensor(X, Y), one), M21=hom_basis(tensor(Y, X), one),
             S12=hom_basis(one, tensor(X, Y)), S21=hom_basis(one, tensor(Y, X)))
    dims = {k: len(v) for k, v in b.items()}
    a = sp.symbols('a0:6')
    maps = {k: a[i] * b[k][0] for i, k in enumerate(('M11', 'S11', 'M12', 'M21', 'S12', 'S21'))}
    rel = relations(X, Y, maps, q)
    eqs = set()
    for k, v in rel.items():
        if k in ('Z1', 'Z2'):
            # scalar on X: off-diagonal zero automatically by Schur (X simple); skip
            continue
        for e in v:
            e = sp.factor(sp.together(e))
            if e != 0:
                num, den = sp.fraction(e)
                eqs.add(sp.expand(num))
    eqs = sorted(eqs, key=lambda e: len(str(e)))
    # gauge: the products P1=a0*a1, P2=a2*a4, P3=a3*a5 and ratio a2/a3 are invariant up to rescaling.
    G = sp.groebner(list(eqs) + [a[0]*a[1]*a[2]*a[3]*a[4]*a[5]*sp.Symbol('u') - 1],
                    *(list(a) + [sp.Symbol('u'), t, q]), order='lex')
    elim = [g for g in G.exprs if g.free_symbols <= {t, q}]
    report['C1_principal'] = dict(hom_dims=dims,
                                  n_equations=len(eqs),
                                  eliminant_in_t_q=[str(sp.factor(g)) for g in elim],
                                  groebner_is_one=(list(G.exprs) == [1]))
    return G

# ---------------- Kazhdan-Wenzl 3-cocycle on Z/3 and its pull-back to Z ----------------
def kw_checks(report):
    w = lambda a, b, c: (a % 3) * (((b % 3) + (c % 3)) // 3) % 3   # exponent of zeta
    cocycle = all((w(b, c, d) + w(a, b + c, d) + w(a, b, c) - w(a + b, c, d) - w(a, b, c + d)) % 3 == 0
                  for a in range(3) for b in range(3) for c in range(3) for d in range(3))
    beta = lambda a, b: (a % 3) * (b // 3)
    rng = range(-9, 10)
    coboundary = all(((beta(b, c) - beta(a + b, c) + beta(a, b + c) - beta(a, b)) - w(a, b, c)) % 3 == 0
                     for a in rng for b in rng for c in rng)
    # non-triviality on Z/3: evaluate the invariant omega(1,1,1)*omega(1,2,1)... use the standard
    # detector: prod_{k=0}^{2} omega(1, k, 1) = zeta^{sum} with sum != 0 mod 3
    det = sum(w(1, k, 1) for k in range(3)) % 3
    report['kazhdan_wenzl'] = dict(cocycle_on_Z3=cocycle, pullback_to_Z_is_coboundary_on_m9_9=coboundary,
                                   detector_exponent_mod3=det)

if __name__ == '__main__':
    report = {}
    kw_checks(report)
    hom_dims(report)
    check_levi(report)
    check_principal(report)
    print(json.dumps(report, indent=1, default=str))
