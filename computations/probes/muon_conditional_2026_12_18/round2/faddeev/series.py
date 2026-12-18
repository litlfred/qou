"""Round 2 (Faddeev pairing): exact sympy expansions for the preregistered objects
(../../round2-faddeev-prereg.md). No numerics at q0 here.
f_R(h) = 1 + sum_n a_n h^{2n} (real-q side), f_U(h) = f_R(i h) (unitary side, attack B1),
a_n = c_n / D, c_n = B_{2n}(1/2)/(2n)! Im Li_{2-2n}(zeta6)."""
import sympy as sp

h, u = sp.symbols('hbar u')
V = sp.Symbol('V', positive=True)
D = V / 2
zeta = sp.exp(sp.I * sp.pi / 3)
NMAX = 4                     # a_1..a_4 printed (through hbar^8)
ORD = 6                      # pairs truncated at u^6 (u^4 is the first surviving order)
asym = sp.symbols('a1:%d' % (NMAX + 1))


def Li_neg(k, x):
    y = sp.Symbol('y')
    f = y / (1 - y)
    for _ in range(k):
        f = sp.together(y * sp.diff(f, y))
    return sp.simplify(f.subs(y, x))


def ImLi(s, x):
    return sp.nsimplify(sp.simplify(sp.im(sp.expand_complex(Li_neg(-s, x)))))


c = {n: sp.bernoulli(2 * n, sp.Rational(1, 2)) / sp.factorial(2 * n) * ImLi(2 - 2 * n, zeta)
     for n in range(1, NMAX + 1)}
aval = {asym[n - 1]: sp.simplify(c[n] / D) for n in c}
fR_sym = 1 + sum(asym[n - 1] * h**(2 * n) for n in range(1, 4))   # a_1..a_3 suffice to u^6


def trunc(e, x, n=ORD):
    e = sp.expand(e)
    return sum(e.coeff(x, k) * x**k for k in range(0, n + 1))


def inv_series(chart_ser):
    """h(u) from u = chart(h) = h + ..., truncated at u^ORD (fixed-point iteration)"""
    hu = u
    for _ in range(ORD + 1):
        hu = trunc(hu - (trunc(chart_ser.subs(h, hu), u) - u), u)
    return hu


CHARTS = {'id': h, '1-exp(-h)': 1 - sp.exp(-h), 'exp(h)-1': sp.exp(h) - 1,
          '2sinh(h/2)': 2 * sp.sinh(h / 2), '2tanh(h/2)': 2 * sp.tanh(h / 2)}


def g_of(chart):
    ser = sp.series(chart, h, 0, ORD + 1).removeO()
    hu = inv_series(ser)
    return trunc(fR_sym.subs(h, hu), u)


def powers(x):
    out, p = [sp.Integer(1)], sp.Integer(1)
    for _ in range(ORD):
        p = trunc(p * x, u)
        out.append(p)
    return out


def sqrt1(x):          # sqrt(1 + x), x = O(u)
    return trunc(sum(sp.binomial(sp.Rational(1, 2), k) * pk for k, pk in enumerate(powers(x))), u)


def recip1(x):         # 1/(1 + x)
    return trunc(sum((-1)**k * pk for k, pk in enumerate(powers(x))), u)


def pairs(g):
    gi = trunc(g.subs(u, sp.I * u), u)
    A = trunc((g + gi) / 2, u)
    G = sqrt1(trunc(g * gi, u) - 1)
    H = trunc(trunc(g * gi, u) * recip1(A - 1), u)       # 2 g gi/(g+gi) = g gi / A
    return A, G, H


if __name__ == '__main__':
    for n in c:
        print('a_%d = c_%d/D =' % (n, n), aval[asym[n - 1]], '   (c_%d = %s)' % (n, c[n]))
    print('f_R - 1 =', sp.expand(fR_sym - 1).subs(aval))
    print('f_U - 1 =', sp.expand(fR_sym.subs(h, sp.I * h) - 1).subs(aval))
    print('L2 inversion: Im Li_{2-2n}(1/zeta) + Im Li_{2-2n}(zeta), n=1..%d:' % NMAX,
          [sp.simplify(ImLi(2 - 2 * n, 1 / zeta) + ImLi(2 - 2 * n, zeta)) for n in range(1, NMAX + 1)])
    print('L2 constant: log Phi_b(0) = (hbar\'/48) - pi^2/(12 hbar\'), real for real hbar\'; '
          'Im-part at order hbar\'^2 of hbar\'*log Phi_b(0) is 0')
    for name, ch in CHARTS.items():
        g = g_of(ch)
        A, G, H = pairs(g)
        print("\n== chart u =", name, flush=True)
        print('  g_u(u) - 1 =', [sp.factor(g.coeff(u, k)) for k in range(1, ORD + 1)])
        for nm, P in [('A', A), ('G', G), ('H', H)]:
            cf = [sp.expand(P.coeff(u, k)) for k in range(1, ORD + 1)]
            print('  %s - 1, coeffs u^1..u^%d (symbolic a_n):' % (nm, ORD), cf)
            print('     u^4 coeff, closed form:', sp.radsimp(sp.together(sp.expand(P.coeff(u, 4)).subs(aval))))
