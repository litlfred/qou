import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.ContinuousOnCircleMapSingle

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `continuousOn_circleMap_comp`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 continuousOn_circleMap_comp
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M E3} {a : ℝ} {η η' : ℝ → E3}

/-- The winding number of the circle map of `η` along `b : [0, L] → M`. -/
noncomputable def windingNo (k : OpenPartialHomeomorph M E3) (a : ℝ) (η : ℝ → E3) (b : ℝ → M)
    (L : ℝ) : ℝ := turn (fun s => circleMap k a η (b s)) 0 L / (2 * π)

section

variable [T2Space M] (hk : k.target = univ) (h : ClosedCurve a η) (h' : ClosedCurve a η')
  {b : ℝ → M} {L : ℝ} (hL : 0 ≤ L)

include hk h in
lemma continuousOn_circleMap_comp (hb : ContinuousOn b (Icc 0 L))
    (hd : ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 a, b s ≠ k.symm (η t)) :
    ContinuousOn (fun s => circleMap k a η (b s)) (Icc 0 L) :=
  (continuousOn_circleMap_single hk h).comp hb hd

end

end MathlibExt.KhesinClosed
