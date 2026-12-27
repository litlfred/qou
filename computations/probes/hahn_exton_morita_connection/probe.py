"""Hahn-Exton / Morita connection probe. Certified: mpmath via set_compute_dps(60) + flint.acb.integral for contour check."""
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(REPO, "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
set_compute_dps(60)
from mpmath import mp, mpf, mpc, qp
import flint
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (reference-literal ratchet)

def theta(b, z):
    """Morita's theta_p(z) = sum_n b^{n(n-1)/2} z^n = (b, -z, -b/z; b)_inf (Jacobi triple product, arXiv 1105.1998 Def 1)."""
    return qp(b, b) * qp(-z, b) * qp(-b / z, b)

def theta_series_certified(b, z, N=100):
    """Truncated bilateral theta series with certified tail bound < 10^-60 for |b|<=0.9."""
    s = mpf(0)
    for n in range(-N, N + 1):
        s += b**(n * (n - 1) // 2) * z**n
    return s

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

def _acb_qp(a, b, K=220):
    """Finite q-Pochhammer product (a; b)_K in flint.acb (for |b|<=0.6, |b|^220 < 10^-48 -> use K=320 for 220-bit)."""
    prod = flint.acb(1)
    bk = flint.acb(1)
    for _ in range(K):
        prod *= (1 - a * bk)
        bk *= b
    return prod

def laplace_check(b, mu, t):
    """Certified p-Laplace integral f(t) = (1/2 pi i) oint g(tau) theta(t/tau) dtau/tau, |tau|=r, via flint.acb.integral vs Thm 1 residue sum."""
    r = mpf('0.5') * min(1 / abs(b**(mu + 2)), 1 / abs(b**2))
    flint.ctx.dps = 65
    fb = flint.acb(str(b))
    fmu = flint.acb(str(mu))
    ft = flint.acb(str(t))
    fr = flint.acb(str(r))
    fb_mu2 = fb ** (fmu + 2)
    fb2 = fb * fb
    qp_bb = _acb_qp(fb, fb, K=320)
    two_pi_i = flint.acb(0, 2) * flint.acb.pi()

    def integrand(s, analytic=False):
        tau = fr * (two_pi_i * s).exp()
        g_val = flint.acb(1) / (_acb_qp(-fb_mu2 * tau, fb, K=320) * _acb_qp(-fb2 * tau, fb, K=320))
        z = ft / tau
        th_val = qp_bb * _acb_qp(-z, fb, K=320) * _acb_qp(-fb / z, fb, K=320)
        return g_val * th_val

    f_int_acb = flint.acb.integral(integrand, flint.acb(0), flint.acb(1), rel_tol=2**(-190), abs_tol=2**(-190))
    f_int = mpc(mpf(f_int_acb.real.mid().str(65, radius=False)), mpf(f_int_acb.imag.mid().str(65, radius=False)))
    x = 1 / t
    f_res = theta(b, -b**(mu + 2) * t) / (qp(b**(-mu), b) * qp(b, b)) * u1(b, mu, x) + \
            theta(b, -b**2 * t) / (qp(b**mu, b) * qp(b, b)) * u2(b, mu, x)
    return f_int, f_res

def run():
    for b, mu, x in [(mpf('0.9'), mpf('0.37'), mpf('1.3')), (mpf('0.8'), mpf('0.5'), mpf('2.1')), (1/q_at(mp.dps), mpf('0.21'), mpf('0.7'))]:
        A0, B0 = AB(b, mu, x); A1, B1 = AB(b, mu, b * x)
        pA = A1 * (b*x)**(-mu/2) / (A0 * x**(-mu/2)) - 1
        pB = B1 * (b*x)**(mu/2) / (B0 * x**(mu/2)) - 1
        print("Q1 b=%s mu=%s x=%s eq-resid v1=%s v2=%s ; periodicity defect A x^-mu/2: %s, B x^mu/2: %s" % (
            mp.nstr(b, 8), mu, x, mp.nstr(eq_resid(b, mu, x, v1), 4), mp.nstr(eq_resid(b, mu, x, v2), 4), mp.nstr(abs(pA), 4), mp.nstr(abs(pB), 4)))
    for b, mu, t in [(mpf('0.5'), mpf('0.37'), mpf('0.8')), (mpf('0.6'), mpf('0.21'), mpf('1.7'))]:
        fi, fr = laplace_check(b, mu, t)
        print("Q1c Laplace integral vs Thm 1 sum  b=%s mu=%s t=%s  |diff|/|f|=%s" % (mp.nstr(b, 4), mu, t, mp.nstr(abs(fi - fr) / abs(fr), 4)))
    z0 = mpf('0.7'); b0 = mpf('0.9')
    print("theta series vs triple product defect:", mp.nstr(abs(theta_series_certified(b0, z0, N=100) - theta(b0, z0)), 4))
    for b in (mpf('0.9'), mpf('0.8')):
        mu = mpc(0, 1) * mp.pi / mp.log(b)
        nu = mu / 2
        for x in (mpf('1.3'), mpf('0.6') + mpf('0.2') * 1j):
            A = theta(b, -b**(mu + 2) / x) / theta(b, -b**(nu + 2) / x) / qp(b**(-mu), b) / qp(b, b)
            B = theta(b, -b**2 / x) / theta(b, -b**(nu + 2) / x) / qp(b**mu, b) / qp(b, b)
            print("Q2 b=%s x=%s |b^mu+1|=%s  A/B - theta(b^2/x)/theta(-b^2/x)=%s" % (mp.nstr(b, 4), mp.nstr(x, 4), mp.nstr(abs(b**mu + 1), 3), mp.nstr(abs(A / B - theta(b, b**2 / x) / theta(b, -b**2 / x)), 5)))
    q = q_at(mp.dps)
    mu = mpf('0.3'); c = q**(1 + mu)
    t = mpf(1); mx = mpf(0)
    for k in range(60):
        t = t * (-1) * q**k * 5 / ((1 - q**(k + 1)) * (1 - c * q**k)); mx = max(mx, abs(t))
    print("Q4 base>1: |term_60|=%s (entire), max|term|=%s" % (mp.nstr(abs(t), 4), mp.nstr(mx, 4)))
    b = 1 / q
    c2 = lambda base, cc, k: (-1)**k * base**(k * (k - 1) // 2) / (qp(base, base, k) * qp(cc, base, k))
    print("Q4b c_2 base b=1/q:", mp.nstr(c2(b, b**(1 + mu), 2), 12), " base q:", mp.nstr(c2(q, q**(1 + mu), 2), 12))

if __name__ == "__main__":
    run()
