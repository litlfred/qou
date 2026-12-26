import QOU.Transcendental.MathlibExt.SphereChart.RangeChart

/-!
# ℝ³ in the three-sphere: `exists_extension`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.SphereChart`.

Archimedean step: T3 `exists_extension`
-/

set_option autoImplicit false

open Metric Set Topology

namespace MathlibExt.SphereChart

/-- **Every homeomorphism of `ℝ³` extends to the three-sphere.** -/
theorem exists_extension (φ : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ)) : ∃ Φ : S3 ≃ₜ S3, ∀ p, Φ (chart p) = chart (φ p) := by
  let e := OnePoint.equivOfIsEmbeddingOfRangeEq pole chart isEmbedding_chart range_chart
  have he : ∀ p : Fin 3 → ℝ, e p = chart p := fun _ => rfl
  refine ⟨(e.symm.trans φ.onePointCongr).trans e, fun p => ?_⟩
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, ← he p, e.symm_apply_apply]
  rfl

end MathlibExt.SphereChart
