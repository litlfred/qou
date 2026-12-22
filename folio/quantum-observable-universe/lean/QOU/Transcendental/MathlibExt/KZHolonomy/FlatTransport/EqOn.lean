import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.NormLeOfLinearDefect
import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport`: `IsFundSol.eqOn`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Filter Topology Metric
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A]
variable [CompleteSpace A]

omit [CompleteSpace A] in
theorem IsFundSol.eqOn {X U V : ℝ → A} (hX : ContinuousOn X (Icc 0 1)) (hU : IsFundSol X U)
    (hV : IsFundSol X V) : EqOn U V (Icc 0 1) :=
  linear_eqOn_of_hasDerivWithinAt hX hU.2 hV.2 (hU.1.trans hV.1.symm)

end KZHolonomy
