"""Conjecture audit chunk S (2026-11-28): Li_3 at fifth roots of unity, knot volumes.

Checks the numerical claims quoted in docs/audits/2026-11-28-conjecture-audit-S.md
for conj:qou-infra-discharges-goncharov-zeta5 and conj:b1-hyperbolic-rows-theorem.
mpmath throughout, 60 dps; PSLQ for integer relations. No witness is written.

Expected output:
  (Li3(z)-Li3(z^4))/(i pi^3) = 8/125, (Li3(z^2)-Li3(z^3))/(i pi^3) = 4/125
  100 Re Li3(z^k) = -24 zeta(3) +/- 25 sqrt5 L(3,chi_5)  (k = 1 / 2)
  one integer relation among the four values: [1, -2, 2, -1]
  no relation among zeta(3), sqrt5 L(3,chi_5), pi^3 with coefficients <= 1e10
  8G = Vol(Borromean) = 7.32772475..., 4G = Vol(Whitehead) = 3.66386237...
"""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import _path_bridge  # noqa: F401, E402
from _precision import set_compute_dps  # noqa: E402
from mpmath import mp, polylog, exp, pi, zeta, sqrt, pslq, nstr, mpf, catalan, mpc  # noqa: E402

set_compute_dps(60)


def main() -> None:
    z = exp(mpc(0, 2) * pi / 5)
    li = [polylog(3, z**k) for k in range(1, 5)]
    ipi3 = mpc(0, 1) * pi**3
    tol = mpf(10) ** -55
    # Exact Bernoulli B_3 identities: (Li_3(e^{2pi i x}) - Li_3(e^{-2pi i x}))/(i pi^3) = -4/3 * B_3(x)
    d1 = ((li[0] - li[3]) / ipi3).real
    d2 = ((li[1] - li[2]) / ipi3).real
    err_d1 = abs(d1 - mpf(8) / 125)
    err_d2 = abs(d2 - mpf(4) / 125)
    assert err_d1 < tol and err_d2 < tol
    print(f"(Li3(z)-Li3(z^4))/(i pi^3) = 8/125  (residual {nstr(err_d1, 4)})")
    print(f"(Li3(z^2)-Li3(z^3))/(i pi^3) = 4/125  (residual {nstr(err_d2, 4)})")
    # Exact Dirichlet character decomposition: 100 Re Li_3(z^k) = -24 zeta(3) +/- 25 sqrt(5) L(3, chi_5)
    chi = [0, 1, -1, -1, 1]  # Legendre symbol mod 5 (even character)
    l3 = sum(chi[a] * zeta(3, mpf(a) / 5) for a in range(1, 5)) / 125
    r1 = (li[0] + li[3]).real / 2
    r2 = (li[1] + li[2]).real / 2
    err_r1 = abs(100 * r1 - (-24 * zeta(3) + 25 * sqrt(5) * l3))
    err_r2 = abs(100 * r2 - (-24 * zeta(3) - 25 * sqrt(5) * l3))
    assert err_r1 < tol and err_r2 < tol
    print(f"100 Re Li3(z)   = -24 zeta(3) + 25 sqrt(5) L(3,chi_5)  (residual {nstr(err_r1, 4)})")
    print(f"100 Re Li3(z^2) = -24 zeta(3) - 25 sqrt(5) L(3,chi_5)  (residual {nstr(err_r2, 4)})")
    # Exact linear relation [1, -2, 2, -1] among Li_3(z^k) (follows from B_3(1/5) = 2 B_3(2/5))
    err_rel = abs(li[0] - 2 * li[1] + 2 * li[2] - li[3])
    assert err_rel < tol
    print(f"Li3(z) - 2 Li3(z^2) + 2 Li3(z^3) - Li3(z^4) = 0  (residual {nstr(err_rel, 4)})")
    # Open exploratory independence test among zeta(3), sqrt(5)*L(3, chi_5), pi^3
    print("zeta3, sqrt5 L3, pi^3:", pslq([zeta(3), sqrt(5) * l3, pi**3], maxcoeff=10**10, maxsteps=10**7))
    print("8G =", nstr(8 * catalan, 15), " 4G =", nstr(4 * catalan, 15))


if __name__ == "__main__":
    main()
