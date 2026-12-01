# qou-mx0b open proofs: result

Owner, verbatim (relayed by the M_tower lead): *"work on all open prrofs"*. Pre-registration
`open_proofs_preregistration.md` (commit 605346eab, before any proof). Lean, no `sorry`,
standard axioms only: `TriangularStrip.lean`, `TriangularStripReal.lean`, and the extended
`ContactSpectralFunctional.lean`. Every pre-registered claim passed as stated.

## P1. The triangular strip: PROVED (Lean)

The triangular box `Fin (n+4) × Fin 3` is the square grid plus the diagonals `(i, r)–(i+1, r+1)`,
with conductances `a` (horizontal), `b` (vertical) and `d` (diagonal), and every vertex off the
middle row grounded.

- **Reduction.** The Dirichlet Laplacian on the middle row has diagonal `2(a + b + d)` and
  off-diagonal `−a`. So `a⁻¹ L = T` whenever `2(b + d) = m² a` (`tri_dirichlet_eq_ladder`).
- **Critical weights.** Take `b = x`, `d = y` and `a = (1 − xy)/(x + y)`. Then the half-angles
  `arctan a + arctan x + arctan y = π/2` (`tri_angles_close`), so the faces close and the weights
  are Kenyon-critical.
- **Matching condition.** It becomes `2(x + y)² = m²(1 − xy)` (`tri_matches_iff`), and this
  forces `xy < 1` (`tri_curve_xy_lt_one`).
- **Family.** For every `y` with `2y² < m²` there is exactly one `x > 0` on that curve
  (`tri_curve_exists_unique`). `tri_family` packages this: a one-parameter family of critical
  triangular strips, each with reduction exactly `T`, told apart by the diagonal conductance
  `d = y`. No further constraint from the chain fixes the parameter.

## P2. The lattice class: an irreducible choice (theorem pair)

- **(i) Square strip: the angle is forced.** With one cross edge per side, the positive root of
  `2t² = m²` is unique (`square_angle_unique`, with `strip_dirichlet_eq_ladder`). On the
  triangular curve this is the end point `y = 0` (`tri_curve_square`).
- **(ii) Triangular strip: the angle is free.** With two cross edges per side there is a
  one-parameter family (P1).
- **(iii) Mirror-symmetric member.** The only point with `x = y` has `x²(8 + m²) = m²`
  (`tri_curve_mirror`).

**Verdict.** The chain does not single out a lattice class. A canonical member exists only after
choosing a criterion:
- *minimal degree*, one cross edge per side, gives the square strip with `cos²θ = sech λ`;
- *mirror symmetry* gives the isosceles triangular strip.

Proposed sentence for the block (needs an owner card): "The lattice class is not determined by
the chain: the critical triangular strips realising `T` form a one-parameter family; the angle is
forced only for the square strip (one cross edge per side), and the mirror-symmetric triangular
member is unique."

## P3. Construction B, infinite sum: PROVED (Lean)

Set `ε_m = q^{−(2m+1)}` (`slotEps`) and `z_m = ε_m c/(1 + ε_m s)` (`slotZ`). Then
`0 ≤ ln(1 + k z_m) ≤ k c ε_m`, and `ε_m = q⁻¹ (q⁻²)ᵐ` is geometric, so every level series is
summable (`summable_log_level`).

The strict bounds hold for the full slot sum, for every `q > 1`, `s ≥ 0` and `c > 0`:
- `Σ'_m 2 ln(1 + 3z_m) < 3 Σ'_m ln(1 + 2z_m)` (`tsum_triangle_sub_pairwise`);
- `Σ'_m 3 ln(1 + 4z_m) < 6 Σ'_m ln(1 + 2z_m)` (`tsum_tetra_sub_pairwise`).

So `B(K₃) < 3 B(K₂)` and `B(K₄) < 6 B(K₂)` hold for the production `f` itself, not only for
finite truncations.
