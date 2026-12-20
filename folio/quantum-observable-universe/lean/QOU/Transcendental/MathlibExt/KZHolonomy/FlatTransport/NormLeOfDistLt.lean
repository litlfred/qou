import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.ContinuousOnTransportCoeff
import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport`: `norm_le_of_dist_lt`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Filter Topology Metric
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A]
variable [CompleteSpace A]

lemma norm_le_of_dist_lt {F : Type*} [SeminormedAddCommGroup F] {p q : F} {B r : ℝ}
    (hp : ‖p‖ ≤ B) (hpq : dist p q < r) : ‖q‖ ≤ B + r := by
  have := norm_sub_norm_le q p
  rw [norm_sub_rev, ← dist_eq_norm] at this
  linarith

end KZHolonomy
