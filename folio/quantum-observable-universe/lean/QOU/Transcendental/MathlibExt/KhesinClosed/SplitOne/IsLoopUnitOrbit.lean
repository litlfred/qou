import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne.UnitOrbitMem

/-!
# The linking number of a loop with a closed orbit: `isLoop_unitOrbit`

One step towards `split_one`; see `SplitOne.lean`.

Archimedean step: T1 isLoop_unitOrbit
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- The orbit, closed by a path, is a loop. -/
theorem isLoop_unitOrbit {g : ℝ → M → M} (h0 : ∀ x, g 0 x = x) {c : M → M → ℝ → M}
    (hc : ∀ x y, IsPath I (c x y) x y) {T : ℝ} (hT : 0 < T) {y : M}
    (ho : PiecewiseC1 I (orb g T y) 1) : IsLoop I (unitOrbit g c T y) := by
  have hc0 := fun x y => (hc x y).1
  refine ⟨piecewiseC1_glue (τ := T / (T + 1)) (by positivity)
    ((div_lt_one (by linarith)).2 (by linarith)) ?_ ?_, ?_⟩
  · exact PiecewiseC1_congr ho (unitOrbit_left hT y)
  · exact PiecewiseC1_congr (hc _ _).2.2 (unitOrbit_right hT hc0 y)
  · have h1 := unitOrbit_right (g := g) hT hc0 y 1 ⟨zero_le_one, le_rfl⟩
    rw [piece_one, (hc _ _).2.1] at h1
    rw [h1, unitOrbit, mul_zero, closedOrbit, if_pos hT.le, h0]

end

end MathlibExt.KhesinClosed
