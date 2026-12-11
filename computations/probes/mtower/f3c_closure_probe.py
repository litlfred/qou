"""F3c closure: divided powers of Kenyon's arctan (K5-K7) and the isoradial closure of the
q-tetrahedral ladder angles (C1). Epic qou-mfx2; fresh branch claude/mtower-f3c-closure off main.

Owner questions 2026-11-30 (via the lead): "waht is divied powers on kenyon arctan?",
"lit needed for planar graph?  can we use su_q(2)?". Pre-registered (posted before computing):
K5  arctan c = Sum (-1)^k (2k)! c^{[2k+1]}, c^{[n]} = c^n/n!: integer divided-power coefficients
    (arctan in HurwitzSeries Z, like log(1+u) = Sum (-1)^{n+1}(n-1)! u^{[n]}); Ti_2(c) =
    Sum (-1)^k (2k)!/(2k+1) c^{[2k+1]} is NOT integral (k = 1: -2/3). Lean: KenyonDividedPower.lean.
K6  Im f_q(ic) = h Sum_m arctan(c q^{-(2m+1)}) (product form, arg(1 + iy) = arctan y), so the
    quantum Kenyon term of leg 3, K_q(c) = -(2/pi) Im f_q(c e^{-i pi/2}), equals (2/pi) Im f_q(ic)
    exactly (f_q(conj x) = conj f_q(x)); the q -> 1 limit is (2/pi) Ti_2(c).
K7  theta = (1/2i) log lambda^2, lambda^2 = (1 + i tan theta)/(1 - i tan theta) (F8 Cayley, #10527):
    Kenyon's 2 theta/pi = (1/(pi i)) log lambda^2; only the normalisation by pi is non-ring.
C1  The q-6j angles al_k (cos^2 al_k = [k]/([2][k+1]); pivot-normalised couplings cot al_k, i.e.
    Kenyon half-angle th_k = pi/2 - al_k on the edge (k, k+1)). The rung vertices have degree 2 in
    the reduced ladder, so in any rhombic embedding they are BOUNDARY vertices (an interior degree-2
    vertex would need th_{k-1} + th_k = 0). Boundary turning at rung k (interior angle 2 th_{k-1}
    + 2 th_k): tau_k = pi - (2 th_{k-1} + 2 th_k) = 2(al_{k-1} + al_k) - pi, with al_0 = pi/2
    ([0] = 0). Flat straight strip needs tau_k = 0 <=> tan al_{k-1} tan al_k = 1; violated since
    tan^2 al_{k-1} tan^2 al_k = r_{k-1} r_k^2 r_{k+1} > 1. Limit tau_oo = 4 atan q - pi =
    2 gd(ln q) (Gudermannian): O(h), not O(h^2). Disk closure: smallest N with Sum_{k<=N} tau_k
    >= 2 pi; integer closure would need equality.

Run from the repository root:
    python3 computations/probes/mtower/f3c_closure_probe.py
"""
import sys
from fractions import Fraction
from math import factorial
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, X, M = F3.mp, F3.X, F3.M
q0, h0 = X.q, X.h
f = M.tower_term_li2q


def main():
    print(f"q0 = {mp.nstr(q0, 25)}  dps = {mp.mp.dps}")
    print("== K5: divided-power coefficients n! a_n ==")
    for k in range(5):
        n = 2 * k + 1
        at = Fraction(factorial(n) * (-1) ** k, n)
        ti = Fraction(factorial(n) * (-1) ** k, n * n)
        print(f"  n = {n}: arctan {at} (= (-1)^k (2k)! = {(-1) ** k * factorial(2 * k)}; integer: {at.denominator == 1})"
              f";  Ti_2 {ti} (integer: {ti.denominator == 1})")
    print("== K6: Im f_q(ic) = h Sum arctan(c q^-(2m+1)); K_q = (2/pi) Im f_q(ic) ==")
    for c in (mp.mpf("0.5"), mp.mpf(1), mp.mpf(2)):
        s = mp.mpf(0); m = 0
        while True:
            y = c * q0 ** (-(2 * m + 1))
            s += mp.atan(y)
            if y < mp.mpf(10) ** -75:
                break
            m += 1
        imf = h0 * s
        lp = mp.mpf(0); m = 0
        while True:
            y = c * q0 ** (-(2 * m + 1))
            lp += mp.log(1 + 1j * y)
            if y < mp.mpf(10) ** -75:
                break
            m += 1
        kq = -(2 / mp.pi) * h0 * mp.fsum(mp.arg(1 - 1j * c * q0 ** (-(2 * m + 1))) for m in range(0, 4000))
        print(f"  c = {mp.nstr(c, 4)}: h Sum arctan = {mp.nstr(imf, 20)}  Im[h Sum ln(1 + i c q^-(2m+1))] = "
              f"{mp.nstr(mp.im(h0 * lp), 20)}  K_q/(2/pi) = {mp.nstr(kq * mp.pi / 2, 20)}")
    print("== K7: theta = (1/2i) log lambda^2 ==")
    for th in (mp.mpf("0.3"), mp.mpf("1.2")):
        l2 = (1 + 1j * mp.tan(th)) / (1 - 1j * mp.tan(th))
        print(f"  theta = {th}: (1/2i) log lambda^2 = {mp.nstr(mp.log(l2) / 2j, 20)}")

    print("== C1: boundary turning of the q-tetrahedral ladder ==")
    qn = lambda n: (q0 ** n - q0 ** -n) / h0
    al = [mp.pi / 2] + [mp.acos(mp.sqrt(qn(k) / (qn(2) * qn(k + 1)))) for k in range(1, 401)]
    tau = [2 * (al[k - 1] + al[k]) - mp.pi for k in range(1, 401)]
    print("  al_k/pi, k = 0..5: " + ", ".join(mp.nstr(a / mp.pi, 10) for a in al[:6]))
    print("  tau_k/pi, k = 1..6: " + ", ".join(mp.nstr(t / mp.pi, 10) for t in tau[:6]))
    tinf = 4 * mp.atan(q0) - mp.pi
    gd = 2 * mp.atan(mp.tanh(mp.log(q0) / 2))
    print(f"  tau_400/pi = {mp.nstr(tau[-1] / mp.pi, 15)};  4 atan q - pi = {mp.nstr(tinf / mp.pi, 15)} pi;  "
          f"2 gd(ln q) = {mp.nstr(2 * gd / mp.pi, 15)} pi;  h = {mp.nstr(h0, 10)}, h^2 = {mp.nstr(h0 ** 2, 10)}")
    print(f"  flat-strip test tan al_(k-1) tan al_k = 1: k = 2..5 products = "
          + ", ".join(mp.nstr(mp.tan(al[k - 1]) * mp.tan(al[k]), 10) for k in range(2, 6)))
    cum = mp.mpf(0)
    for k, t in enumerate(tau, start=1):
        prev = cum
        cum += t
        if cum >= 2 * mp.pi:
            print(f"  cumulative turning reaches 2 pi between N = {k - 1} ({mp.nstr(prev / mp.pi, 12)} pi) and N = {k}"
                  f" ({mp.nstr(cum / mp.pi, 12)} pi): integer closure {abs(cum - 2 * mp.pi) < mp.mpf(10) ** -30}")
            break


if __name__ == "__main__":
    main()
