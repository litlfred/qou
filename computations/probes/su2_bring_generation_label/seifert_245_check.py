"""Exact-integer check for audit addendum 11 (S^2(2,4,5) Seifert negative).
Preregistered: P1 false iff some cone order is divisible by 3; P2 false iff 3 | |H1|.
H1 of p-surgery on a knot in S^3 is Z/|p| (standard); figure-eight +2 -> |H1| = 2."""
cones = (2, 4, 5)
p1_carries_z3 = any(c % 3 == 0 for c in cones)
h1_fig8_plus2 = 2
h1_borromean = 1  # Poincare sphere, trivial H1
p2_carries_f3 = any(h % 3 == 0 for h in (h1_fig8_plus2, h1_borromean))
print("cone orders", cones, "-> order-3 exceptional fibre:", p1_carries_z3)
print("|H1| fig-8 +2 =", h1_fig8_plus2, " Borromean(+-1^3) =", h1_borromean, "-> 3-torsion:", p2_carries_f3)
assert not p1_carries_z3 and not p2_carries_f3
print("both preregistered predictions negative")
