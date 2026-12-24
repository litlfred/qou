import QOU.Transcendental.MassTheory.MassVolDensity.BindingMirrorDifferenceEqSinh

/-!
# `MassVolDensity`, step 8 of 13: `binding_mirror_average_eq_cosh`

Split from `QOU.Transcendental.MassTheory.MassVolDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassVolDensity.lean`.

Archimedean step: T1 binding_mirror_average_eq_cosh
-/

namespace QOU.Mass

/-- **Mirror binding average is `B₀·cosh θ_B`** — the EVEN channel (the
    absolute scale, which the per-block M_λ gate blocks). -/
theorem binding_mirror_average_eq_cosh (B0 θB : ℝ) :
    (binding_mirror_high B0 θB + binding_mirror_low B0 θB) / 2
      = B0 * Real.cosh θB := by
  unfold binding_mirror_high binding_mirror_low
  rw [Real.cosh_eq]
  ring

end QOU.Mass
