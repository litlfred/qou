"""F15f: face weight from q-6j / tetrahedral data (pre-registration f15f_q6j_face_preregistration.md).

Weighted Hodge 1-Laplacian w_e B1^T B1 + w_f B2 B2^T on the nucleon simplex. Spectrum (Lean
FaceWeightQ6j.lean): A w_e (x A-1), A w_f (x C(A-1,2)). With rho = w_f/w_e and g(y) = f(s+y) - f(s):
B2 = g(2c), B3 = 2g(3c) + g(3c rho), B4 = 3g(4c) + 3g(4c rho). Candidates Q1-Q3 fixed in advance.
mpmath 50 digits, no float64. AME is comparison only.
"""
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3]))  # computations/
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP  # noqa: E402

with mp.workdps(max(50, mp.mp.dps)):
    q = +Q_MP  # proton pin, rounded to mp.dps
    h = q - 1 / q
    m2 = q + 1 / q - 2
    qn = lambda n: (q ** n - q ** (-n)) / (q - 1 / q)

    def f(x):
        tot, eps = mp.mpf(0), 1 / q
        while x * eps > mp.mpf("1e-3"):
            tot += mp.log(1 + x * eps); eps /= q ** 2
        n, tail = 1, mp.mpf(0)
        while True:
            t = (-1) ** (n + 1) * (x * eps) ** n / n / (1 - q ** (-2 * n))
            tail += t
            if abs(t) < mp.mpf(10) ** (-55): break
            n += 1
        return h * (tot + tail)

    cands = {
        "Q1 Kenyon angle cot a2 / cot a1 = sqrt([2][3]/[4])": mp.sqrt(qn(2) * qn(3) / qn(4)),
        "Q2 Turaev-Viro (1/theta(2,2,2)) / Delta_1 = [2]^2/([3]^2[4])": qn(2) ** 2 / (qn(3) ** 2 * qn(4)),
        "Q3 admissibility (half-integer nucleon spins) = 0": mp.mpf(0),
    }
    t = mp.sqrt(m2 / 2)
    scales = [("(m^2, 1)", m2, mp.mpf(1)), ("(2t, 1/t)", 2 * t, 1 / t), ("(0, 1)", mp.mpf(0), mp.mpf(1))]
    print(f"q0 = {mp.nstr(q, 25)};  AME (comparison only): 3H/2H = 3.8127878, 4He/2H = 12.719637")
    print("F15e necessary conditions: face/pair gain b_f/b_e >= 0.81 (3H), >= 1.68 (4He)")
    for name, rho in cands.items():
        print(f"== {name}: rho = {mp.nstr(rho, 20)}")
        for sname, s, c in scales:
            g = lambda y: f(s + y) - f(s)
            b2 = g(2 * c)
            b3 = 2 * g(3 * c) + g(3 * c * rho)
            b4 = 3 * g(4 * c) + 3 * g(4 * c * rho)
            bf3 = g(3 * c * rho) / b2      # face-mode gain at A = 3 over the pair gain
            print(f"   {sname}: B3/B2 = {mp.nstr(b3 / b2, 15)}   B4/B2 = {mp.nstr(b4 / b2, 15)}   "
                  f"face gain / pair gain (A=3) = {mp.nstr(bf3, 10)}")
