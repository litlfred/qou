"""Third round (PREREGISTRATION.md, Addendum 6). Usage: python3 round3_probe.py Y1 Y2 Y4

Exact rationals (z3) only. Energies in units of t: x N + b N(N+1) - l(l+1) - kappa (2 l.s), x = ω/t.
"""
import sys
from fractions import Fraction
from z3 import Real, RealVal, Solver, sat

from total_spin_probe import constrain, mj_groups, with_l


def ls(u):
    return u[2] if u[1] == 2 * u[2] + 1 else -(u[2] + 1)


def solver(b=None):
    x, k, m, bb = Real("x"), Real("kappa"), Real("m"), Real("b")
    b = bb if b is None else b
    s = Solver()
    e = lambda u: x * u[0] + b * (u[0] * (u[0] + 1)) - u[2] * (u[2] + 1) - k * ls(u)
    constrain(s, with_l(mj_groups()), e, m)
    return s, x, k, bb


def lower(s, v, lo, hi, steps=24):
    """Rational bracket [lo, hi]: v <= lo is impossible, v <= hi is possible."""
    lo, hi = Fraction(lo), Fraction(hi)
    for _ in range(steps):
        mid = (lo + hi) / 2
        s.push(); s.add(v <= RealVal(mid)); r = s.check() == sat; s.pop()
        lo, hi = (lo, mid) if r else (mid, hi)
    return lo, hi


def show(name, br):
    near = [br[0].limit_denominator(n) for n in (50, 500)] + [br[1].limit_denominator(50)]
    print(f"   {name}: bracket width {float(br[1] - br[0]):.1e}, near {', '.join(map(str, near))}")


def y1():
    s, x, k, _ = solver(1)
    print("Y1 b = 1, real kappa")
    show("least ω/t", lower(s, x, 0, 100))
    show("minus the greatest ω/t", lower(s, -x, -1000, 0))
    show("least kappa", lower(s, k, 0, 5))
    show("minus the greatest kappa", lower(s, -k, -5, 0))
    for q in range(5, 17):
        c = Fraction(q, 4)
        s.push(); s.add(k == RealVal(c))
        if s.check() == sat:
            show(f"kappa = {c}: least ω/t", lower(s, x, 0, 100))
            show(f"kappa = {c}: minus the greatest ω/t", lower(s, -x, -1000, 0))
        else:
            print(f"   kappa = {c}: none")
        s.pop()


def y2():
    s, x, k, b = solver()
    print("Y2 b real")
    for c in (25, 0, -100, -1000):
        s.push(); s.add(x <= c); print(f"   ω/t <= {c}:", s.check()); s.pop()
    show("least b", lower(s, b, -100, 100))
    for c in (0, Fraction(1, 2), 2, 3):
        s.push(); s.add(b == RealVal(c)); r = s.check(); print(f"   b = {c}:", r)
        if r == sat:
            show(f"b = {c}: least ω/t", lower(s, x, -1000, 100))
        s.pop()


def y4():
    """ω = 1 and t = r ln q, r = 1/n, 1.10 < q < 1.12. Bounds on ln q by exact partial sums."""
    def ln(q, up):                      # ln q = 2 artanh z, z = (q-1)/(q+1)
        z = Fraction(q - 1, 1) / (q + 1)
        s = 2 * sum(z ** (2 * i + 1) / (2 * i + 1) for i in range(8))
        return s + (2 * z ** 17 / (17 * (1 - z * z)) if up else 0)
    a, b = Fraction(110, 100), Fraction(112, 100)
    print("Y4 r = 1/n, first-order interval")
    for n in range(1, 13):
        for k, lo, hi in ((2, 28, 36), (3, 36, 44)):       # lo t < 1 < hi t
            some = ln(b, True) * hi > n and ln(a, False) * lo < n
            all_ = ln(a, False) * hi > n and ln(b, True) * lo < n
            if some:
                print(f"   n = {n}, k = {k}: some q in the interval{', every q' if all_ else ''}")


for w in sys.argv[1:]:
    {"Y1": y1, "Y2": y2, "Y4": y4}[w]()
