import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.RadialTransportEq
import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport`: `continuousOn_radialX`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Filter Topology Metric
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A]
variable [CompleteSpace A]

omit [CompleteSpace A] in
theorem continuousOn_radialX {ω : E → E →L[ℝ] A} {c x : E}
    (hω : ∀ t ∈ Icc (0:ℝ) 1, ContinuousAt ω (c + t • (x - c))) :
    ContinuousOn (radialX ω c x) (Icc 0 1) := by
  intro t ht
  have h1 : ContinuousAt (fun s : ℝ => ω (c + s • (x - c))) t :=
    ContinuousAt.comp (g := ω) (f := fun s : ℝ => c + s • (x - c)) (hω t ht) (by fun_prop)
  exact (h1.clm_apply continuousAt_const).continuousWithinAt

end KZHolonomy
