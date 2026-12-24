import QOU.Transcendental.MassTheory.MaxContactHasBulk.SubAffinePerNucleon

/-!
# `MaxContactHasBulk`, step 2 of 3: `subAffine_ne_affine`

Split from `QOU.Transcendental.MassTheory.MaxContactHasBulk` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MaxContactHasBulk.lean`.

Archimedean step: T3 subAffine_ne_affine
-/

namespace QOU.Mass.MaxContactHasBulk
open Filter QOU.Mass.SurfaceExponentIsDimension QOU.Mass.CoordinationBulkCriterion

/-- **The sub-affine shape escapes the affine exclusion.** For `0 < θ < 1` its per-nucleon
exponent `1 − θ` is not `1`, so by `perNucleonExp_exponent_inj` it differs at some `A` from the
`p = 1` law every affine bond count produces. This is the first shape in the corpus that does. -/
theorem subAffine_ne_affine (ε κ c θ : ℝ) (hb : ε * c ≠ 0) (hθ0 : 0 < θ) (_hθ1 : θ < 1) :
    ∃ A : ℝ, 0 < A ∧
      perNucleonExp (ε * κ) (ε * c) (1 - θ) A ≠ perNucleonExp (ε * κ) (ε * c) 1 A := by
  by_contra hcon
  push_neg at hcon
  have h1 : (1 : ℝ) - θ ≠ 1 := by intro h; simp at h; linarith
  exact h1 (perNucleonExp_exponent_inj (ε * κ) (ε * c) (1 - θ) 1 hb (fun A hA => hcon A hA))

end QOU.Mass.MaxContactHasBulk
