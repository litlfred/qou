import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne.UnitOrbitLeft

/-!
# The linking number of a loop with a closed orbit: `unitOrbit_right`

One step towards `split_one`; see `SplitOne.lean`.

Archimedean step: T1 unitOrbit_right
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

section unit

omit [MetricSpace M] [ChartedSpace H M]
variable {g : ℝ → M → M} {c : M → M → ℝ → M} {T : ℝ}

lemma unitOrbit_right (hT : 0 < T) (hc : ∀ x y, c x y 0 = x) (y : M) : ∀ s ∈ Icc (0 : ℝ) 1,
    piece (unitOrbit g c T y) (T / (T + 1)) 1 s = c (g T y) y s := fun s hs => by
  have hT1 : 0 < T + 1 := by linarith
  have h1 : (T + 1) * (T / (T + 1) + s * (1 - T / (T + 1))) = T + s := by field_simp; ring
  simp only [piece, unitOrbit, closedOrbit, h1]
  rcases eq_or_lt_of_le hs.1 with h2 | h2
  · rw [if_pos (by linarith), ← h2, add_zero, hc]
  · rw [if_neg (by linarith), add_sub_cancel_left]

end unit

end

end MathlibExt.KhesinClosed
