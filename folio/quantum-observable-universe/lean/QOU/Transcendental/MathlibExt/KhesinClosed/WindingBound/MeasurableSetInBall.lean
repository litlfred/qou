import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.EventuallyFlatEq

/-!
# A bound for the winding number: `measurableSet_inBall`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 measurableSet_inBall
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

/-- The set of times at which the curve is in the ball of radius `R` of the chart. -/
def inBall (k : OpenPartialHomeomorph M R3) (R : ℝ) (a : ℝ → M) : Set ℝ :=
  {s | s ∈ Icc (0 : ℝ) 1 ∧ a s ∈ k.source ∧ nrm (k (a s)) < R}

omit [ChartedSpace H M] [T2Space M] in
lemma measurableSet_inBall (k : OpenPartialHomeomorph M R3) (R : ℝ) {a : ℝ → M}
    (ha : ContinuousOn a (Icc 0 1)) : MeasurableSet (inBall k R a) := by
  have h1 : IsOpen (k.source ∩ k ⁻¹' {z | nrm z < R}) :=
    k.isOpen_inter_preimage (isOpen_lt continuous_nrm continuous_const)
  obtain ⟨U, hU, h2⟩ := (continuousOn_iff'.1 ha) _ h1
  have h3 : inBall k R a = U ∩ Icc 0 1 := by
    rw [← h2]; ext s; exact ⟨fun h => ⟨h.2, h.1⟩, fun h => ⟨h.2, h.1⟩⟩
  rw [h3]; exact hU.measurableSet.inter measurableSet_Icc

end

end MathlibExt.KhesinClosed
