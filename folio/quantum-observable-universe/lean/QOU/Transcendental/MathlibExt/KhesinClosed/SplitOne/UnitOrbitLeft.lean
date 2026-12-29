import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne.PiecewiseC1Glue

/-!
# The linking number of a loop with a closed orbit: `unitOrbit_left`

One step towards `split_one`; see `SplitOne.lean`.

Archimedean step: T1 unitOrbit_left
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

lemma unitOrbit_left (hT : 0 < T) (y : M) : ∀ s ∈ Icc (0 : ℝ) 1,
    piece (unitOrbit g c T y) 0 (T / (T + 1)) s = orb g T y s := fun s hs => by
  have hT1 : 0 < T + 1 := by linarith
  have h1 : (T + 1) * (0 + s * (T / (T + 1) - 0)) = T * s := by field_simp; ring
  simp only [piece, unitOrbit, closedOrbit, orb, h1]
  rw [if_pos (mul_le_of_le_one_right hT.le hs.2)]

end unit

end

end MathlibExt.KhesinClosed
