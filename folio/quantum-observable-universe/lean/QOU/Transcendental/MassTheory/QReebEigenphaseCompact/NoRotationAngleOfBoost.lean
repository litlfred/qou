import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic.NormNum
import Mathlib.Data.Real.Basic
import QOU.Core.QReebEigenphaseCompact

/-!
# `QReebEigenphaseCompact`, step 1 of 6: `no_rotation_angle_of_boost`

Split from `QOU.Transcendental.MassTheory.QReebEigenphaseCompact` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QReebEigenphaseCompact.lean`.

Archimedean step: T3 no_rotation_angle_of_boost
-/

namespace QOU.MassTheory.QReebEigenphaseCompact

/-- **A boost block has no rotation angle.** If the normalized character `x = χ_λ/d_λ` exceeds 1 in
modulus, there is no real angle `θ` with `cos θ = x`: the eigenvalue is off the unit circle, so the
block is a boost (real scaling), not a rotation. Since the q-Reeb eigenphase is *defined* by
`cos θ_λ = χ_λ/d_λ`, it does not exist on such a block. (General; from `|cos θ| ≤ 1`.) -/
theorem no_rotation_angle_of_boost (x : ℝ) (hx : 1 < |x|) : ¬ ∃ θ : ℝ, Real.cos θ = x := by
  rintro ⟨θ, hθ⟩
  have h := Real.abs_cos_le_one θ
  rw [hθ] at h
  linarith

end QOU.MassTheory.QReebEigenphaseCompact
