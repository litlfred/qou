#!/usr/bin/env python3
"""Preregistered diagnostic probe: the A2 covariance A(n) at large n via the Bessel kernel.

Bean qou-g0n2 (feeds qou-ogrk). Preregistration and results:
docs/audits/2026-12-26-qou-g0n2-bessel-cauchy-a2-scale.md (preregistered in de9a2e8561
before the first run).

NON-EXACT, admitted by the owner 2026-12-26 14:18:35Z ("Allow it as a diagnostic"). All
arithmetic is ball arithmetic (python-flint acb/arb), so rounding is tracked; the kernel window
and the contour quadrature are truncated and checked by hypothesis H0, not bounded rigorously.
No float is used in any computation. Feeds no predicted value, paper text or proof.

A(n) = Cov_Planch_n(ln H, P), ln H = sum of ln(hook), P = sum of squared contents.
Particles D(lambda) = {lambda_i - i} are determinantal under the poissonized Plancherel measure
with the discrete Bessel kernel K(x, y) = sum_{s>=1} J_{x+s} J_{y+s}, J_m = J_m(2 sqrt(theta))
(Borodin-Okounkov-Olshanski, math/9905032, Thm 2). A box of hook v is a particle at a and a hole
at a - v. P = sum over particles of g(x) = x(x+1)(2x+1)/6, minus the vacuum value.
Fixed-n moments come from b_n = n! [theta^n] e^theta F(theta) (BOO eq. 1.10), trapezoid rule on
|theta| = n.
"""
import sys
import time
from fractions import Fraction
from math import ceil, comb, factorial, isqrt

from flint import acb, acb_mat, arb, ctx

sys.path.insert(0, __file__.rsplit("/", 1)[0])
from covariance_kernel_a2_concave_order_probe import nu_vector  # noqa: E402

PREC_BITS = 320


def m_star(n, extra=60):
    # ceil(e * sqrt(n)) with e < 2.7183, done in integers: ceil(27183 * sqrt(n) / 10000)
    return -(-27183 * (isqrt(n * 10**8) + 1) // 10**8) + extra


def n_nodes(n, scale=Fraction(1)):
    """Even M with the aliasing weight n^M n! / (n+M)! below 1e-50 (exact integer test).

    The trapezoid rule on |theta| = n returns b_n + sum_j b_{n+jM} n^{jM} n!/(n+jM)!; the first
    alias term dominates. (The preregistration estimated this weight as exp(-M^2/(2n)); that is
    only valid for M << n and undercounts M at small n, so the rule is computed exactly here.)
    scale > 1 enlarges M for the H0 truncation test.
    """
    m, fn = 2, factorial(n)
    while n ** m * fn * 10 ** 50 >= factorial(n + m):
        m += 2
    m = int(ceil(m * scale))
    return m + (m % 2)


def g_of(x):
    return Fraction(x * (x + 1) * (2 * x + 1), 6)


def moments_at(theta, W, logs):
    """Return (E[ln H], E[ln H * P]) under M_theta, kernel on positions -W..W."""
    z = 2 * theta.sqrt()
    pos = list(range(-W, W + 1))
    N = len(pos)
    J = {m: acb.bessel_j(z, m) for m in range(-W + 1, W + 1)}
    # Phi[x, s] = J_{x+s}, s = 1..2W, zero once x + s > W  ->  K = Phi Phi^T
    Phi = acb_mat(N, 2 * W)
    for i, x in enumerate(pos):
        for s in range(1, W - x + 1):
            Phi[i, s - 1] = J[x + s]
    K = Phi * Phi.transpose()
    gv = [acb(arb(g_of(x).numerator) / g_of(x).denominator) for x in pos]
    D = acb_mat(N, N)
    for i in range(N):
        D[i, i] = gv[i]
    S = K * D * K
    Kd = [K[i, i] for i in range(N)]
    Sd = [S[i, i] for i in range(N)]
    EP = sum((gv[i] * (Kd[i] - (1 if pos[i] < 0 else 0)) for i in range(N)), acb(0))
    ElnH = acb(0)
    Cov = acb(0)
    for ia in range(N):
        Kaa, Saa, ga = Kd[ia], Sd[ia], gv[ia]
        for ib in range(ia):
            v = ia - ib
            Kbb, Sbb, gb = Kd[ib], Sd[ib], gv[ib]
            Kab, Sab = K[ia, ib], S[ia, ib]
            Kab2 = Kab * Kab
            E = Kaa - Kaa * Kbb + Kab2
            T = (-Saa + Kaa * Sbb + Kbb * Saa - 2 * Kab * Sab
                 - ga * (-Kaa * Kaa + Kaa * Kaa * Kbb - Kaa * Kab2)
                 - gb * (-Kab2 + Kaa * Kbb * Kbb - Kbb * Kab2)
                 + ga * E * (1 - Kaa) - gb * E * Kbb)
            ElnH += logs[v] * E
            Cov += logs[v] * T
    return ElnH, Cov + ElnH * EP, EP


def A_kernel(n, extra=60, scale=Fraction(1), verbose=True):
    W = m_star(n, extra)
    M = n_nodes(n, scale)
    logs = [None] + [arb(v).log() for v in range(1, 2 * W + 2)]
    nn = arb(n)
    acc1 = acb(0)
    acc2 = acc_ep = acb(0)
    t0 = time.time()
    for k in range(M // 2 + 1):
        if k == 0:
            w = acb(1)
        elif 2 * k == M:
            w = acb(-1)  # exact, so sqrt(theta) does not straddle the branch cut
        else:
            phi = 2 * arb.pi() * k / M
            w = acb(phi.cos(), phi.sin())  # e^{i phi}
        theta = nn * w
        e1, e2, ep = moments_at(theta, W, logs)
        fac = theta.exp() * w ** (-n)  # e^theta theta^-n, times n^n handled below
        wt = 1 if k in (0, M // 2) else 2  # conjugate symmetry
        acc1 += wt * (fac * e1).real
        acc2 += wt * (fac * e2).real
        if k == 0:
            acc_ep = ep - nn * nn / 2  # E_theta[P] should be theta^2/2
    pref = arb(factorial(n)) / (arb(M) * nn ** n)
    b1 = pref * acc1.real
    b2 = pref * acc2.real
    A = b2 - comb(n, 2) * b1
    if verbose:
        print(f"  n={n} W={W} M={M} nodes={M // 2 + 1} time={time.time() - t0:.0f}s "
              f"EP-theta^2/2 at theta=n: {acc_ep.real.mid().str(5, radius=False)}", flush=True)
    return A, b1


def A_exact(n):
    nu, _ = nu_vector(n)
    return sum((arb(q.numerator) / q.denominator * arb(v).log() for v, q in enumerate(nu) if v >= 1 and q),
               arb(0))


def rel(a, b):
    return abs((a - b) / b)


def main():
    ctx.prec = PREC_BITS
    ok = True
    print("H1 validation (kernel vs exact)", flush=True)
    for n in (12, 24, 36, 48):
        Ak, _ = A_kernel(n)
        Ae = A_exact(n)
        r = rel(Ak, Ae)
        good = r < arb("1e-20")
        ok &= bool(good)
        print(f"  n={n:3d} A_kernel={Ak.mid().str(25, radius=False)} A_exact={Ae.mid().str(25, radius=False)} "
              f"rel={r.mid().str(3, radius=False)} {'ok' if good else 'FAIL'}", flush=True)
    print("H1:", "PASS" if ok else "FAIL", flush=True)
    print("H0 truncation at n=128", flush=True)
    A0, _ = A_kernel(128)
    A1, _ = A_kernel(128, extra=90, scale=Fraction(5, 4))
    r = rel(A1, A0)
    print(f"  rel change {r.mid().str(3, radius=False)}  H0:", "PASS" if r < arb("1e-20") else "FAIL", flush=True)
    print("H2/H3 table", flush=True)
    A48 = A_exact(48)
    r2_48 = A48 / (48 * arb(48).sqrt() * arb(48).log().sqrt())
    r1_48 = A48 / (48 * arb(48).sqrt())
    rows = {48: (A48, r1_48, r2_48)}
    for n in (64, 96, 128, 192, 256, 384, 512):
        An = A0 if n == 128 else A_kernel(n)[0]
        r1 = An / (n * arb(n).sqrt())
        r2 = r1 / arb(n).log().sqrt()
        rows[n] = (An, r1, r2)
        print(f"  n={n:3d} A={An.mid().str(15, radius=False)} r1={r1.mid().str(8, radius=False)} "
              f"r2={r2.mid().str(8, radius=False)} sign={'+' if An > 0 else '-'}", flush=True)
    h2 = all(v[0] > 0 for v in rows.values())
    print("H2:", "PASS" if h2 else "FAIL")
    ns = sorted(rows)
    log_law = all(abs(rows[n][2] / r2_48 - 1) < arb("0.05") for n in ns) and rows[512][1] / r1_48 >= arb("1.10")
    pure = (rows[512][1] / rows[256][1] - 1 < arb("0.01")) and rows[512][2] < arb("0.95") * r2_48
    print("H3:", "log law supported" if log_law else ("pure n^{3/2} supported" if pure else "undecided"))
    return 0


def single(n):
    """Follow-up (H4/H5 in the audit doc): A(n), r1, r2 at one n."""
    ctx.prec = PREC_BITS
    A, _ = A_kernel(n)
    r1 = A / (n * arb(n).sqrt())
    r2 = r1 / arb(n).log().sqrt()
    print(f"n={n} A={A.mid().str(15, radius=False)} r1={r1.mid().str(8, radius=False)} "
          f"r2={r2.mid().str(8, radius=False)} sign={'+' if A > 0 else '-'}", flush=True)
    if n == 1024:
        print("H4:", "PASS" if (arb("0.1597") < r1 < arb("0.1607")) else "FAIL")
        print("H5:", "PASS" if A > 0 else "FAIL")
    return 0


if __name__ == "__main__":
    if len(sys.argv) == 3 and sys.argv[1] == "--single":
        sys.exit(single(int(sys.argv[2])))
    sys.exit(main())
