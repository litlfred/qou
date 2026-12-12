"""Hahn-Exton / Morita connection probe. Exact-ish: mpmath at 60 dps, no floats."""
from mpmath import mp, mpf, mpc, qp, nsum, inf
mp.dps = 60
def theta(b, z):  # theta_b(z) = (z, b/z; b)_inf
    return qp(z, b) * qp(b / z, b)
def phi(b, c, x, N=400):
    """1phi1(0;c;b,x) = sum (-1)^k b^{k(k-1)/2} x^k /((b;b)_k (c;b)_k)"""
    s = mpf(0); t = mpf(1)
    for k in range(N):
        s += t
        t = t * (-1) * b**k * x / ((1 - b**(k + 1)) * (1 - c * b**k))
        if abs(t) < mpf(10)**(-80) and k > 5: break
    return s
def u1(b, mu, x): return phi(b, b**(1 + mu), x)
def u2(b, mu, x): return phi(b, b**(1 - mu), b**(-mu) * x)
def v1(b, mu, x): return x**(mu/2) * u1(b, mu, x)
def v2(b, mu, x): return x**(-mu/2) * u2(b, mu, x)
def eq_resid(b, mu, x, f):
    """gauge-fixed equation (derived from the c_k recursion):
       U(x) - (b^{mu/2}+b^{-mu/2} - x b^{-mu/2}) U(bx) + U(b^2 x) = 0"""
    U = lambda y: f(b, mu, y)
    L = U(x) - (b**(mu/2) + b**(-mu/2) - x * b**(-mu/2)) * U(b * x) + U(b * b * x)
    return abs(L) / (abs(U(x)) + abs(U(b * x)) + abs(U(b * b * x)))
def AB(b, mu, x):
    nu = mu / 2
    A = theta(b, -b**(mu + 2) / x) / theta(b, -b**(nu + 2) / x) / (qp(b**(-mu), b) * qp(b, b))
    B = theta(b, -b**2 / x) / theta(b, -b**(nu + 2) / x) / (qp(b**mu, b) * qp(b, b))
    return A, B
def run():
    for b, mu, x in [(mpf('0.9'), mpf('0.37'), mpf('1.3')), (mpf('0.8'), mpf('0.5'), mpf('2.1')), (1/mpf('1.10997858275138'), mpf('0.21'), mpf('0.7'))]:
        A0, B0 = AB(b, mu, x); A1, B1 = AB(b, mu, b * x)
        pA = A1 * (b*x)**(-mu/2) / (A0 * x**(-mu/2)) - 1
        pB = B1 * (b*x)**(mu/2) / (B0 * x**(mu/2)) - 1
        print("Q1 b=%s mu=%s x=%s eq-resid v1=%s v2=%s ; periodicity defect A x^-mu/2: %s, B x^mu/2: %s" % (
            mp.nstr(b, 8), mu, x, mp.nstr(eq_resid(b, mu, x, v1), 4), mp.nstr(eq_resid(b, mu, x, v2), 4), mp.nstr(abs(pA), 4), mp.nstr(abs(pB), 4)))
    # Q2: single-mode point b^mu = -1  => mu = i*pi/ln b (complex nu)
    for b in (mpf('0.9'), mpf('0.8')):
        mu = mpc(0, 1) * mp.pi / mp.log(b)
        nu = mu / 2
        for x in (mpf('1.3'), mpf('0.6') + mpf('0.2') * 1j):
            A = theta(b, -b**(mu + 2) / x) / theta(b, -b**(nu + 2) / x) / qp(b**(-mu), b) / qp(b, b)
            B = theta(b, -b**2 / x) / theta(b, -b**(nu + 2) / x) / qp(b**mu, b) / qp(b, b)
            pred = theta(b, b**2 / x) / theta(b, -b**2 / x)
            # theta(-b^{mu+1}/x) with b^mu=-1 equals theta(b/x)
            print("Q2 b=%s x=%s |b^mu+1|=%s  A/B - theta(b^2/x)/theta(-b^2/x)=%s" % (mp.nstr(b, 4), mp.nstr(x, 4), mp.nstr(abs(b**mu + 1), 3), mp.nstr(abs(A / B - theta(b, b**2 / x) / theta(b, -b**2 / x)), 5)))
    # Q4: base >1 convergence
    q = mpf('1.10997858275138')
    mu = mpf('0.3'); c = q**(1 + mu)
    t = mpf(1); mx = mpf(0)
    for k in range(60):
        t = t * (-1) * q**k * 5 / ((1 - q**(k + 1)) * (1 - c * q**k)); mx = max(mx, abs(t))
    print("Q4 base>1: |term_60|=%s (entire), max|term|=%s" % (mp.nstr(abs(t), 4), mp.nstr(mx, 4)))
    # Q4b: u(x;1/b) vs u(x;b) are different functions: ratio of their k=2 coefficients
    b = 1 / q
    c2 = lambda base, cc, k: (-1)**k * base**(k * (k - 1) // 2) / (qp(base, base, k) * qp(cc, base, k))
    print("Q4b c_2 base b=1/q:", mp.nstr(c2(b, b**(1 + mu), 2), 12), " base q:", mp.nstr(c2(q, q**(1 + mu), 2), 12))
run()
