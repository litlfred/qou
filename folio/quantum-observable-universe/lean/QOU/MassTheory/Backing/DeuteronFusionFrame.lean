import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Backing: the deuteron fusion frame (`prop:deuteron-fusion-frame`)

The three identities, over any commutative ring, with `v⁻¹` given as an explicit
two-sided inverse `w` (`v * w = 1`), `[2]_v = v + w`, `[3]_v = v² + 1 + w²`, and the bond
slope `z = [2]_v⁻¹` given by `z * [2]_v = 1`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/deuteron-fusion-frame.md
-/

namespace QOU.MassTheory.Backing.DeuteronFusionFrame

/-- **`prop:deuteron-fusion-frame`.** Let `v w : R` with `v w = 1` (so `w = v⁻¹`), put
`t = [2]_v = v + w`, `[3]_v = v² + 1 + w²`, and let `z` satisfy `z t = 1` (`z = [2]_v⁻¹`).
Then
1. `[2]_v² = [3]_v + 1`;
2. `1 + [2]_v² = 5 + (v − w)²`;
3. if `g² (1 + z²) = z²` then `g² (1 + [2]_v²) = 1`; and for every `g`,
   `det (1 + g M) = 0 ↔ g² (1 + [2]_v²) = 1` with `M = !![1, t; t, -1]`. -/
theorem deuteron_fusion_frame {R : Type*} [CommRing R] (v w z g : R) (hvw : v * w = 1)
    (hz : z * (v + w) = 1) :
    (v + w) ^ 2 = (v ^ 2 + 1 + w ^ 2) + 1 ∧
    1 + (v + w) ^ 2 = 5 + (v - w) ^ 2 ∧
    (g ^ 2 * (1 + z ^ 2) = z ^ 2 → g ^ 2 * (1 + (v + w) ^ 2) = 1) ∧
    (Matrix.det (1 + g • !![(1 : R), v + w; v + w, -1]) = 0 ↔
      g ^ 2 * (1 + (v + w) ^ 2) = 1) := by
  have hdet : Matrix.det (1 + g • !![(1 : R), v + w; v + w, -1]) =
      1 - g ^ 2 * (1 + (v + w) ^ 2) := by
    rw [Matrix.det_fin_two]
    simp
    ring
  refine ⟨by linear_combination 2 * hvw, by linear_combination 4 * hvw, fun hg => ?_, ?_⟩
  · -- multiply `g²(1+z²) = z²` by `t²` and use `z t = 1`
    linear_combination (v + w) ^ 2 * hg - (g ^ 2 - 1) * (z * (v + w) + 1) * hz
  · rw [hdet]
    constructor
    · intro h; linear_combination -h
    · intro h; linear_combination -h

end QOU.MassTheory.Backing.DeuteronFusionFrame
