#!/usr/bin/env python3
"""Attack A1: ring definition of the lepton g-factor (PREREGISTRATION.md, D1-D4, P1-P3).

Exact arithmetic throughout: sympy rational functions in q, and q0 as an exact rational.
The only float is the orientation value of the conditional qou alpha (mpmath), which enters
no criterion.
"""
import sympy as sp

q = sp.symbols('q', positive=True)
alpha, lam = sp.symbols('alpha lambda', positive=True)
h = q - 1 / q
Q0 = sp.Rational('1.1099785827513808076')


def qint(n):
    return sp.cancel((q**n - q**-n) / (q - 1 / q))


# --- H_3(q) on its blocks: (3) [sigma -> q], (2,1) [Lean s1m, s2m] ---------------------------
S = {(0, 1): sp.Matrix([[q, 0], [1, -1 / q]]), (1, 1): sp.Matrix([[-1 / q, 1], [0, q]])}
S[(0, -1)] = sp.simplify(S[(0, 1)].inv())
S[(1, -1)] = sp.simplify(S[(1, 1)].inv())
y3 = (q**4 + 1) / (q**2 + 1)**2
y21 = q**2 / (q**2 + 1)**2


def check_rep():
    s0, s1 = S[(0, 1)], S[(1, 1)]
    I2 = sp.eye(2)
    ok = sp.simplify(s0 * s0 - h * s0 - I2) == sp.zeros(2) and \
        sp.simplify(s1 * s1 - h * s1 - I2) == sp.zeros(2) and \
        sp.simplify(s0 * s1 * s0 - s1 * s0 * s1) == sp.zeros(2)
    ok3 = sp.simplify(q**2 - h * q - 1) == 0
    return ok and ok3


def writhe(w):
    return sum(s for _, s in w)


def tau(w):
    """Two-row Markov trace of a braid word (tuple of (gen, sign))."""
    M = sp.eye(2)
    for g in w:
        M = M * S[g]
    chi3 = q**writhe(w)          # (3) block: sigma^{+-1} -> q^{+-1}
    return sp.cancel(y3 * chi3 + y21 * M.trace())


def mass_word(w):
    return sp.cancel((q + 1 / q)**3 * q**(-2 * writhe(w)) * tau(w))


def m(x):
    """Mass functional extended linearly over R[B_3]; x = dict word -> coefficient."""
    return sp.cancel(sum(c * mass_word(w) for w, c in x.items()))


def el(*words_coeffs):
    d = {}
    for w, c in words_coeffs:
        d[tuple(w)] = d.get(tuple(w), 0) + c
    return d


def mul(x, y):
    d = {}
    for a, ca in x.items():
        for b, cb in y.items():
            w = a + b
            d[w] = d.get(w, 0) + ca * cb
    return d


def add(*xs):
    d = {}
    for x in xs:
        for w, c in x.items():
            d[w] = d.get(w, 0) + c
    return d


def scal(c, x):
    return {w: c * v for w, v in x.items()}


s0, s1, s0i, s1i = (0, 1), (1, 1), (0, -1), (1, -1)
E = el(((s0, s1, s0), 1))
MU = el(((s0, s0, s0, s0, s1i), 1))
V = el(((s0, s1i), 1))
X0 = el(((s0,), 1))
X1 = el(((s1,), 1))
LEPTONS = {'e': E, 'mu': MU}
PHOTON_DIRS = {'sigma0': X0, 'sigma1': X1, 'V': V}


def rho(l):
    return sp.cancel(m(mul(l, V)) / m(l))


def dcomm(X, Y):
    """[X,[X,Y]] = XXY - 2XYX + YXX, order kept."""
    return add(mul(mul(X, X), Y), scal(-2, mul(mul(X, Y), X)), mul(Y, mul(X, X)))


def c_coef(l, kind='sym'):
    tot = 0
    for X in PHOTON_DIRS.values():
        if kind == 'sym':
            term = scal(sp.Rational(1, 2), dcomm(X, V))
        elif kind == 'gVginv':   # -Psi V Psi + V Psi^2
            term = add(scal(-1, mul(mul(X, V), X)), mul(V, mul(X, X)))
        else:                    # 'ginvVg': Psi^2 V - Psi V Psi
            term = add(mul(mul(X, X), V), scal(-1, mul(mul(X, V), X)))
        tot += m(mul(l, term))
    return sp.cancel(tot / m(mul(l, V)))


def show(name, expr):
    ex = sp.factor(expr)
    at1 = sp.cancel(expr.subs(q, 1))
    at0 = sp.cancel(expr.subs(q, Q0))
    print(f"  {name} = {ex}")
    print(f"      at q=1 : {at1}")
    print(f"      at q0  : {sp.N(at0, 25)}   (exact rational, shown to 25 digits)")
    return at1, at0


def main():
    results = {}
    print("Attack A1 g-factor probe (exact; sympy", sp.__version__, ")")
    print("check H_3 rep (Hecke + braid):", check_rep())
    me = m(E)
    print("check m(e) = [4]/q^3:", sp.cancel(me - qint(4) / q**3) == 0)
    print("check tau(1) = 1:", sp.cancel(tau(())) == 1,
          " z = tau(sigma0):", sp.factor(tau((s0,))))
    print("m(mu) =", sp.factor(m(MU)))

    print("\n== Tree level (D1-D3) ==")
    for name, l in LEPTONS.items():
        r = rho(l)
        results[('rho', name)] = r
        show(f"rho({name}) = m({name}V)/m({name})", r)
        print(f"      rho({name}) - 1 == 0 in Q(q): {sp.cancel(r - 1) == 0}")
    rmu = results[('rho', 'mu')]
    print("  muon tree defect rho(mu)-1 =", sp.factor(rmu - 1))
    print("  |rho(mu)(q0) - 1| > 1e-3:", abs(sp.cancel(rmu.subs(q, Q0)) - 1) > sp.Rational(1, 1000))
    # identification of m(muV)
    print("  m(muV) - m(e) == 0:", sp.cancel(m(mul(MU, V)) - me) == 0)

    print("\n== One photon (D4) ==")
    for name, l in LEPTONS.items():
        c = c_coef(l, 'sym')
        results[('c', name)] = c
        show(f"c({name})", c)
        print(f"      c({name}) - 4/[2]_q == 0: {sp.cancel(c - 4 / qint(2)) == 0}")
    ce, cmu = results[('c', 'e')], results[('c', 'mu')]
    print("  P3a c(e) == c(mu):", sp.cancel(ce - cmu) == 0)
    for name in LEPTONS:
        c = results[('c', name)]
        a = sp.cancel(results[('rho', name)] * (1 + alpha * lam * c) - 1)
        print(f"  a({name}) = {sp.factor(a)}")
        a_corp = sp.simplify(a.subs(lam, qint(2) / (8 * sp.pi)))
        print(f"  a({name}) with lambda=[2]/(8pi), q=1, linear in alpha:",
              sp.simplify(sp.diff(a_corp, alpha).subs(alpha, 0).subs(q, 1)), " (Schwinger: 1/(2*pi))")

    print("\n== Secondary (reported only) ==")
    for name, l in LEPTONS.items():
        for kind in ('gVginv', 'ginvVg'):
            show(f"c_{kind}({name})", c_coef(l, kind))
    # photon representative dependence: conjugates b V b^-1
    conjs = {'V': V,
             's0 V s0^-1': mul(mul(X0, V), el(((s0i,), 1))),
             's1 V s1^-1': mul(mul(X1, V), el(((s1i,), 1))),
             's0^-1 V s0': mul(mul(el(((s0i,), 1)), V), X0),
             's1^-1 V s1': mul(mul(el(((s1i,), 1)), V), X1)}
    for name, l in LEPTONS.items():
        for cn, Vc in conjs.items():
            r = sp.cancel(m(mul(l, Vc)) / m(l))
            print(f"  m({name}*[{cn}])/m({name}) = {sp.factor(r)}   q=1: {r.subs(q, 1)}")

    # orientation only: conditional qou alpha at q0 (Form B fixed point); floats here only
    import mpmath as mp
    mp.mp.dps = 40
    qq = mp.mpf('1.1099785827513808076')
    br = lambda n: (qq**n - qq**-n) / (qq - 1 / qq)
    hh = qq - 1 / qq
    f = lambda a: 1 / a - (qq * br(9) * br(10) + 2 / (3 * mp.pi) + a * br(2) / (8 * mp.pi) * (1 - hh**2 * a))
    a0 = mp.findroot(f, mp.mpf(1) / 137)
    print("\n[orientation only] conditional qou 1/alpha at q0 =", mp.nstr(1 / a0, 15),
          " alpha/(2pi) =", mp.nstr(a0 / (2 * mp.pi), 12))
    for name in LEPTONS:
        rv = results[('rho', name)].subs(q, Q0)
        cv = results[('c', name)].subs(q, Q0)
        lamv = br(2) / (8 * mp.pi)
        av = mp.mpf(sp.N(rv, 40)) * (1 + a0 * lamv * mp.mpf(sp.N(cv, 40))) - 1
        print(f"[orientation only] a({name}) at q0 with lambda=[2]/(8pi): {mp.nstr(av, 12)}")


if __name__ == '__main__':
    main()
