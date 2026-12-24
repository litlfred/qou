import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.EqOn
import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport`: `radialTransport_eq`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Filter Topology Metric
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A]
variable [CompleteSpace A]

theorem radialTransport_eq {ω : E → E →L[ℝ] A} {c x : E} {U : ℝ → A}
    (hX : ContinuousOn (radialX ω c x) (Icc 0 1)) (hU : IsFundSol (radialX ω c x) U) :
    radialTransport ω c x = U 1 := by
  rw [radialTransport, dif_pos hX]
  exact (exists_isFundSol hX).choose_spec.eqOn hX hU ⟨zero_le_one, le_rfl⟩

end KZHolonomy
