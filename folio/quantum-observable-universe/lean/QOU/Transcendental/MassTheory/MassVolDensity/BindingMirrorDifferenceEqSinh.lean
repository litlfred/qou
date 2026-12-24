import QOU.Transcendental.MassTheory.MassVolDensity.MassSplitOdd

/-!
# `MassVolDensity`, step 7 of 13: `binding_mirror_difference_eq_sinh`

Split from `QOU.Transcendental.MassTheory.MassVolDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassVolDensity.lean`.

Archimedean step: T1 binding_mirror_difference_eq_sinh
-/

namespace QOU.Mass

/-- ³H-side binding as `B₀·e^{−θ_B}`. -/
noncomputable def binding_mirror_low (B0 θB : ℝ) : ℝ := B0 * Real.exp (-θB)

/-- ³He-side binding as `B₀·e^{+θ_B}`. -/
noncomputable def binding_mirror_high (B0 θB : ℝ) : ℝ := B0 * Real.exp θB

/-- **Mirror binding difference is `2·B₀·sinh θ_B`** — the ODD channel: the
    M_λ-gate sidestep. The antisymmetric (difference) content is `sinh`, so
    it is computable from the difference alone, before the absolute average. -/
theorem binding_mirror_difference_eq_sinh (B0 θB : ℝ) :
    binding_mirror_high B0 θB - binding_mirror_low B0 θB
      = 2 * (B0 * Real.sinh θB) := by
  unfold binding_mirror_high binding_mirror_low
  rw [Real.sinh_eq]
  ring

end QOU.Mass
