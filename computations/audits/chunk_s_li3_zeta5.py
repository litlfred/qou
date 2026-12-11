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
from mpmath import mp, polylog, exp, pi, zeta, sqrt, pslq, nstr, mpf, catalan, mpc

mp.dps = 60


def main() -> None:
    z = exp(mpc(0, 2) * pi / 5)
    li = [polylog(3, z**k) for k in range(1, 5)]
    ipi3 = mpc(0, 1) * pi**3
    d1 = ((li[0] - li[3]) / ipi3).real
    d2 = ((li[1] - li[2]) / ipi3).real
    print("(Li3(z)-Li3(z^4))/(i pi^3):", pslq([d1, 1], maxcoeff=10**6, maxsteps=10**6))
    print("(Li3(z^2)-Li3(z^3))/(i pi^3):", pslq([d2, 1], maxcoeff=10**6, maxsteps=10**6))
    chi = [0, 1, -1, -1, 1]  # Legendre symbol mod 5 (even character)
    l3 = sum(chi[a] * zeta(3, mpf(a) / 5) for a in range(1, 5)) / 125
    r1 = (li[0] + li[3]).real / 2
    r2 = (li[1] + li[2]).real / 2
    print("Re Li3(z):  ", pslq([r1, zeta(3), sqrt(5) * l3], maxcoeff=10**6, maxsteps=10**6))
    print("Re Li3(z^2):", pslq([r2, zeta(3), sqrt(5) * l3], maxcoeff=10**6, maxsteps=10**6))
    w = sqrt(2) + pi / 7  # generic real weight to test real and imaginary parts jointly
    comb = [x.real + w * x.imag for x in li]
    print("relation among Li3(z^k):", pslq(comb, maxcoeff=10**6, maxsteps=10**6))
    print("zeta3, sqrt5 L3, pi^3:", pslq([zeta(3), sqrt(5) * l3, pi**3], maxcoeff=10**10, maxsteps=10**7))
    print("8G =", nstr(8 * catalan, 15), " 4G =", nstr(4 * catalan, 15))


if __name__ == "__main__":
    main()
