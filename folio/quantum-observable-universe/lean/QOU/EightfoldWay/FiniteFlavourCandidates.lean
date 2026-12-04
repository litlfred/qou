import Mathlib.Tactic

/-!
# Finite-group candidates for the flavour fundamental `W`: icosahedral fails, Klein passes

Beans `qou-wyy9`, `qou-8pl1`. The owner's flavour datum asks for a 3-dimensional `W` with
`Λ³W ≅ 𝟙` and `Hom(𝟙, W ⊗ W) = 0` (`W` not self-dual). For a 3-dimensional irreducible
character `χ` of a finite group `G`, `dim Hom(𝟙, W ⊗ W) = (1/|G|) Σ_g χ(g)²`, and the
Frobenius–Schur indicator is `(1/|G|) Σ_g χ(g²)`.

Inputs (tier standard, character tables; Conway et al., ATLAS of Finite Groups):
* `A₅` (icosahedral rotations, `Aut` of the Bring curve is `S₅ ⊃ A₅`): classes of sizes
  `1, 15, 20, 12, 12`, `χ₃ = 3, -1, 0, φ, ψ` with `φ + ψ = 1`, `φ ψ = -1`; squaring fixes the
  first three classes and swaps the two 5-classes.
* `PSL(2,7)` (automorphisms of the Klein quartic, `Σ(168) ⊂ SU(3)`): classes of sizes
  `1, 21, 56, 42, 24, 24`, `χ₃ = 3, -1, 0, 1, α, β` with `α + β = -1`, `α β = 2`; squaring
  sends `4A ↦ 2A` and fixes the other classes.

Results: for `A₅`, `Σ χ² = 60 = |G|`, so `Hom(𝟙, W ⊗ W) ≠ 0` (the icosahedral 3 is
orthogonal; fails). For `PSL(2,7)`, `Σ χ² = 0` and the indicator sum is `0`: the Klein
3 is complex, `Hom(𝟙, W ⊗ W) = 0`. `Λ³W ≅ 𝟙` holds for both since both groups are perfect.
So the Klein 3 satisfies both conditions of the flavour datum; this is a lead, not a
derivation (`W` stays postulated, owner 2026-12-04).
-/

namespace QOU.EightfoldWay.FiniteFlavourCandidates

/-- `A₅`, 3-dim irrep: `Σ_g χ(g)² = 60 = |A₅|`, so `dim Hom(𝟙, W ⊗ W) = 1`. -/
theorem a5_sum_chi_sq {K : Type*} [Field K] (φ ψ : K) (hs : φ + ψ = 1) (hp : φ * ψ = -1) :
    1 * 3 ^ 2 + 15 * (-1) ^ 2 + 20 * 0 ^ 2 + 12 * φ ^ 2 + 12 * ψ ^ 2 = (60 : K) := by
  have : φ ^ 2 + ψ ^ 2 = 3 := by linear_combination (φ + ψ + 1) * hs - 2 * hp
  linear_combination 12 * this

/-- `A₅`, 3-dim irrep: Frobenius–Schur sum `Σ_g χ(g²) = 60` (real type). -/
theorem a5_frobeniusSchur {K : Type*} [Field K] (φ ψ : K) (hs : φ + ψ = 1) :
    1 * 3 + 15 * 3 + 20 * 0 + 12 * ψ + 12 * φ = (60 : K) := by
  linear_combination 12 * hs

/-- `PSL(2,7)`, 3-dim irrep: `Σ_g χ(g)² = 0`, so `Hom(𝟙, W ⊗ W) = 0`. -/
theorem psl27_sum_chi_sq {K : Type*} [Field K] (α β : K) (hs : α + β = -1) (hp : α * β = 2) :
    1 * 3 ^ 2 + 21 * (-1) ^ 2 + 56 * 0 ^ 2 + 42 * 1 ^ 2 + 24 * α ^ 2 + 24 * β ^ 2 = (0 : K) := by
  have : α ^ 2 + β ^ 2 = -3 := by linear_combination (α + β - 1) * hs - 2 * hp
  linear_combination 24 * this

/-- `PSL(2,7)`, 3-dim irrep: Frobenius–Schur sum `Σ_g χ(g²) = 0` (complex type). -/
theorem psl27_frobeniusSchur {K : Type*} [Field K] (α β : K) (hs : α + β = -1) :
    1 * 3 + 21 * 3 + 56 * 0 + 42 * (-1) + 24 * α + 24 * β = (0 : K) := by
  linear_combination 24 * hs

end QOU.EightfoldWay.FiniteFlavourCandidates
