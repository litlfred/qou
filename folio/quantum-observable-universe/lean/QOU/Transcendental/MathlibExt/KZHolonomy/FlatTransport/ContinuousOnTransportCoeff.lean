import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.ContinuousOnRadialX
import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport`: `continuousOn_transportCoeff`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Filter Topology Metric
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A]
variable [CompleteSpace A]

omit [CompleteSpace A] in
theorem continuousOn_transportCoeff {ω : E → E →L[ℝ] A} {γ γ' : ℝ → E}
    (hω : ∀ t ∈ Icc (0:ℝ) 1, ContinuousAt ω (γ t)) (hγ : ContinuousOn γ (Icc 0 1))
    (hγ' : ContinuousOn γ' (Icc 0 1)) :
    ContinuousOn (fun t => ω (γ t) (γ' t)) (Icc 0 1) := by
  have : ContinuousOn (fun t => ω (γ t)) (Icc 0 1) := fun t ht =>
    (hω t ht).comp_continuousWithinAt (hγ t ht)
  exact this.clm_apply hγ'

end KZHolonomy
