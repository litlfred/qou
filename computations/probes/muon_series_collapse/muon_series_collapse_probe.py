"""Full 4_1 state integral at real q: do the higher terms cancel? See PREREGISTRATION.md. Diagnostic only."""
from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))

from flint import acb, arb, ctx  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402

ctx.dps = 70
I = acb(0, 1)
PI = arb.pi()
# Vol(4_1) = 2 Im Li_2(exp(i pi/3))
VOL = 2 * (I * PI / 3).exp().polylog(2).imag
NEED = arb("-2.1121e-7")


def state_integral(b2, hx, hw):
    """int_{R + i d} Phi_b(x)^2 e^{-pi i x^2} dx by the trapezoidal rule (exponentially convergent)."""
    b = b2.sqrt()
    cb = (b + 1 / b) / 2
    d = cb / 2
    eps = PI * b.min(1 / b) / 2
    nw = int((arb(110) / (cb * hw)).mid().floor().unique_fmpz()) + 1
    nodes = []
    for j in range(-nw, nw + 1):
        w = acb(hw * j, eps)
        nodes.append((-2 * I * w, hw / (4 * (w * b).sinh() * (w / b).sinh() * w)))
    nx = int((arb(110) / (2 * PI * d * hx)).mid().floor().unique_fmpz()) + 1
    inv = PI * I * (b2 + 1 / b2) / 12

    def log_phi(im):
        """log Phi_b at -k*hx + i*im, k = 0..nx (Re <= 0, where the integral has no cancellation)."""
        cur = [c * (a * acb(0, im)).exp() for a, c in nodes]
        step = [(-a * hx).exp() for a, _ in nodes]
        for _ in range(nx + 1):
            yield sum(cur, acb(0))
            cur = [u * v for u, v in zip(cur, step)]

    total = acb(0)
    for k, lp in enumerate(log_phi(d)):
        x = acb(-hx * k, d)
        total += (2 * lp - PI * I * x * x).exp()
    # Re x > 0: Phi_b(x) Phi_b(-x) = exp(pi i x^2 + pi i (b^2 + b^-2)/12)
    for k, lp in enumerate(log_phi(-d)):
        if k:
            x = acb(hx * k, d)
            total += (PI * I * x * x + 2 * inv - 2 * lp).exp()
    return total * hx


def main() -> int:
    z1 = abs(state_integral(arb(1), arb("0.05"), arb("0.04")))
    e = (VOL / (2 * PI)).exp()
    exact = (e - 1 / e) / arb(3).sqrt()
    print("validation b=1: ", z1.str(25, radius=False), "exact", exact.str(25, radius=False))
    q0 = arb(Q_50_DIGIT_STR)
    hq, t0 = 1 - 1 / q0, q0.log()
    r = 1 / (72 * arb(3).sqrt())
    s1, s2 = 11 * r, arb(1) / 54
    s3 = (arb(724351) / 30 - arb(11 * 697) / 2 + arb(1331) / 3) * r**3

    def dlog(h, hx, hw):
        dh = arb("1e-8") * h
        lz = [abs(state_integral((h + m * dh) / (2 * PI), hx, hw)).log() for m in (-2, -1, 1, 2)]
        return (lz[0] - 8 * lz[1] + 8 * lz[2] - lz[3]) / (12 * dh)

    for name, h in (("hbar_q", hq), ("log q0", t0)):
        g1, g2 = dlog(h, arb("0.06"), arb("0.02")), dlog(h, arb("0.05"), arb("0.016"))
        print(f"\nhbar = {name} = {h.str(12, radius=False)}")
        print("  d log|Z|/d hbar, two grids:", g1.str(18, radius=False), g2.str(18, radius=False))
        sign = 1 if g2 < 0 else -1  # +1: growing branch e^{+V/hbar}
        dev = abs(g2) * h * h / VOL - 1
        ser = -(s1 + sign * 2 * s2 * h + 3 * s3 * h * h) * h * h / VOL
        print("  branch:", "e^{+V/hbar}" if sign == 1 else "e^{-V/hbar}")
        print("  D full  =", dev.str(8, radius=False), " D three loops =", ser.str(8, radius=False))
        print("  D / needed =", (dev / NEED).str(6, radius=False))
        if name == "hbar_q":
            kas = 3 * h / (2 * VOL) - (s1 + 2 * s2 * h + 3 * s3 * h * h) * h * h / VOL
            print("  Kashaev normalisation: D =", kas.str(8, radius=False), " / needed =", (kas / NEED).str(6, radius=False))
        else:
            dq = abs(g2) * q0 * hq * hq / VOL - 1  # dt/d hbar_q = q
            print("  derivative in hbar_q against V/hbar_q^2: D =", dq.str(8, radius=False),
                  " / needed =", (dq / NEED).str(6, radius=False))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
