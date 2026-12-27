---
# qou-vm1x
$schema: bean/1.0.0
title: 'Verma slot: braided exterior cube vanishes at every depth at λ = −1 (conjecture V / V′)'
status: todo
type: task
created_at: 2026-12-27T04:15:00Z
updated_at: 2026-12-27T04:15:00Z
parent: qou-nyo9
---

Owner thread "Narrow the mass tower's unknowns" (N18 level premise). Audit:
docs/audits/2026-12-27-verma-exterior-cube-every-depth.md (PR 20405).

Proved: for each depth n, Λ³_σ M(λ) = 0 at depth n for all but finitely many t = q^λ. The proof
specialises to t = q^ℓ, ℓ ≥ n, where the cube matches that of V_ℓ, and then cites
Berenstein–Zwicknagl Thm 2.35. Exceptions are real: at depth 5 and q = 2 the quartic factor has roots
λ ≈ −0.38 and λ ≈ 4.38.

Open:
- (V): the depth-n block determinant det_n has no zero at t = q⁻¹, for every n.
- (V′): no zero for 0 < t ≤ q⁻¹ (every real λ ≤ −1).

Evidence: λ = −1 exact to depth 40 (q = 2, mod p). Every integer λ from −1 to −8 vanishes to depth
15 (preregistered). Real roots at depths 3 and 5 all lie above λ = −1. The sign scan on (0, 1/2] is
clean at depths 3, 5 and 7.

Tried:
- Degenerations q = 1, t → ∞ and the crystal limit all lose rank.
- Positivity (2026-12-27). For real q > 1 the braiding is self-adjoint for the tensor Shapovalov form,
  so S²/Λ² are orthogonal complements and Λ³ = 0 ⟺ (Λ² ⊗ M) ∩ (M ⊗ Λ²) = 0, two orthogonal
  projections on a definite space. But the Shapovalov form of M(λ) is definite up to the sign
  (−1)^depth for every real λ < 0, and λ ≈ −0.38 is exceptional. So positivity alone cannot give V′.
  It would need a quantitative bound on the angle between the two projections that holds exactly
  for λ ≤ −1.

Next routes:
1. A closed product formula for det_n. The symbolic computation at depth 7 did not finish in 40 min
   with sympy, so it needs a faster exact method (interpolation in t mod p).
2. The angle bound above.
3. A t → 0 limit plus control of the roots on (0, q⁻¹].
