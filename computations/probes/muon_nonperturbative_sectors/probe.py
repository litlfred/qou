"""Exponential sectors of 4_1 against the muon gap. See PREREGISTRATION.md. Diagnostic only: nothing wired or fitted."""
from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))

from flint import acb, arb, arb_mat, ctx  # noqa: E402
from mpmath import mp, mpc, mpf  # noqa: E402
import mpmath as mm  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402

K = 90  # number of perturbative coefficients
NEED = mpf("-2.112e-7")


def load_state_integral():
    p = ROOT / "computations/probes/muon_series_collapse/muon_series_collapse_probe.py"
    spec = importlib.util.spec_from_file_location("msc", p)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod.state_integral


def kashaev(n):
    """sum_m prod_{k<=m} 4 sin^2(pi k/n)."""
    w = acb(arb(2) / n).exp_pi_i()
    z, s, p = acb(1), arb(1), arb(1)
    for _ in range(1, n):
        z *= w
        p *= 2 - 2 * z.real
        s += p
    return s


def coefficients():
    """phi(hbar) = 1 + b_1 hbar + ...: exact values of Kashaev's invariant, linear solve in 2 pi/N."""
    ctx.dps, mp.dps = 1500, 80
    vol = 2 * (acb(0, 1) * arb.pi() / 3).exp().polylog(2).imag
    ns = [2000 + 30 * j for j in range(K)]
    rows, rhs = [], []
    for n in ns:
        x = 2 * arb.pi() / n
        r = [arb(1)]
        for _ in range(K - 1):
            r.append(r[-1] * x)
        rows.append(r)
        rhs.append([kashaev(n) * arb(3).root(4) / (arb(n) ** 3).sqrt() * (-vol / x).exp()])
    sol = arb_mat(rows).solve(arb_mat(rhs))
    return [mpf(sol[i, 0].str(200, radius=False)) for i in range(K)]


def main() -> int:
    b = coefficients()
    mp.dps = 80
    r72 = 72 * mm.sqrt(3)
    print("coefficients minus exact b_1, b_2, b_3 (relative):",
          *[mm.nstr(b[i] / e - 1, 3) for i, e in ((1, 11 / r72), (2, mpf(697) / 2 / r72**2), (3, mpf(724351) / 30 / r72**3))])
    vol = 2 * mm.im(mm.polylog(2, mm.expjpi(mpf(1) / 3)))
    m = (K - 2) // 2
    pa, qa = mm.pade([b[n + 1] / mm.factorial(n) for n in range(2 * m + 1)], m, m)
    pa, qa = pa[::-1], qa[::-1]
    rot = mm.expj(mpf("0.35"))

    def phi(h, d=0):
        """Borel-Pade sum of phi (d=0) or phi' (d=1). h > 0: median, the real part of one lateral sum. h < 0: no singularity on the ray."""
        if h < 0:
            g = [mm.quad(lambda u: mm.exp(u / h) * (-u / h**2 if d else 1) * mm.polyval(pa, -u) / mm.polyval(qa, -u),
                         [0] + [-h * c for c in (3, 8, 16, 30, 50, 80, 130, 200)])]
            return (0 if d else 1) - g[0]

        def f(u):
            z = u * rot
            return mm.exp(-z / h) * (z / h**2 if d else 1) * mm.polyval(pa, z) / mm.polyval(qa, z) * rot
        cuts = [0] + [h * c for c in (3, 8, 16, 30, 50, 80, 130, 200)]
        return (0 if d else 1) + mm.re(mm.quad(f, cuts))

    def phi0(h):
        """Trivial connection, 1 + hbar^2 + (47/12) hbar^4 (arXiv:2111.04763 eq. 29 at i*hbar)."""
        return 1 + h**2 + mpf(47) / 12 * h**4

    print("\ncheck of the trivial sector on Kashaev's invariant: remainder after the geometric sum, against phi_0")
    ctx.dps = 70
    for n in (50, 63, 80):
        h = 2 * mm.pi / n
        ex = mpf(kashaev(n).str(65, radius=False))
        print("  N =", n, mm.nstr(ex - mpf(n) ** 1.5 / mm.root(3, 4) * mm.exp(vol / h) * phi(h), 12), " phi_0 =", mm.nstr(phi0(h), 12))

    q0 = mpf(Q_50_DIGIT_STR)
    hq, t0 = 1 - 1 / q0, mm.log(q0)
    integral = load_state_integral()

    def dfull(h):
        ctx.dps = 70
        ha, dh = arb(mm.nstr(h, 60)), arb(mm.nstr(h * mpf("1e-7"), 60))
        lz = [abs(integral((ha + j * dh) / (2 * arb.pi()), arb("0.05"), arb("0.016"))).log() for j in (-2, -1, 1, 2)]
        g = (lz[0] - 8 * lz[1] + 8 * lz[2] - lz[3]) / (12 * dh)
        return abs(mpf(g.str(50, radius=False))) * h * h / vol - 1

    for name, h in (("hbar_q", hq), ("log q0", t0)):
        print(f"\n[{name} = {mm.nstr(h, 12)}]")
        p, dp = phi(h), phi(h, 1)
        dgeo, df = -h * h / vol * dp / p, dfull(h)
        dpert = -h * h / vol * phi(-h, 1) / phi(-h)  # the state integral carries the conjugate sector exp(-V/hbar) phi(-hbar)
        print("  NP1 D full =", mm.nstr(df, 22), " D perturbative (Borel) =", mm.nstr(dpert, 22))
        print("      same for the geometric sector phi(+hbar) alone =", mm.nstr(dgeo, 12), " D/needed =", mm.nstr(dgeo / NEED, 6))
        print("      non-perturbative part =", mm.nstr(df - dpert, 5), "  2 exp(-2V/hbar) =", mm.nstr(2 * mm.exp(-2 * vol / h), 5))

        def r(x):
            return mm.root(3, 4) * (x / (2 * mm.pi)) ** 1.5 * phi0(x) * mm.exp(-vol / x) / phi(x)
        s = -h * h / vol * mm.diff(r, h, h=h * mpf("1e-15")) / (1 + r(h))
        print("  NP2 shift from the trivial sector =", mm.nstr(s, 6), "  gap/shift =", mm.nstr(NEED / s, 6))
        dk = 3 * h / (2 * vol) + dgeo + s
        print("      D of the Kashaev-type readout =", mm.nstr(dk, 8), "  D/needed =", mm.nstr(dk / NEED, 5))
        print("  NP1 D/needed =", mm.nstr(df / NEED, 6))

    def blocks(t):
        q = mm.exp(-t)
        g0 = g1 = mpf(0)
        poch, n = mpf(1), 0
        base = [1 - q**s for s in range(1, int(190 / t) + 2)]
        e1 = mm.fsum(q**s / base[s - 1] for s in range(1, len(base) + 1))
        while True:
            c = (-1) ** n * q ** (mpf(n * (n + 1)) / 2) / poch**2
            g0 += c
            g1 += (n + mpf(1) / 2 - 2 * e1) * c
            if n > 5 and abs(c) * 1000 < mpf(10) ** (-mp.dps) * (abs(g0) + abs(g1)):
                return g0, g1
            e1 -= q ** (n + 1)  # E_1^{(n)} - E_1^{(n+1)} = sum_s q^{s(n+1)} = q^{n+1}/(1-q^{n+1})
            e1 += q ** (n + 1) - q ** (n + 1) / (1 - q ** (n + 1))
            n += 1
            poch *= 1 - q**n

    def w(t):
        g0, g1 = blocks(t)
        s = mm.sqrt(mpc(0, t / (2 * mm.pi)))
        return g0 / s / 2 + s * g1

    print("\nNP3 check: |W| 3^{1/4} and phase against the series at t = 0.05 (least-term accuracy)")
    t = mpf("0.05")
    ser = mm.fsum(b[n] * mpc(0, 1) ** n * t**n for n in range(K))
    for lab, z in (("series(+i t) e^{-iV/t}", ser * mm.expj(-vol / t)), ("series(-i t) e^{+iV/t}", mm.conj(ser) * mm.expj(vol / t))):
        print("  ", lab, " |W 3^{1/4}/series - 1| =", mm.nstr(abs(w(t) * mm.root(3, 4) / z - 1), 5))

    eps = mpf("1e-15")
    rate = abs(mm.im(mm.log(w(t0 + eps) / w(t0 - eps)))) / (2 * eps)
    d3 = rate * t0**2 / vol - 1
    d3q = rate * q0 * hq**2 / vol - 1
    print("  NP3 D (against V/t^2) =", mm.nstr(d3, 10), " D/needed =", mm.nstr(d3 / NEED, 6))
    print("  NP3 D (derivative in hbar_q against V/hbar_q^2) =", mm.nstr(d3q, 10), " D/needed =", mm.nstr(d3q / NEED, 6))
    print("  q~ = exp(-4 pi^2/t) =", mm.nstr(mm.exp(-4 * mm.pi**2 / t0), 4))
    rate0 = abs(mm.log(abs(blocks(t0 + eps)[0] / blocks(t0 - eps)[0]))) / (2 * eps)
    print("  NP4 D =", mm.nstr(rate0 * t0**2 / vol - 1, 8))
    f = 2 * mm.fsum((-1) ** k * q0 ** (-mpf(k * (k + 1)) / 2) for k in range(120))
    print("\nNP5 F - 1 =", mm.nstr(f - 1, 10), " /needed =", mm.nstr((f - 1) / NEED, 6), "  exp(-pi^2/(2t)) =", mm.nstr(mm.exp(-mm.pi**2 / (2 * t0)), 4))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
