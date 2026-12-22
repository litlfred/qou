#!/usr/bin/env python3
"""Attack A1': class-level magnetic responses (PREREGISTRATION.md, candidates C1-C5, tests R0, T1, T2).

Exact arithmetic only: sympy over Q(q); cyclotomic fields Q(zeta_2r) as Q[x]/Phi_2r for C1;
integers mod N for C2. Reuses the A1 machinery (g_factor_probe.py) for words, blocks and the mass.
"""
import sys, os, itertools
from fractions import Fraction
A1 = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attackA1')
sys.path.insert(0, os.environ.get('A1_DIR', A1))
import sympy as sp
import g_factor_probe as P

q = P.q
h = q - 1 / q
Q0 = P.Q0
s0, s1, s0i, s1i = P.s0, P.s1, P.s0i, P.s1i
LEP = {'e': ((s0, s1, s0)), 'mu': ((s0,) * 4 + (s1i,)), 'tau': ((s0,) * 6 + (s1i,))}
Vw = (s0, s1i)
DIRS = {'sigma0': (s0,), 'sigma1': (s1,), 'V': Vw}
y = {'3': P.y3, '21': P.y21, '111': sp.Integer(0)}
d = {'3': 1, '21': 2, '111': 1}
B2 = (q + 1 / q)**3


def chi(w, lam):
    """Character of a braid word in block lam (unrescaled Hecke rep)."""
    if lam == '3':
        return q**P.writhe(w)
    if lam == '111':
        r = sp.Integer(1)
        for _, s in w:
            r *= (-1 / q) if s == 1 else (-q)
        return r
    M = sp.eye(2)
    for g in w:
        M = M * P.S[g]
    return sp.cancel(M.trace())


def chip(x, lam):
    """Writhe-rescaled character chi'(x) = q^{-2 wr} chi, extended linearly; x = dict word->coef."""
    return sp.cancel(sum(c * q**(-2 * P.writhe(w)) * chi(w, lam) for w, c in x.items()))


def W(*ws):
    """Element from words with coefficient 1."""
    dd = {}
    for w in ws:
        dd[tuple(w)] = dd.get(tuple(w), 0) + 1
    return dd


def mass(x):
    return sp.cancel(B2 * sum(y[l] * chip(x, l) for l in y))


def F_central(lw, x):
    """C3: F(l,x) = m(l * pi_Z(x)) = [2]^3 sum_lam y_lam chi'_lam(l) chi'_lam(x)/d_lam."""
    L = W(lw)
    return sp.cancel(B2 * sum(y[l] * chip(L, l) * chip(x, l) / d[l] for l in y))


def show(tag, expr):
    e1 = sp.cancel(expr.subs(q, 1))
    e0 = sp.cancel(expr.subs(q, Q0))
    print(f"  {tag} = {sp.factor(expr)}")
    print(f"        q=1: {e1}    q0: {sp.N(e0, 20)}")


def conj_words():
    return {'V': W(Vw), 's0 V s0^-1': W((s0, s0, s1i, s0i)), 's0^-1 V s0': W((s0i, s0, s1i, s0)),
            's1 V s1^-1': W((s1, s0, s1i, s1i)), 's1^-1 V s1': W((s1i, s0, s1i, s1))}


# ---------------------------------------------------------------------------------- C3 / C4
def run_C3():
    print("\n== C3 (ii): centre-valued trace pi_Z, generic q ==")
    for lam in ('3', '21', '111'):
        print(f"  chi_{lam}(V) = {sp.factor(chi(Vw, lam))};  chi'_{lam}(l) for e,mu,tau:",
              [sp.factor(chip(W(LEP[k]), lam)) for k in LEP])
    M = sp.Matrix([[chip(W(LEP[k]), lam) for lam in ('3', '21', '111')] for k in LEP])
    print("  No-go N: det of 3x3 character matrix (rows e,mu,tau; cols (3),(2,1),(1^3)) =",
          sp.factor(M.det()))
    print("  R0 (class function): F(l, b V b^-1) - F(l, V) for the 5 representatives:")
    for k, lw in LEP.items():
        diffs = [sp.cancel(F_central(lw, Vc) - F_central(lw, W(Vw))) for Vc in conj_words().values()]
        print(f"    {k}: {diffs}")
    rho = {}
    for k, lw in LEP.items():
        rho[k] = sp.cancel(F_central(lw, W(Vw)) / mass(W(lw)))
        show(f"rho_C3({k})", rho[k])
        print(f"        rho-1 == 0 in Q(q): {sp.cancel(rho[k]-1) == 0}")
        assert sp.cancel(mass(W(lw)) - P.m(P.el((lw, 1)))) == 0
    print("  T1:", all(sp.cancel(r - 1) == 0 for r in rho.values()),
          " T1u:", sp.cancel(rho['e'] - rho['mu']) == 0 and sp.cancel(rho['mu'] - rho['tau']) == 0)
    # T2
    for k, lw in LEP.items():
        FV = F_central(lw, W(Vw))
        cc = 0
        for X in DIRS.values():
            dc = P.dcomm(W(X), W(Vw))
            cc += sp.Rational(1, 2) * F_central(lw, dc)
        cc = sp.cancel(cc / FV)
        cs = 0
        for X in DIRS.values():
            cs += F_central(lw, W(X + Vw + X)) / FV - F_central(lw, W(X + X)) / mass(W(lw))
        cs = sp.cancel(cs)
        show(f"c_c,C3({k}) [D4c]", cc)
        show(f"c_s,C3({k}) [D4s]", cs)
    return rho


def run_C4():
    print("\n== C4 (iii-L): linear positive spectral functional over the excitation spectrum ==")
    # eigen-decomposition of the lepton in block (2,1); class-invariant strength chi_21(V)/2 per level
    for k, lw in LEP.items():
        M = sp.eye(2)
        for g in lw:
            M = M * P.S[g]
        M = M * q**(-2 * P.writhe(lw))
        lam_ = sp.symbols('x')
        roots = sp.roots(sp.Poly((M - lam_ * sp.eye(2)).det(), lam_))
        strength = chi(Vw, '21') / 2
        spec = B2 * (y['3'] * chip(W(lw), '3') * 1 + y['21'] * sum(r * mlt * strength for r, mlt in roots.items()))
        rhoL = sp.simplify(spec / mass(W(lw)))
        diff = sp.simplify(rhoL - sp.cancel(F_central(lw, W(Vw)) / mass(W(lw))))
        print(f"  {k}: levels {list(roots.keys())[:2] if len(str(roots))<200 else '(2 algebraic levels)'};"
              f" rho_C4 - rho_C3 = {diff}")


# ---------------------------------------------------------------------------------- C5
def star(x, kind):
    """kind 'u': sigma^dagger = sigma^-1, q -> 1/q (bar); kind 's': sigma* = sigma, q -> q. Anti-automorphism."""
    out = {}
    for w, c in x.items():
        if kind == 'u':
            w2 = tuple((g, -s) for g, s in reversed(w))
            c2 = c.subs(q, 1 / q) if hasattr(c, 'subs') else c
        else:
            w2 = tuple(reversed(w))
            c2 = c
        out[w2] = out.get(w2, 0) + c2
    return out


def run_C5():
    print("\n== C5 (iii-Q): quadratic GDH-type, F(l,V) = m(l pi_Z(V V^dagger)) ==")
    res = {}
    psi = sp.symbols('psi0 psi1 psi01', real=True)
    for kind in ('u', 's'):
        print(f" -- *-structure '{kind}' ({'bar-unitary' if kind=='u' else 'self-adjoint, real q'})")
        rho = {}
        for k, lw in LEP.items():
            rho[k] = sp.cancel(F_central(lw, P.mul(W(Vw), star(W(Vw), kind))) / mass(W(lw)))
            show(f"rho_C5{kind}({k})", rho[k])
        print("  T1:", all(sp.cancel(r - 1) == 0 for r in rho.values()),
              " T1u:", sp.cancel(rho['e'] - rho['mu']) == 0 and sp.cancel(rho['mu'] - rho['tau']) == 0)
        print("  R0: F(l,(bVb^-1)(bVb^-1)^*) - F(l,VV^*):")
        for k, lw in LEP.items():
            base = F_central(lw, P.mul(W(Vw), star(W(Vw), kind)))
            print(f"    {k}:", [sp.factor(sp.cancel(F_central(lw, P.mul(Vc, star(Vc, kind))) - base))
                               for Vc in conj_words().values()])
        if kind == 'u':
            print("  vacuity check (u): rho with sigma0, sigma1 in place of V:",
                  [sp.cancel(F_central(LEP['mu'], P.mul(W(X), star(W(X), 'u'))) / mass(W(LEP['mu'])))
                   for X in [(s0,), (s1,)]])
        # T2: second-order coefficient of F(l, W W*)/F(l, g g*), W = g V g, g = 1 + Psi, psi_a psi_b -> delta_ab
        Psi = {(): 1}
        Psi = P.add({(): sp.Integer(1)}, *[{tuple(Xw): ps} for Xw, ps in zip(DIRS.values(), psi)])
        G = Psi
        Wd = P.mul(P.mul(G, W(Vw)), G)
        num = P.mul(Wd, star(Wd, kind))
        den = P.mul(G, star(G, kind))
        for k, lw in LEP.items():
            Fn = sp.expand(F_central(lw, num))
            Fd = sp.expand(F_central(lw, den))

            def second(expr):
                p = sp.Poly(sp.expand(sp.together(expr) * 1), *psi) if False else None
                tot = 0
                for a in psi:
                    tot += sp.diff(expr, a, 2) / 2
                return sp.cancel(tot)

            def first_sq_zero(expr):
                return expr.subs({a: 0 for a in psi})
            n0, d0 = sp.cancel(first_sq_zero(Fn)), sp.cancel(first_sq_zero(Fd))
            # ratio to second order with <psi>=0, <psi_a psi_b> = delta_ab: (n0+n2)/(d0+d2) -> n0/d0 (1 + n2/n0 - d2/d0)
            # first-order cross terms n1*d1 contribute at second order too: include them
            n1 = [sp.cancel(sp.diff(Fn, a).subs({b: 0 for b in psi})) for a in psi]
            d1 = [sp.cancel(sp.diff(Fd, a).subs({b: 0 for b in psi})) for a in psi]
            n2, d2 = second(Fn).subs({a: 0 for a in psi}), second(Fd).subs({a: 0 for a in psi})
            cross = sum(-n1[i] * d1[i] / (n0 * d0) + d1[i]**2 / d0**2 for i in range(3))
            c = sp.cancel(n2 / n0 - d2 / d0 + cross)
            show(f"c_C5{kind}({k}) [second order of F(l,WW*)/F(l,gg*), relative]", c)
        res[kind] = rho
    return res


# ---------------------------------------------------------------------------------- C1
def cyclo_ring(r):
    n = 2 * r
    x = sp.symbols('x')
    Phi = sp.Poly(sp.cyclotomic_poly(n, x), x)
    deg = Phi.degree()
    phic = [Fraction(int(c)) for c in reversed(Phi.all_coeffs())]  # low->high

    def red(a):
        a = list(a) + [Fraction(0)] * max(0, deg - len(a))
        for i in range(len(a) - 1, deg - 1, -1):
            c = a[i]
            if c:
                for j in range(deg + 1):
                    a[i - deg + j] -= c * phic[j]
        return tuple(a[:deg])

    def mul(a, b):
        out = [Fraction(0)] * (2 * deg)
        for i, ai in enumerate(a):
            if ai:
                for j, bj in enumerate(b):
                    if bj:
                        out[i + j] += ai * bj
        return red(out)

    def add(a, b):
        return tuple(u + v for u, v in zip(a, b))

    def mon(k, c=1):
        k %= n
        v = [Fraction(0)] * (max(k + 1, deg))
        v[k] = Fraction(c)
        return red(v)
    return deg, mul, add, mon, Phi, x


def run_C1():
    print("\n== C1 (i-a): finite image of B_3 in the (2,1) block at q = e^{i pi/r} ==")
    rho3 = {k: sp.cancel(F_central(lw, W(Vw)) / mass(W(lw))) for k, lw in LEP.items()}
    out = {}
    for r in range(3, 13):
        deg, mul, add, mon, Phi, x = cyclo_ring(r)
        Z = tuple([Fraction(0)] * deg)
        one = mon(0)

        def mm(A, B):
            return tuple(add(mul(A[i][0], B[0][j]), mul(A[i][1], B[1][j])) for i in range(2) for j in range(2))

        def M(t):
            return ((t[0], t[1]), (t[2], t[3]))
        # S0 = [[q,0],[1,-1/q]], S1 = [[-1/q,1],[0,q]]; q^-1 = q^{2r-1}
        S0 = ((mon(1), Z), (one, mon(2 * r - 1, -1)))
        S1 = ((mon(2 * r - 1, -1), one), (Z, mon(1)))
        I = ((one, Z), (Z, one))
        seen = {I}
        frontier = [I]
        cap = 20000
        while frontier and len(seen) <= cap:
            nf = []
            for g in frontier:
                for s in (S0, S1):
                    p = M(mm(g, s))
                    if p not in seen:
                        seen.add(p)
                        nf.append(p)
            frontier = nf
        finite = not frontier
        semis = all(sp.rem(sp.Poly(sp.expand(sp.cancel(P.qint(k) * q**(k - 1))).subs(q, x), x), Phi).is_zero is False
                    for k in (2, 3))
        if not finite:
            print(f"  r={r}: image has > {cap} elements (treated as infinite; C1 undefined here)")
            out[r] = None
            continue
        # group average of g V g^{-1}; inverses: in a finite group g^{-1} = g^{ord-1}; use the set itself:
        Vm = M(mm(S0, ((mon(1), Z), (Z, Z))))  # placeholder, replaced below
        S1inv = ((mon(1), mon(0, -1) if False else Z), (Z, Z))
        # S1^{-1} = S1 - h, h = q - q^{-1}
        hq = add(mon(1), mon(2 * r - 1, -1))
        S1i = ((add(S1[0][0], tuple(-c for c in hq)), S1[0][1]), (S1[1][0], add(S1[1][1], tuple(-c for c in hq))))
        Vm = M(mm(S0, S1i))
        G = list(seen)
        idx = {g: i for i, g in enumerate(G)}

        def inv(g):
            # find h in G with g h = I
            for hh in G:
                if M(mm(g, hh)) == I:
                    return hh
        acc = [Z, Z, Z, Z]
        invs = {}
        for g in G:
            gi = inv(g)
            t = mm(M(mm(g, Vm)), gi)
            acc = [add(acc[i], t[i]) for i in range(4)]
        n = Fraction(len(G))
        acc = [tuple(c / n for c in a) for a in acc]
        trV = add(Vm[0][0], Vm[1][1])
        half = tuple(c / 2 for c in trV)
        isZ = acc[1] == Z and acc[2] == Z and acc[0] == half and acc[3] == half
        # rho at this q from the C3 formula; check rho-1 numerator mod Phi
        res = {}
        for k in LEP:
            num, den = sp.fraction(sp.cancel(rho3[k] - 1))
            nz = sp.rem(sp.Poly(num.subs(q, x), x), Phi).is_zero
            dz = sp.rem(sp.Poly(den.subs(q, x), x), Phi).is_zero
            res[k] = 'undefined (pole)' if dz else (nz)
        print(f"  r={r}: |image| = {len(G)}; [2],[3] != 0: {semis}; E(V) == pi_Z(V) = (trV/2) I: {isZ};"
              f" rho(l)=1 at this q (e,mu,tau): {res}")
        out[r] = (len(G), isZ, res)
    return out


# ---------------------------------------------------------------------------------- C2
def run_C2():
    print("\n== C2 (i-b): class sums in SL(2,Z/N), permutation character on (Z/N)^2 ==")
    a = (1, 1, 0, 1)
    b = (1, 0, -1, 1)
    out = {}
    for N in range(2, 11):
        def mm(A, B):
            return ((A[0] * B[0] + A[1] * B[2]) % N, (A[0] * B[1] + A[1] * B[3]) % N,
                    (A[2] * B[0] + A[3] * B[2]) % N, (A[2] * B[1] + A[3] * B[3]) % N)

        def inv(A):
            return (A[3] % N, -A[1] % N, -A[2] % N, A[0] % N)
        A_, B_ = tuple(c % N for c in a), tuple(c % N for c in b)
        I = (1 % N, 0, 0, 1 % N)
        seen = {I}
        fr = [I]
        while fr:
            nf = []
            for g in fr:
                for s in (A_, B_):
                    p = mm(g, s)
                    if p not in seen:
                        seen.add(p)
                        nf.append(p)
            fr = nf
        G = list(seen)

        def word(ws):
            Mx = I
            for g, s in ws:
                base = A_ if g == 0 else B_
                Mx = mm(Mx, base if s == 1 else inv(base))
            return Mx

        def fix(Mx):
            return sum(1 for u in range(N) for v in range(N)
                       if ((Mx[0] * u + Mx[1] * v - u) % N == 0 and (Mx[2] * u + Mx[3] * v - v) % N == 0))

        def cls(Mx):
            return {mm(mm(g, Mx), inv(g)) for g in G}

        def Favg(L, Y):
            C = cls(Y)
            return Fraction(sum(fix(mm(L, c)) for c in C), len(C))
        Vg = word(Vw)
        rho = {k: Favg(word(lw), Vg) / fix(word(lw)) for k, lw in LEP.items()}
        cs = {}
        cc = {}
        for k, lw in LEP.items():
            L = word(lw)
            FV = Favg(L, Vg)
            tot = Fraction(0)
            totc = Fraction(0)
            for Xw in DIRS.values():
                X = word(Xw)
                tot += Favg(L, mm(mm(X, Vg), X)) / FV - Favg(L, mm(X, X)) / fix(L)
                # D4c: 1/2 (XXV - 2XVX + VXX), class averages are conjugation invariant
                totc += Fraction(1, 2) * (Favg(L, mm(mm(X, X), Vg)) - 2 * Favg(L, mm(mm(X, Vg), X))
                                          + Favg(L, mm(Vg, mm(X, X)))) / FV
            cs[k] = tot
            cc[k] = totc
        t1 = all(v == 1 for v in rho.values())
        t1u = len(set(rho.values())) == 1
        print(f"  N={N}: |SL2|={len(G)} |C_V|={len(cls(Vg))} rho(e,mu,tau)={[str(v) for v in rho.values()]}"
              f" T1={t1} T1u={t1u}; c_c={[str(v) for v in cc.values()]} c_s={[str(v) for v in cs.values()]}")
        out[N] = (rho, cc, cs)
    return out


def main():
    print("Attack A1' class-response probe (exact; sympy", sp.__version__, ")")
    print("check rep:", P.check_rep(), " m(e)=[4]/q^3:", sp.cancel(mass(W(LEP['e'])) - P.qint(4) / q**3) == 0)
    run_C3()
    run_C4()
    run_C5()
    run_C1()
    run_C2()


if __name__ == '__main__':
    main()
