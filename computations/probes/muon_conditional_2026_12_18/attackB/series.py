"""Attack B: exact (sympy) expansions of delta = R_q(2[zeta6])/V - 1 for the preregistered
candidates B1-B4 (see ../attackB-prereg.md). Closed forms only; no numerics here."""
import sympy as sp

h, hb = sp.symbols('hbar hbar_q', positive=True)
V = sp.Symbol('V', positive=True)          # Vol(4_1) = 2 D(zeta6)
zeta = sp.exp(sp.I * sp.pi / 3)


def Li_neg(k, x):
    """Li_{-k}(x), k >= 0, as an exact rational function."""
    y = sp.Symbol('y')
    f = y / (1 - y)
    for _ in range(k):
        f = sp.simplify(y * sp.diff(f, y))
    return sp.nsimplify(sp.simplify(sp.expand_complex(f.subs(y, x))))


def ImLi(s):
    """Im Li_s(zeta6) for s = 1, 0, -1, -2, ...  (Im Li_2 = D = V/2 handled separately)."""
    if s == 1:
        return sp.pi / 3            # Li_1 = -log(1 - zeta) = -log(zeta^{-1}) = i pi/3
    return sp.simplify(sp.im(Li_neg(-s, zeta)))


ORDER = 8
D = V / 2

# B1 Faddeev (b real): per tetrahedron R = sum_n (-1)^n hbar^{2n} B_{2n}(1/2)/(2n)! Im Li_{2-2n}
dF = sum((-1)**n * h**(2*n) * sp.bernoulli(2*n, sp.Rational(1, 2)) / sp.factorial(2*n) * ImLi(2 - 2*n)
         for n in range(1, ORDER // 2 + 1)) / D
# B4 cyclic: R = Im Li_2 + (hbar/2) log|1-x| + sum_j (-1)^j B_{2j}/(2j)! hbar^{2j} Im Li_{2-2j};
# |1 - zeta6| = 1 so the hbar^1 term vanishes.
dC = sum((-1)**j * h**(2*j) * sp.bernoulli(2*j) / sp.factorial(2*j) * ImLi(2 - 2*j)
         for j in range(1, ORDER // 2 + 1)) / D
# B2 AK state integral: log Z = V/hbar - (1/4) log 3 + log Phihat, Phihat = 1 + 11u + 697u^2/2 + 724351u^3/30, u = hbar/(72 sqrt3)
u = h / (72 * sp.sqrt(3))
Phihat = 1 + 11*u + sp.Rational(697, 2)*u**2 + sp.Rational(724351, 30)*u**3
logPhihat = sp.series(sp.log(Phihat), h, 0, 4).removeO()
dAK_full = sp.expand((-h * sp.log(3) / 4 + h * logPhihat) / V)
dAK_tau = sp.expand(h * logPhihat / V)
# B3c Jackson Q_J: -log(x; e^{-t})_inf = Li2/t + sum_m B_m(1) Li_{2-m} t^{m-1}/m!, Q_J = 2 hbar_q Im[...]
t = -sp.log(1 - hb)
inner = D / t + sum(sp.bernoulli(m, 1) * ImLi(2 - m) * t**(m - 1) / sp.factorial(m) for m in range(1, ORDER))
dJ = sp.series(2 * hb * inner / V - 1, hb, 0, 5).removeO()

if __name__ == '__main__':
    for name, d in [('B1 Faddeev', dF), ('B4 cyclic', dC), ('B2 AK full', dAK_full),
                    ('B2 AK tau-normalised', dAK_tau)]:
        print(name, ': delta =', sp.collect(sp.expand(d), h))
    print('B3c Jackson Q_J : delta =', sp.collect(sp.expand(sp.simplify(dJ)), hb))
    print('B3a classical cone, N -> oo: delta = 0 identically')
    # rule rho2 re-expanded in hbar_q: hbar = t = -log(1-hbar_q)
    for name, d in [('B1', dF), ('B4', dC)]:
        print(name, 'rho2 in hbar_q:', sp.collect(sp.expand(sp.series(d.subs(h, t), hb, 0, 5).removeO()), hb))
