"""F8: explicit colour-tail bound for M(W) = Sum_k tau(P_k) F(1/R_k(W)) at the proton pin q0.

Companion to lean/QOU/MassTheory/MTower/ColourTailBound.lean (closed form T(K), explicit rate,
truncation bound, f <= x). tau_k = [k+1]/[2]^k (balanced [n]); Sum_k tau_k = [2]^2;
T(K) = (t/h)(q^2 (q/t)^{K+1} - q^-2 (qt)^{-(K+1)}), t = q + 1/q, h = q - 1/q.
Reports K(eps) = least K with T(K)/[2]^2 <= eps, and compares with F11's earlier K ~ 29.
mpmath at 50 dps, no float64. Run: python3 computations/probes/mtower/f8_colour_tail_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from mpmath import mp, mpf  # noqa: E402
from _li_2_q_util import load_q_50dps  # noqa: E402

def main():
    with mp.workdps(max(50, mp.dps)):
        _run_main()


def _run_main():
    r = load_q_50dps()
    q = mpf(r[0] if isinstance(r, tuple) else r)
    t, h = q + 1 / q, q - 1 / q
    tot = t ** 2

    def tail(K):
        return (t / h) * (q ** 2 * (q / t) ** (K + 1) - q ** -2 * (q * t) ** (-(K + 1)))

    def B(n):
        return (q ** n - q ** -n) / h

    direct = mp.fsum(B(k + 1) / t ** k for k in range(4000))
    print(f"q0 = {mp.nstr(q, 25)}  [2]^2 = {mp.nstr(tot, 25)}  q/t = {mp.nstr(q / t, 20)}")
    print(f"check Sum_k tau_k - [2]^2 (4000 terms) = {mp.nstr(direct - tot, 5)}")
    print(f"check closed form vs direct partial sum at K = 10: "
          f"{mp.nstr(mp.fsum(B(k + 1) / t ** k for k in range(11)) - (tot - tail(10)), 5)}")
    print("| eps (relative to [2]^2) | K(eps) | T(K)/[2]^2 |")
    print("|---|---|---|")
    for e in ("1e-6", "1e-9", "1e-12", "1e-15"):
        eps = mpf(e)
        K = next(K for K in range(10000) if tail(K) / tot <= eps)
        print(f"| {e} | {K} | {mp.nstr(tail(K) / tot, 6)} |")
    for K in (29, 59):
        print(f"  K = {K}: relative tail {mp.nstr(tail(K) / tot, 6)}")
    print("  F = f: |F| <= 1 on (0,1] (f <= x, Lean dilogq_partial_le), so error <= T(K).")
    print("  F = g = f - f(1): |g| <= f(1) <= 1, so error <= f(1) T(K).")


if __name__ == "__main__":
    main()
