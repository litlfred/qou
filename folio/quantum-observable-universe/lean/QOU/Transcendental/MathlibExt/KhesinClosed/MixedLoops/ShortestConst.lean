import QOU.Transcendental.MathlibExt.KhesinClosed.MixedLoops.SwingJn

/-!
# The loops of an orbit that is closed by a shortest geodesic: `shortest_const`

One step towards `mix_err`; see `MixedLoops.lean`.

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

/-- A constant path is shortest. -/
lemma shortest_const {M : Type*} [TopologicalSpace M] [ChartedSpace H M] (G : Metric2 I M) (x : M) :
    Shortest G (fun _ => x) x x ∧ curveLength G (fun _ => x) = 0 := by
  have h1 : ∀ t : ℝ, len G x (vel (I := I) (fun _ : ℝ => x) t) = 0 := fun t => by
    have h2 : vel (I := I) (fun _ : ℝ => x) t = 0 := by
      unfold vel; rw [mfderiv_const]; rfl
    rw [h2, len, map_zero, Real.sqrt_zero]
  have h3 : curveLength G (fun _ => x) = 0 := by
    unfold curveLength; simp [h1]
  refine ⟨⟨⟨rfl, rfl, ∅, fun _ _ _ _ _ _ => contMDiffOn_const⟩, fun a _ => ?_, ?_⟩, h3⟩
  · rw [h3]; exact bot_le
  · exact Eventually.of_forall fun t _ => by rw [h3, h1, ENNReal.ofReal_zero]

end

end MathlibExt.KhesinClosed
