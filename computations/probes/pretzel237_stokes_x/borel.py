import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)
import mpmath as mp
def borel_pade(a, hbar, deg=None):
    """Laplace-Borel sum of sum a_k hbar^k along arg(hbar), Pade [L/M] of the Borel transform."""
    K = len(a)-1
    B = [a[k]/mp.factorial(k) for k in range(K+1)]
    L = K//2; M = K-L
    p, q = mp.pade(B, L, M)
    th = mp.arg(hbar)
    def f(t):  # zeta = t e^{i th}, int_0^inf e^{-zeta/hbar} B(zeta) dzeta / hbar
        zeta = t*mp.exp(1j*th)
        return mp.exp(-zeta/hbar)*mp.polyval(p[::-1], zeta)/mp.polyval(q[::-1], zeta)*mp.exp(1j*th)/hbar
    return mp.quad(f, [0, abs(hbar), 4*abs(hbar), 16*abs(hbar), 80*abs(hbar), mp.inf])

def borel_pade_ray(a, hbar, th_hbar):
    """Laplace-Borel sum along the ray arg(zeta) = th_hbar (hbar-plane), evaluated at hbar (need Re(zeta/hbar) > 0 on the ray)."""
    K = len(a)-1
    B = [a[k]/mp.factorial(k) for k in range(K+1)]
    p, q = mp.pade(B, K//2, K-K//2)
    e = mp.exp(1j*th_hbar)
    assert mp.re(e/hbar) > 0
    def f(t):
        zeta = t*e
        return mp.exp(-zeta/hbar)*mp.polyval(p[::-1], zeta)/mp.polyval(q[::-1], zeta)*e/hbar
    sc = abs(hbar)/mp.re(e*abs(hbar)/hbar)
    return mp.quad(f, [0, sc, 4*sc, 16*sc, 80*sc, mp.inf])
