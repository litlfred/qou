import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.ContinuousOnCircleMapComp

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `exists_int_windingNo`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 exists_int_windingNo
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M E3} {a : ℝ} {η η' : ℝ → E3}

section

variable [T2Space M] (hk : k.target = univ) (h : ClosedCurve a η) (h' : ClosedCurve a η')
  {b : ℝ → M} {L : ℝ} (hL : 0 ≤ L)

include hk h hL in
/-- The winding number along a loop is an integer. -/
lemma exists_int_windingNo (hb : ContinuousOn b (Icc 0 L)) (hbc : b L = b 0)
    (hd : ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 a, b s ≠ k.symm (η t)) :
    ∃ n : ℤ, windingNo k a η b L = n := by
  obtain ⟨n, hn⟩ := (isVar_turn hL (continuousOn_circleMap_comp hk h hb hd)).exists_int hL
    (by rw [hbc])
  have := two_pi_pos.ne'
  exact ⟨n, by rw [windingNo, hn]; field_simp⟩

end

end MathlibExt.KhesinClosed
