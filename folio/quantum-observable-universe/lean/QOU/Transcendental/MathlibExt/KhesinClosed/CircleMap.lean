import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.WindingNoSeg

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`

Let `k` be a homeomorphism of an open set `O` of a Hausdorff space `M` onto `ℝ³`, and `η` a closed
curve in `ℝ³`. The circle map of `η` is extended by `1` from `O` to `M` (`circleMap`). It is
continuous off the curve, because it tends to `1` at infinity (`continuousOn_circleMap`).

`windingNo k a η b L` is the winding number of the circle map of `η` along the curve `b` in `M`,
the linking number of the small loop `η` with `b`. It is an integer for a loop `b`, it does not
change when `b` or `η` are deformed without meeting each other, and in the chart it is Gauss's
linking integral.

Archimedean step: T2 windingNo_const number of the solid angle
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

omit [T2Space M] in
/-- A constant curve has no winding number. -/
lemma windingNo_const (ha : 0 ≤ a) (hL : 0 ≤ L) {c : E3} (hd : ∀ s ∈ Icc 0 L, b s ≠ k.symm c) :
    windingNo k a (fun _ => c) b L = 0 := by
  have h1 : IsVar (fun s => circleMap k a (fun _ => c) (b s)) 0 L 0 := by
    refine (IsVar.const 1 0 L).congr fun s hs => ?_
    by_cases h : b s ∈ k.source
    · rw [circleMap_of_mem h, phase_const a ha (ne_of_ne_symm h (hd s hs))]
    · exact circleMap_of_notMem h
  rw [windingNo, h1.turn_eq hL, zero_div]

end

end MathlibExt.KhesinClosed
