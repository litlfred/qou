"""Front F10f (epic qou-mfx2, PR #10489): is the particle-hole anomaly the theta quasi-periodicity factor
of the q-difference equation's connection (complex-geometry lead 2)?

Pre-registered (sent to the lead before computing):
  E(x) = prod_m (1 + x q^-(2m+1)) solves E(qx) = (1+x) E(x/q), i.e. y(q^2 z) = (1 + q z) y(z) (z = x/q).
  Jacobi triple product: E(x) E(1/x) (p;p)_inf = theta(x) := Sum_n q^(-n^2) x^n, p = q^-2, with
      theta(q^2 x) = q x theta(x)                         (quasi-periodicity on the Tate curve C*/q^(2Z)).
  The x -> 0 solution is E(x); the x -> infinity solution is theta(x)/((p;p) E(1/x)); their connection
  is the theta quotient. Poisson summation (L = ln q, u = ln x):
      theta(x) = sqrt(pi/L) exp(u^2/(4L)) Sum_k exp(-pi^2 k^2/L) cos(pi k u/L),
  so with g = f - f(1), f = h ln E:
      g(x) + g(1/x) = h [ln theta(x) - ln theta(1)] = (h/(4L)) u^2 + h ln[T(u)/T(0)],
      T(u) = Sum_k exp(-pi^2 k^2/L) cos(pi k u/L)          (dual-nome theta, corrections ~ e^(-pi^2/L)).
  G(u) = u^2/(4L) is the log solution of the quasi-periodicity: G(u + 2L) - G(u) = u + L = ln(q x).
  Then test whether the tower's vacuum selects a sector: the vacuum of g is x = 1 (u = 0), the fixed point
  of x -> 1/x, where both expansions converge (|x| < q and |1/x| < q).

Run from the repository root:
    python3 computations/probes/mtower/f10f_theta_connection_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "computations" / "probes" / "local_hamiltonian"))
import exact_atom_trace as X  # noqa: E402  (COMPUTE_DPS; q0)

mp, M = X.mp, X.M
q, h = X.q, X.h
L = mp.log(q)
p = q ** -2


def e(v, d=20):
    return mp.nstr(v, d)


def E(x):
    return mp.nprod(lambda m: 1 + x * q ** -(2 * m + 1), [0, mp.inf])


def theta(x):
    """Exact Jacobi theta_3 closed form for sum_{n in Z} q^{-n^2} x^n (qou-sdx9)."""
    return mp.re(mp.jtheta(3, -mp.j * mp.log(x) / 2, 1 / q))


def T(u):
    """Exact Jacobi theta_3 closed form for sum_{k in Z} exp(-pi^2 k^2 / L) cos(pi k u / L) (qou-sdx9)."""
    return mp.jtheta(3, mp.pi * u / (2 * L), mp.exp(-mp.pi ** 2 / L))


def g(x):
    return M.tower_term_li2q(x) - M.tower_term_li2q(mp.mpf(1))


def main():
    pp = mp.nprod(lambda n: 1 - p ** n, [1, mp.inf])
    print(f"q0 = {e(q, 25)}  ln q = {e(L)}  pi^2/ln q = {e(mp.pi ** 2 / L)}  dps = {mp.mp.dps}")
    print("\n== T1: Jacobi triple product E(x) E(1/x) (p;p) = theta(x) ==")
    for x in (mp.mpf("0.3"), mp.mpf(2), mp.mpf(7)):
        print(f"  x = {x}: diff {e(E(x) * E(1 / x) * pp - theta(x), 3)}")
    print("\n== T2: quasi-periodicity theta(q^2 x) = q x theta(x) ==")
    for x in (mp.mpf("0.3"), mp.mpf(2)):
        print(f"  x = {x}: diff {e(theta(q * q * x) - q * x * theta(x), 3)}")
    print("\n== T3: the anomaly is the Gaussian factor exactly, plus the dual-nome theta ratio ==")
    for x in (mp.mpf("1.5"), mp.mpf(4), mp.mpf(70)):
        u = mp.log(x)
        lhs = g(x) + g(1 / x)
        gauss = h * u * u / (4 * L)
        dual = h * mp.log(T(u) / T(0))
        print(f"  x = {x}: g(x)+g(1/x) = {e(lhs)}   Gaussian = {e(gauss)}   dual-nome term = {e(dual, 5)}"
              f"   residual {e(lhs - gauss - dual, 3)}")
    print("  G(u) = u^2/(4 ln q): G(u + 2 ln q) - G(u) = u + ln q (Lean gaussian_quasi_period).")
    print("\n== T4: sectors and the vacuum ==")
    print("  x -> 0 solution E(x) (series radius q); x -> infinity solution theta(x)/((p;p) E(1/x)).")
    print("  orientation r vs 1/r  <=>  expanding the slot at 0 or at infinity (particle vs hole).")
    print("  g's vacuum is x = 1 (u = 0): the fixed point of x -> 1/x, inside both discs (1 < q).")
    print(f"  at the vacuum, the connection term h ln[theta(x)/theta(1)] and its first derivative vanish:")
    d1 = mp.diff(lambda t: h * mp.log(theta(mp.exp(t)) / theta(1)), 0)
    print(f"    d/du at u = 0: {e(d1, 3)}   (theta(1/x) = theta(x): even in u)")
    print("  -> the vacuum is self-dual and selects no sector; f(0) = 0 fixes the expansion point of the")
    print("     fugacity, not which of r, 1/r is the fugacity.")
    print("\n== verdicts ==")
    print("  exact: the particle-hole anomaly is EXACTLY h times the log of the Jacobi theta quotient on the")
    print("         Tate curve C*/q^(2Z); its u^2/(4 ln q) part is the quasi-periodicity (Gaussian) factor and")
    print("         the rest is the dual-nome theta ratio, O(e^(-pi^2/ln q)) ~ 1e-41.")
    print("  so: orientation = choice of expansion point / sector (0 vs infinity). Not selected by the vacuum")
    print("      (self-dual point u = 0) or by f(0) = 0. Downward conditional expectations select it only where")
    print("      a CS bound puts the variable in (0, 1] (1/R_k; F10e's 1/R^_k), not for r~_k.")


if __name__ == "__main__":
    main()
