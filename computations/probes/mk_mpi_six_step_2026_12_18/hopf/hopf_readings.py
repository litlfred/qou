"""Coloured Hopf-link readings of m_K^2/m_pi^2 (preregistered in PREREGISTRATION.md).

Exact sympy only, no floats. q = s^3 (s = corpus cube root t) so sl3 fractional powers are Laurent.
"""
import itertools
import sympy as sp

s = sp.symbols('s', positive=True)
q = s**3


def qi(n, x=q):
    return sp.cancel((x**n - x**-n) / (x - x**-1))


P = sp.factor(qi(3) * qi(4))


def simp(e):
    return sp.factor(sp.cancel(sp.together(e)))


# ---------------- sl2 ----------------
def theta2(a):
    return q**sp.Rational(a * a - 1, 2)


def J2(a, b, power=1):
    """Hopf (power=1: double braiding once). power = n gives closure of sigma^{2n} in B2."""
    tot = 0
    for c in range(abs(a - b) + 1, a + b, 2):
        tot += qi(c) * (theta2(c) / (theta2(a) * theta2(b)))**power
    return sp.cancel(tot)


def J2_rmatrix(a, b):
    """Explicit U_q(sl2) R-matrix: J = tr((K x K) Rcheck^2) on V_a (x) V_b."""
    v = s**sp.Rational(3, 2)  # placeholder not used
    def rep(d):
        H = sp.diag(*[d - 1 - 2 * k for k in range(d)])
        F = sp.zeros(d)
        E = sp.zeros(d)
        for k in range(d - 1):
            F[k + 1, k] = 1
            E[k, k + 1] = qi(k + 1) * qi(d - k - 1)
        return H, E, F
    Ha, Ea, Fa = rep(a)
    Hb, Eb, Fb = rep(b)
    def kron(A, B):
        return sp.Matrix(sp.BlockMatrix([[A[i, j] * B for j in range(A.cols)] for i in range(A.rows)]).as_explicit())
    n = a * b
    # q^{H x H / 2}
    D = sp.diag(*[q**sp.Rational(Ha[i, i] * Hb[j, j], 2) for i in range(a) for j in range(b)])
    S = sp.zeros(n)
    fact = 1
    for m in range(0, min(a, b)):
        if m > 0:
            fact *= qi(m)
        coeff = (q - 1 / q)**m / fact * q**sp.Rational(m * (m - 1), 2)
        S += coeff * kron(Ea**m, Fb**m)
    R = D * S  # acts V_a (x) V_b
    # swap matrix V_a(x)V_b -> V_b(x)V_a
    Pab = sp.zeros(n)
    for i in range(a):
        for j in range(b):
            Pab[j * a + i, i * b + j] = 1
    Rc1 = Pab * R  # V_a V_b -> V_b V_a
    # second crossing: R on V_b (x) V_a then swap back
    Db = sp.diag(*[q**sp.Rational(Hb[j, j] * Ha[i, i], 2) for j in range(b) for i in range(a)])
    Sb = sp.zeros(n)
    fact = 1
    for m in range(0, min(a, b)):
        if m > 0:
            fact *= qi(m)
        coeff = (q - 1 / q)**m / fact * q**sp.Rational(m * (m - 1), 2)
        Sb += coeff * kron(Eb**m, Fa**m)
    Pba = Pab.T
    Rc2 = Pba * (Db * Sb)
    M = Rc2 * Rc1
    K = sp.diag(*[q**(Ha[i, i] + Hb[j, j]) for i in range(a) for j in range(b)])
    return sp.cancel((K * M).trace())


# ---------------- sl3 ----------------
e = [sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])]
proj = lambda x: x - sp.Rational(sum(x), 3) * sp.Matrix([1, 1, 1])
ip = lambda x, y: (proj(x).T * proj(y))[0]
rho = sp.Matrix([1, 0, -1])
pos = [e[0] - e[1], e[1] - e[2], e[0] - e[2]]
w1 = proj(e[0]); w2 = proj(e[0] + e[1])


def weights_sl3(lam):
    """weights (with multiplicity) of irrep (n,0) or (0,n) or (1,1)-type via Sym/dual; supports (n,0),(0,n)."""
    n1, n2 = lam
    if n2 == 0:
        return [proj(sum((e[i] for i in c), sp.zeros(3, 1))) for c in itertools.combinations_with_replacement(range(3), n1)]
    if n1 == 0:
        return [-proj(sum((e[i] for i in c), sp.zeros(3, 1))) for c in itertools.combinations_with_replacement(range(3), n2)]
    raise NotImplementedError


def hw(lam):
    return lam[0] * w1 + lam[1] * w2


def dimq3(lam):
    m = hw(lam) + rho
    return sp.cancel(sp.prod([qi(ip(m, a)) / qi(ip(rho, a)) for a in pos]))


def J3(lam, mu):
    m = hw(mu) + rho
    ch = sum(q**(2 * ip(wt, m)) for wt in weights_sl3(lam))
    return sp.cancel(dimq3(mu) * ch)


def theta3(lam):
    l = hw(lam)
    return q**ip(l, l + 2 * rho)


# ---------------- tests ----------------
def checks(R):
    out = {}
    for name, X in [('R', R), ('R^2', R**2), ('1/R', 1 / R), ('1/R^2', R**-2)]:
        X = sp.cancel(X)
        exact = sp.simplify(X - P) == 0
        ratio = sp.cancel(X / P)
        mono = False
        n, d = sp.fraction(ratio)
        for sign in (1, -1):
            r2 = sp.cancel(ratio * sign)
            num, den = sp.fraction(r2)
            if sp.Poly(num, s).is_monomial and sp.Poly(den, s).is_monomial and sp.Poly(num, s).LC() == sp.Poly(den, s).LC():
                mono = True
        out[name] = (exact, mono)
    return out


def at1(e):
    return sp.limit(e, s, 1)


results = []


def record(tag, desc, IK, Ipi, mirror=True):
    R = sp.cancel(IK / Ipi)
    c = checks(R)
    v1 = at1(R)
    pion_abs = at1(Ipi)
    passA = any(x[0] for x in c.values())
    passB = any(x[1] for x in c.values())
    passC = v1 in (12, sp.Rational(1, 12)) or sp.simplify(v1**2 - 12) == 0 or sp.simplify(v1**2 - sp.Rational(1, 12)) == 0
    mir = None
    if mirror:
        Rm = sp.cancel(R.subs(s, 1 / s))
        cm = checks(Rm)
        mir = any(x[0] or x[1] for x in cm.values())
    results.append((tag, desc, simp(IK), simp(Ipi), simp(R), v1, pion_abs, passA, passB, passC, mir))


if __name__ == '__main__':
    print('target P =', P, ' P(1) =', at1(P))
    # cross-check channel formula against explicit R-matrix and [ab]
    for a, b in [(2, 2), (2, 3), (3, 3), (2, 4), (3, 4)]:
        jc = J2(a, b); jr = J2_rmatrix(a, b)
        print(f'xcheck J2({a},{b}): channel==[ab]: {sp.simplify(jc - qi(a*b)) == 0}; '
              f'R-matrix==channel: {sp.simplify(jr - jc) == 0} (R-matrix={sp.factor(jr)})')
    # sl3 sanity: J3 symmetric, J3(0,mu)=dimq, dimq W = [3]
    print('sl3 dim_q W == [3]:', sp.simplify(dimq3((1, 0)) - qi(3)) == 0)
    print('sl3 dim_q Sym^2 == [3][4]/[2]:', sp.simplify(dimq3((2, 0)) - qi(3) * qi(4) / qi(2)) == 0)
    print('sl3 J3 symmetric on (1,0),(0,2):', sp.simplify(J3((1, 0), (0, 2)) - J3((0, 2), (1, 0))) == 0)
    print('sl3 J3((2,0),(0,4)) symmetric:', sp.simplify(J3((2, 0), (0, 4)) - J3((0, 4), (2, 0))) == 0)
    print('sl3 theta_W = q^{8/3}:', sp.simplify(theta3((1, 0)) - q**sp.Rational(8, 3)) == 0)

    U = qi
    piC1, KC1 = (3, 3), (3, 5)
    piC2, KC2 = (4, 4), (4, 6)
    piC3, KC3 = (3, 3), (4, 4)
    for tag, (pi, K) in [('C1', (piC1, KC1)), ('C2', (piC2, KC2))]:
        base = {'C1': 1, 'C2': 5}[tag]
        record(f'H{base}', f'{tag} J unnormalised', J2(*K), J2(*pi))
        record(f'H{base+1}', f'{tag} J/(U U) monodromy charge', J2(*K) / (U(K[0]) * U(K[1])), J2(*pi) / (U(pi[0]) * U(pi[1])))
        record(f'H{base+2}', f'{tag} S_ab/S_0b = J/U(antiquark)', J2(*K) / U(K[1]), J2(*pi) / U(pi[1]))
        record(f'H{base+3}', f'{tag} J/U(quark)', J2(*K) / U(K[0]), J2(*pi) / U(pi[0]))
    record('H9', 'C3 J unnormalised', J2(*KC3), J2(*piC3))
    record('H10', 'C3 J/(U U)', J2(*KC3) / U(4)**2, J2(*piC3) / U(3)**2)
    record('T1', 'C1 twist product theta_a theta_b', theta2(3) * theta2(5), theta2(3) * theta2(3))
    E = lambda a, b: sp.Rational(a * a + b * b - 2, 2)
    record('T2', 'C1 Casimir energy (a^2+b^2-2)/2 (q=1 test only)', sp.Integer(E(3, 5)), sp.Integer(E(3, 3)), mirror=False)
    record('T3', 'C2 Casimir energy (q=1 test only)', sp.Integer(E(4, 6)), sp.Integer(E(4, 4)), mirror=False)
    low = lambda a, b: theta2(abs(a - b) + 1) / (theta2(a) * theta2(b))
    record('T4', 'C1 lowest-channel monodromy', low(3, 5), low(3, 3))
    W, Wb = (1, 0), (0, 1)
    record('S1', 'C4 colour-only J(W,Wbar)', J3(W, Wb), J3(W, Wb))
    sing = theta3((0, 0)) / (theta3(W) * theta3(Wb))
    record('S2', 'C4 singlet-channel monodromy', sing, sing)
    u = proj(e[0]); dbar = -proj(e[1]); sbar = -proj(e[2])
    record('S3', 'sl3 flavour Cartan factor q^{2(wt,wt)} u.dbar vs u.sbar', q**(2 * ip(u, sbar)), q**(2 * ip(u, dbar)))
    record('S4', 'C5 sl3 Sym colouring J', J3((2, 0), (0, 4)), J3((2, 0), (0, 2)))
    record('S5', 'C5 J/(U U)', J3((2, 0), (0, 4)) / (dimq3((2, 0)) * dimq3((0, 4))), J3((2, 0), (0, 2)) / (dimq3((2, 0)) * dimq3((0, 2))))
    J6 = lambda a, b: J2(a, b) * J3(W, Wb)
    record('S6a', 'C6 sl2xsl3 J unnormalised', J6(3, 5), J6(3, 3))
    record('S6b', 'C6 sl2xsl3 J/(U U)', J6(3, 5) / (U(3) * U(5) * qi(3)**2), J6(3, 3) / (U(3) * U(3) * qi(3)**2))
    record('Y1', '[c] ratio, c=6,8', qi(8), qi(6))
    t = q**2
    Delta = lambda c: sp.cancel((1 - (-t)**c) / (1 + t))
    record('Y2', 'Alexander T(2,c), t=q^2', Delta(8), Delta(6))
    record('Y3', 'Jones/Markov trace of sigma^c, V2 colours', J2(2, 2, power=4), J2(2, 2, power=3))
    record('Y4', '[c/2] ratio', qi(4), qi(3))

    print()
    for r in results:
        tag, desc, IK, Ipi, R, v1, pa, A, B, C, mir = r
        print(f'{tag}: {desc}')
        print(f'   I(K)  = {IK}')
        print(f'   I(pi) = {Ipi}   [I(pi) at q=1: {pa}]')
        print(f'   R     = {R}')
        print(f'   R(1) = {v1}   passA={A} tierB={B} tierC={C} mirror_AorB={mir}')
    print()
    # cyclotomic factor content of Y-ratios (in q = s^3 -> express in q directly)
    Q = sp.symbols('Q')
    for name, num, den in [('Y1', qi(8, Q), qi(6, Q)), ('Y2', sp.cancel((1 - Q**16) / (1 + Q**2)), sp.cancel((1 - Q**12) / (1 + Q**2))),
                           ('Y4', qi(4, Q), qi(3, Q)), ('target', qi(3, Q) * qi(4, Q), sp.Integer(1))]:
        R = sp.cancel(num / den)
        n_, d_ = sp.fraction(R)
        def cyc(p):
            p = sp.Poly(p, Q)
            res = {}
            for f, m in sp.factor_list(p.as_expr())[1]:
                for k in range(1, 40):
                    if sp.expand(f - sp.cyclotomic_poly(k, Q)) == 0:
                        res[k] = res.get(k, 0) + m
                        break
                else:
                    if sp.Poly(f, Q).degree() > 0 and f != Q:
                        res[str(f)] = m
            return res
        print(f'{name}: cyclotomic indices numerator {cyc(n_)}, denominator {cyc(d_)}')
    print('ALL', 'passA:', [r[0] for r in results if r[7]], 'tierB:', [r[0] for r in results if r[8]], 'tierC:', [r[0] for r in results if r[9]])
