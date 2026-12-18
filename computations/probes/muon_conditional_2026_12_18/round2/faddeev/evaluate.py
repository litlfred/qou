"""Round 2 (Faddeev pairing): evaluation at q0 of ONLY the preregistered rows
(../../round2-faddeev-prereg.md): F-R (= F-S up to the q~ factor, = F-I), disclosure D-W,
and the 30-member look-elsewhere family LE. mpmath 60 dps. Comparison only."""
import mpmath as mp

mp.mp.dps = 60
q0 = mp.mpf('1.1099785827513808076')
TARGET = mp.mpf('-2.112e-7')
zeta = mp.exp(1j * mp.pi / 3)
V = 2 * mp.clsin(2, mp.pi / 3)
D = V / 2
hq, tq = 1 - 1 / q0, mp.log(q0)
NM = 12


def ImLi_neg(k):          # Im Li_{-k}(zeta), k >= 0, via polylog
    return mp.im(mp.polylog(-k, zeta))


a = {n: mp.bernpoly(2 * n, mp.mpf(1) / 2) / mp.factorial(2 * n) * ImLi_neg(2 * n - 2) / D for n in range(1, NM + 1)}


def F(h):                 # f_R(h) = 1 + sum a_n h^{2n}  (real-q side); f_U(h) = F(i h)
    return 1 + mp.fsum(a[n] * h**(2 * n) for n in a)


def theta_half(t):        # exact real-q Pochhammer phase, shift 1/2: -2 sum_k arg(1 - zeta e^{-(k+1/2)t})
    return -2 * mp.nsum(lambda k: mp.arg(1 - zeta * mp.exp(-(k + mp.mpf(1) / 2) * t)), [0, mp.inf])


CHARTS = {  # name: (u(h), h(u))
    'id':         (lambda h: h, lambda x: x),
    '1-exp(-h)':  (lambda h: 1 - mp.exp(-h), lambda x: -mp.log(1 - x)),
    'exp(h)-1':   (lambda h: mp.exp(h) - 1, lambda x: mp.log(1 + x)),
    '2sinh(h/2)': (lambda h: 2 * mp.sinh(h / 2), lambda x: 2 * mp.asinh(x / 2)),
    '2tanh(h/2)': (lambda h: 2 * mp.tanh(h / 2), lambda x: 2 * mp.atanh(x / 2)),
}
FORMS = {'A': lambda f, g: (f + g) / 2, 'G': lambda f, g: mp.sqrt(f * g), 'H': lambda f, g: 2 * f * g / (f + g)}


def show(name, d, eligible):
    r = d / TARGET
    inb = abs(mp.re(r) - 1) <= mp.mpf('0.1') and abs(mp.im(d)) < mp.mpf('1e-30')
    print('%-40s delta = %+.6e%s  ratio = %+.4f  within+-10%% = %s  pass-eligible = %s' % (
        name, float(mp.re(d)), '' if abs(mp.im(d)) < 1e-30 else ' %+.3ei' % float(mp.im(d)),
        float(mp.re(r)), inb, eligible))
    return inb


if __name__ == '__main__':
    print('V =', mp.nstr(V, 25), ' hbar_q =', mp.nstr(hq, 20), ' log q0 =', mp.nstr(tq, 20))
    print('a_1..a_4 =', [mp.nstr(a[n], 12) for n in range(1, 5)])
    print('\n== exactness checks (real side) ==')
    for t in [mp.mpf('0.3'), tq]:
        ex = t * theta_half(t) / V
        print('t = %s: exact t*Theta_1/2/V - 1 = %s ; series F(t) - 1 = %s ; diff = %s' % (
            mp.nstr(t, 8), mp.nstr(ex - 1, 20), mp.nstr(F(t) - 1, 20), mp.nstr(ex - F(t), 5)))
    print('q~ factor size class (principal branch): t*exp(-2 pi^2/(3t)) at t = log q0 =',
          mp.nstr(tq * mp.exp(-2 * mp.pi**2 / (3 * tq)), 5))
    print('\n== scored (pass-eligible) ==')
    show('F-R rho1 (hbar\'=hbar_q), series', F(hq) - 1, True)
    show('F-R rho2 (hbar\'=log q), exact Pochhammer', tq * theta_half(tq) / V - 1, True)
    print('F-S = F-R + q~ factor (size above); F-I = F-R identically (inversion lemma).')
    print('\n== disclosure D-W (corpus Wick, w-matched): 4 sinh^2(t/2) = 4 sin^2(theta/2), t = log q0 ==')
    th = 2 * mp.asin(mp.sinh(tq / 2))
    fR, fU = tq * theta_half(tq) / V, F(1j * th)
    for nm, P in FORMS.items():
        show('D-W %s (exact real side)' % nm, P(fR, fU) - 1, False)
    print('\n== look-elsewhere family LE (30 members) ==')
    hits = []
    for bname, hb in [('rho1', hq), ('rho2', tq)]:
        for cname, (uc, hu) in CHARTS.items():
            uu = uc(hb)
            f1, f2 = F(hu(uu)), F(hu(1j * uu))
            for nm, P in FORMS.items():
                if show('LE %s %-10s %s' % (bname, cname, nm), P(f1, f2) - 1, False):
                    hits.append((bname, cname, nm))
    print('\nLE members within +-10%% (real-valued only): %d of 30 ->' % len(hits), hits)
