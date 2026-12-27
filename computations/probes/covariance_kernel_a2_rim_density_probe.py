#!/usr/bin/env python3
"""qou-g0n2 rim-density probe (diagnostic, non-exact Bessel kernel in arb).

Preregistration: docs/audits/2026-12-27-qou-g0n2-rim-density.md (committed
before the first run). Tests the candidate local rim density
    b(rho) = (1/2) ln(2 pi) rho(1-rho) + sum_{d>=1} ln d sin^2(pi rho d)/(pi d)^2
T1: Q(theta)/sqrt(theta) -> H_pred = 1.87703, Q = 2 E[ln H] - E[ln N!].
T2: A_pred = sum_a b'(rho_a) Cov(1_a, omega3) against exact A_theta.
"""
import sys
import time
from fractions import Fraction

from flint import acb, arb, arb_mat, ctx

sys.path.insert(0, __file__.rsplit("/", 1)[0])
from covariance_kernel_a2_bessel_cauchy_probe import m_star, g_of  # noqa: E402

PREC_BITS = 320
H_PRED = arb("1.8770283053353744838")


def kernel(theta, W):
    """Discrete Bessel kernel K(x, y) = sum_{s>=1} J_{x+s} J_{y+s} on x, y in -W..W (real theta)."""
    z = 2 * theta.sqrt()
    pos = list(range(-W, W + 1))
    N = len(pos)
    J = {m: arb.bessel_j(z, m) if hasattr(arb, "bessel_j") else acb(z).bessel_j(m).real
         for m in range(-W + 1, W + 1)}
    Phi = arb_mat(N, 2 * W)
    for i, x in enumerate(pos):
        for s in range(1, W - x + 1):
            Phi[i, s - 1] = J[x + s]
    return pos, Phi * Phi.transpose()


def stats(theta, W, logs, want_cov=True):
    """E[ln H], Cov(ln H, P) and per-site Cov(1_a, P), density rho_a."""
    pos, K = kernel(theta, W)
    N = len(pos)
    gv = [arb(g_of(x).numerator) / g_of(x).denominator for x in pos]
    rho = [K[i, i] for i in range(N)]
    EP = sum((gv[i] * (rho[i] - (1 if pos[i] < 0 else 0)) for i in range(N)), arb(0))
    ElnH = arb(0)
    for ia in range(N):
        for ib in range(ia):
            Kab = K[ia, ib]
            ElnH += logs[ia - ib] * (rho[ia] - rho[ia] * rho[ib] + Kab * Kab)
    covP = None
    if want_cov:
        # Cov(1_a, P) = g(a) rho_a - sum_y g(y) K(a,y)^2
        covP = []
        for ia in range(N):
            s = arb(0)
            for iy in range(N):
                s += gv[iy] * K[ia, iy] * K[ia, iy]
            covP.append(gv[ia] * rho[ia] - s)
    return pos, rho, ElnH, EP, covP


def bprime(r):
    """b'(rho) = (1/2) ln(2pi)(1-2rho) + (1/pi) sum ln d sin(2 pi rho d)/d.

    sum ln d sin(2 pi x d)/d^s = -d/ds Im Li_s(e^{2 pi i x}); s-derivative by central difference.
    """
    eps = arb("1e-60")
    if r.mid() < eps or r.mid() > 1 - eps:
        # frozen region: the sine sum vanishes at rho in {0, 1}
        return (arb(2 * arb.pi()).log() / 2) * (1 - 2 * r.mid())
    r = r.mid()
    w = acb(0, 2 * arb.pi() * r).exp()
    h = arb("1e-30")
    one = acb(1)
    d = (w.polylog(one + h).imag - w.polylog(one - h).imag) / (2 * h)
    return (arb(2 * arb.pi()).log() / 2) * (1 - 2 * r) - d / arb.pi()


def E_ln_factorial(theta, t):
    """E[ln N!], N ~ Poisson(theta), theta = t an integer."""
    kmax = t + 80 * (int(t).bit_length() ** 2) + 200
    p = (-theta).exp()
    s = arb(0)
    lf = arb(0)
    for k in range(0, kmax + 1):
        if k > 0:
            p = p * theta / k
            lf += arb(k).log()
        s += p * lf
    return s


def run(n):
    theta = arb(n)
    W = m_star(n)
    logs = [None] + [arb(v).log() for v in range(1, 2 * W + 2)]
    h = arb("1e-25")
    t0 = time.time()
    pos, rho, L0, EP, covP = stats(theta, W, logs)
    _, rho_p, Lp, _, _ = stats(theta + h, W, logs, want_cov=False)
    _, rho_m, Lm, _, _ = stats(theta - h, W, logs, want_cov=False)
    # Cov(ln H, P) from E[ln H * P]: reuse the exact routine of PR 19994 (real theta)
    from covariance_kernel_a2_bessel_cauchy_probe import moments_at
    e1, e2, _ = moments_at(acb(theta), W, logs)
    covHP = (e2 - e1 * acb(EP)).real
    th2 = theta * theta
    d1L = (Lp - Lm) / (2 * h)
    d2L = (Lp - 2 * L0 + Lm) / (h * h)
    A_theta = covHP - th2 * (2 * d1L + d2L) / 2
    A_pred = arb(0)
    for i in range(len(pos)):
        d1 = (rho_p[i] - rho_m[i]) / (2 * h)
        d2 = (rho_p[i] - 2 * rho[i] + rho_m[i]) / (h * h)
        drho = covP[i] - th2 * (2 * d1 + d2) / 2
        A_pred += bprime(rho[i]) * drho
    Q = 2 * L0 - E_ln_factorial(theta, n)
    sq = theta.sqrt()
    out = dict(theta=n, W=W, EP_dev=(EP - th2 / 2), Q_over_sqrt=Q / sq,
               T1_dist=abs(Q / sq - H_PRED), A_theta=A_theta, r1=A_theta / (theta * sq),
               A_pred=A_pred, R=A_pred / A_theta, secs=time.time() - t0)
    for k, v in out.items():
        print(f"  {k} = {v.mid().str(10, radius=False) if isinstance(v, arb) else v}", flush=True)
    return out


def main():
    ctx.prec = PREC_BITS
    ns = [int(a) for a in sys.argv[1:]] or [64, 128, 256, 512, 1024]
    for n in ns:
        print(f"theta = {n}", flush=True)
        run(n)


if __name__ == "__main__":
    main()
