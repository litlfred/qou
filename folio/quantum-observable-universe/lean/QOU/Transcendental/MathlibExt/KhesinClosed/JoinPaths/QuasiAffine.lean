import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths.GaugeVelCongr

/-!
# Paths that move every small set into one place: `quasi_affine`

One step towards `exists_moves`; see `JoinPaths.lean`.

Archimedean step: T2 quasi_affine
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- An affine change of time does not carry null sets of times to other sets. -/
lemma quasi_affine (d : ℝ) :
    Measure.QuasiMeasurePreserving (fun s : ℝ => 2 * s + d) volume volume := by
  have a1 : Measure.QuasiMeasurePreserving (fun s : ℝ => 2 * s) volume volume :=
    ⟨measurable_const_mul 2, by
      rw [Real.map_volume_mul_left two_ne_zero]
      exact Measure.smul_absolutelyContinuous⟩
  exact (measurePreserving_add_right volume d).quasiMeasurePreserving.comp a1

end

end MathlibExt.KhesinClosed
