import QOU.Transcendental.MathlibExt.KhesinClosed.CurvePieces
import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldLiouville
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.MeasureTheory.Measure.Hausdorff

/-!
# An orbit almost never meets a given curve: `volume_lipschitz_image`

One step towards `orbit_meets_null`; see `OrbitNull.lean`.

Archimedean step: T2 volume_lipschitz_image
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- A Lipschitz image of a set of the plane is a null set of `ℝ³`. -/
lemma volume_lipschitz_image {f : ℝ × ℝ → E3} {s : Set (ℝ × ℝ)} {C : ℝ≥0}
    (hf : LipschitzOnWith C f s) : volume (f '' s) = 0 := by
  have h1 : dimH (f '' s) < ((3 : ℝ≥0) : ℝ≥0∞) := by
    refine (hf.dimH_image_le.trans (dimH_mono (subset_univ s))).trans_lt ?_
    rw [Real.dimH_univ_eq_finrank]
    simp
    norm_num
  have h2 : (Measure.hausdorffMeasure ((3 : ℝ≥0) : ℝ) : Measure E3) (f '' s) = 0 :=
    hausdorffMeasure_of_dimH_lt h1
  have h3 : ((3 : ℝ≥0) : ℝ) = (Module.finrank ℝ E3 : ℝ) := by simp
  rw [h3] at h2
  exact (Measure.absolutelyContinuous_isAddHaarMeasure volume
    (Measure.hausdorffMeasure (Module.finrank ℝ E3 : ℝ))) h2

end

end MathlibExt.KhesinClosed
