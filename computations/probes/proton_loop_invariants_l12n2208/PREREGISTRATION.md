# Preregistration: 2- and 3-loop invariants of the proton braid's own mapping torus L12n2208 (2026-12-27)

Committed before any run on L12n2208.

## Why
litlfred, 2026-12-27 03:01 UTC: "Pursue the bloch class". Under that route the leading term of the proton law is the regulator of a Bloch class, and its constant would come from the next invariants of the same manifold. The 1-, 2- and 3-loop invariants of m203, the Borromean rings (L6a4) and 4₁ are already computed and give no 12 (`proton_two_loop_m203_borromean`, `proton_three_loop_m203_borromean`). The mapping torus of the proton's own braid β_Bor = (σ₁σ₂⁻¹)³ with its axis, L12n2208 = otet12_00009 (12 regular ideal tetrahedra, 4 cusps, a 3-fold cyclic cover of m203), has not been computed. Loop invariants are not multiplicative under covers, so its values are not known in advance.

## Literature
Dimofte–Garoufalidis, Geom. Topol. 17 (2013): S₂ is defined modulo 1/24; S₃ is a genuine invariant; 4₁: S₂ = 11i/(72√3), S₃ = −1/54.

## Method
Unchanged from `proton_three_loop_m203_borromean` (probe.py and _s2_reference.py copied without edits): exact formal Gaussian integration in ℚ(√−3), with the multi-cusp construction (N − r edges plus r meridians) used there.

## Gates (must pass before the L12n2208 values count)
- G1: rerunning m004 reproduces S₂ = 11i/(72√3) (mod 1/24 in the rational part) and S₃ = −1/54.
- G2: S₂ and S₃ of L12n2208 agree in at least two Neumann–Zagier labelings.

## Candidates (3 trials)
S₃(L12n2208), 6·S₃(L12n2208), and S₃(L12n2208) − 3·S₃(m203) (the part not explained by the cover). Pass: ±12 exactly. S₂ is reported but cannot carry an integer (defined mod 1/24). Prior: negative.

No measured value is used. A pass would be a candidate for an owner card, not a derivation by itself.
