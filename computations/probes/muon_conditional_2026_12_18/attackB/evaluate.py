"""Attack B: evaluate the preregistered candidates at q0 (comparison only) and check the
series against exact objects. mpmath 60 dps."""
import mpmath as mp

mp.mp.dps = 60
q0 = mp.mpf('1.1099785827513808076')
TARGET = mp.mpf('-2.112e-7')
zeta = mp.exp(1j * mp.pi / 3)
V = 2 * mp.clsin(2, mp.pi / 3)
s3 = mp.sqrt(3)
hq = 1 - 1 / q0
tq = mp.log(q0)
RULES = {'rho1 (hbar=hbar_q)': hq, 'rho2 (hbar=log q)': tq}


def bw(z):  # Bloch-Wigner
    return mp.im(mp.polylog(2, z)) + mp.arg(1 - z) * mp.log(abs(z))


# ---- closed-form series (from series.py) ----
def dF(h):
    return s3 / V * (h**2 / 24 - 7 * h**4 / 2880 + 341 * h**6 / 483840 - 5461 * h**8 / 11059200)


def dC(h):
    return s3 / V * (-h**2 / 12 + h**4 / 360 - 11 * h**6 / 15120 + 43 * h**8 / 86400)


def logPhihat(h):
    u = h / (72 * s3)
    return mp.log(1 + 11 * u + mp.mpf(697) / 2 * u**2 + mp.mpf(724351) / 30 * u**3)


def dAK_full(h):
    return (-h * mp.log(3) / 4 + h * logPhihat(h)) / V


def dAK_tau(h):
    return h * logPhihat(h) / V


# ---- exact objects ----
def log_faddeev(z, b):
    """log Phi_b(z) = int_{R + i d} e^{-2izw} / (4 sinh(bw) sinh(w/b)) dw / w,  0 < d < pi min(b,1/b)."""
    d = mp.pi * min(b, 1 / b) / 2
    f = lambda u: (lambda w: mp.exp(-2j * z * w) / (4 * mp.sinh(b * w) * mp.sinh(w / b) * w))(u + 1j * d)
    return mp.quad(f, [-80, -20, -5, -1, 0, 1, 5, 20, 80])


def dF_exact(h):
    b = mp.sqrt(h / (2 * mp.pi))
    z = mp.log(-zeta) / (2 * mp.pi * b)
    R = abs(h * mp.re(log_faddeev(z, b)))
    return 2 * R / V - 1


def dC_exact(N):
    w = mp.exp(2j * mp.pi / N)
    s = mp.fsum(mp.mpf(k) / N * mp.log(abs(1 - zeta * w**k)) for k in range(1, N))
    return 2 * (-(2 * mp.pi / N) * s) / V - 1


def QJ(q):
    p = 1 / q
    h = 1 - p
    s = mp.nsum(lambda k: mp.arg(1 - zeta * p**k), [0, mp.inf])
    return -2 * h * s  # Im Li2^J(zeta) = Im(-h sum log(1 - zeta p^k)) = -h sum arg(1 - zeta p^k)


def kashaev(N):
    w = mp.exp(2j * mp.pi / N)
    tot, prod = mp.mpf(0), mp.mpf(1)
    for k in range(N):
        if k > 0:
            prod *= abs(1 - w**k)**2
        tot += prod
    return tot


if __name__ == '__main__':
    print('V =', mp.nstr(V, 30), ' hbar_q =', mp.nstr(hq, 20), ' log q0 =', mp.nstr(tq, 20))
    print('\n== series checks against exact objects ==')
    for h in [mp.mpf('0.3'), hq]:
        print('B1 Faddeev h=%s  exact %s  series %s' % (mp.nstr(h, 6), mp.nstr(dF_exact(h), 15), mp.nstr(dF(h), 15)))
    for N in [40, 63, 64]:
        h = 2 * mp.pi / N
        print('B4 cyclic N=%d exact %s series %s' % (N, mp.nstr(dC_exact(N), 15), mp.nstr(dC(h), 15)))
    for N in [200, 400]:
        h = 2 * mp.pi / N
        lhs = mp.log(kashaev(N)) - (mp.log(3) * mp.mpf(-1) / 4 + mp.mpf(3) / 2 * mp.log(N) + V / h)
        print('B2 coefficient check via Kashaev N=%d: log<4_1>_N - leading = %s, log Phihat = %s'
              % (N, mp.nstr(lhs, 12), mp.nstr(logPhihat(h), 12)))
    print('\n== delta(q0), target %s ==' % mp.nstr(TARGET, 4))
    rows = []
    for rn, h in RULES.items():
        rows += [('B1 Faddeev, ' + rn, dF_exact(h), dF(h)),
                 ('B2 AK full, ' + rn, dAK_full(h), None),
                 ('B2 AK tau, ' + rn, dAK_tau(h), None),
                 ('B4 cyclic, ' + rn, dC(h), None)]
    rows.append(('B3a classical cone, N=oo', mp.mpf(0), None))
    rows.append(('B3c Jackson Q_J (fixed q0)', QJ(q0) / V - 1, None))
    p = 1 / q0
    F = lambda x: 2 * bw(zeta * x)
    for lab, N in [('floor(1/hbar_q)', int(mp.floor(1 / hq))), ('round(2pi/log q)', int(mp.nint(2 * mp.pi / tq)))]:
        rows.append(('B3b cone N=%d (%s)' % (N, lab), (-2 * F(p**N) + F(p**(2 * N))) / V, None))
    for name, d, ser in rows:
        print('%-42s delta = %+.6e   delta/target = %+.4g   pass=%s%s' % (
            name, float(d), float(d / TARGET), bool(abs(d / TARGET - 1) <= mp.mpf('0.1')),
            '' if ser is None else '  (series %+.10e)' % float(ser)))
    for N in [60, 61, 63, 64]:
        print('disclosure: B4 exact product at integer N=%d: delta = %+.6e' % (N, float(dC_exact(N))))
    print('B3c series first term hbar_q(pi/(3V) - 1/2) =', mp.nstr(hq * (mp.pi / (3 * V) - mp.mpf(1) / 2), 10))
    # B4: the shape zeta6 lies on the singular locus zeta*w^k = 1 (k = 5N/6): no hbar power series.
    print('B4 structure: delta_N vs -(5 hbar/(3V)) log|2 sin(pi N/6)| + regular -sqrt3 hbar^2/(12V)')
    for N in [61, 62, 63, 65, 121, 122, 123, 125, 241, 243, 481, 483]:
        h = 2 * mp.pi / N
        sing = -5 * h / (3 * V) * mp.log(abs(2 * mp.sin(mp.pi * N / 6)))
        d = dC_exact(N)
        print('  N=%4d (N mod 6=%d)  exact %+.6e  sing.part %+.6e  (exact-sing)/hbar^2 %+.6f  regular coeff %+.6f'
              % (N, N % 6, float(d), float(sing), float((d - sing) / h**2), float(-s3 / (12 * V))))
    # Disclosure (not chosen): the cutoff N at which B3b would equal the target
    f = lambda N: (-2 * F(p**N) + F(p**(2 * N))) / V - TARGET
    print('disclosure (fit, not chosen): B3b hits target at real N =', mp.nstr(mp.findroot(f, 180), 8))
