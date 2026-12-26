#!/usr/bin/env python3
"""What each subtraction principle removes. Exact (sympy series at q = 1 and S_3 characters)."""
from sympy import Rational, cancel, exp, factor, limit, series, symbols

x, v = symbols("x v")


def laws(p):
    """(muon, constant-free proton)/v as functions of the local coordinate, p = 1/q."""
    q = 1 / p
    h2, s = (q - p) ** 2, (1 + p**2) * (1 + p**2 + p**4)
    rho = (4 + h2 - 3 * h2**2 - h2**3) / (h2 + 4)  # prop:borromean-markov-trace-closed-form
    return 1 / (1 - p) ** 2, 2 * s * rho / (1 - p) ** 2, s, rho


print("Linear principles, coefficients of v")
mu, pr, s, rho = laws(1 - x)
print("  A  pole term after rho -> rho - 1: value at q = 1 is", limit(cancel(2 * s * (rho - 1) / x**2), x, 0))
print("  B  subtracted from the proton:", 2 * (s * rho).subs(x, 0), "v/hbar^2 ; from the muon: 1 v/hbar^2 (all of it)")
for name, p in (("hbar", 1 - x), ("q - 1", 1 / (1 + x)), ("log q", exp(-x))):
    m, P, _, _ = laws(p)
    cs = [[series(f * x**2, x, 0, 4).removeO().coeff(x, k) for k in range(3)] for f in (m, P)]
    print(f"  C  coordinate {name:6s}: muon principal part and constant {cs[0]}, proton {cs[1]}")

print("\nAffine principles: characters at (identity, 3-cycle, transposition) = (proton, V^2, leptons)")
K = {"trivial": (1, 1, 1), "permutation C^3": (3, 0, 1), "(C^2)^3": (8, 2, 4), "(C^3)^3": (27, 3, 9),
     "regular": (6, 0, 0)}
for n, c in K.items():
    ok = c[1] == c[2] == 0
    print(f"  {n:16s} D1 {[-a for a in c]}  D2 {[str(-Rational(a, 2)) for a in c]}  muon and leptons free of a constant: {'yes' if ok else 'no'}")
# closed components: V^3 -> 3, V^2 -> 1, lepton words (transpositions) -> 2
for n, c in (("E  c", (3, 1, 2)), ("E  c - 1", (2, 0, 1))):
    print(f"  {n:16s} per kappa {[-a for a in c]}  muon and leptons free of a constant: {'yes' if c[1] == c[2] == 0 else 'no'}")
