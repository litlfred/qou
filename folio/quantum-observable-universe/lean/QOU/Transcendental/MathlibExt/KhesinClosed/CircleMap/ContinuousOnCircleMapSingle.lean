import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.ContinuousOnCircleMap

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `continuousOn_circleMap_single`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 continuousOn_circleMap_single
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M E3} {a : ℝ} {η η' : ℝ → E3}

lemma continuousOn_circleMap_single [T2Space M] (hk : k.target = univ) (h : ClosedCurve a η) :
    ContinuousOn (circleMap k a η) {x | ∀ t ∈ Icc 0 a, x ≠ k.symm (η t)} := by
  have h1 := (continuousOn_circleMap hk h h).comp (f := fun x : M => ((0 : ℝ), x))
    (s := {x | ∀ t ∈ Icc 0 a, x ≠ k.symm (η t)}) (by fun_prop)
    fun x hx => ⟨⟨le_rfl, zero_le_one⟩, by rw [seg_zero]; exact hx⟩
  simpa only [Function.comp_def, seg_zero] using h1

end MathlibExt.KhesinClosed
