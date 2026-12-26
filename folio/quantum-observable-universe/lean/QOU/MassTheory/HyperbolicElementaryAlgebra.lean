import Mathlib.Data.Complex.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Two elementary facts used by the hyperbolic-volume modules

* `one_div_im_ne_zero`: `1/z` is off the real axis when `z` is.
* `horiz_neg`: the opposite of a horizontal vector of `ℝ³` is horizontal.

Neither uses a limit, an integral or a metric. They were stated in
`QOU.Transcendental.MassTheory.BlochWignerSymmetry` and
`QOU.Transcendental.MassTheory.HyperbolicIsometryAffine`, which now import this file.
-/

namespace QOU.Archimedean

/-- `1/z` is off the real axis when `z` is: `Im z⁻¹ = −Im z / |z|²`. Needed three
times below, and again in the `5₂` bridge, because every `hbw`-style hypothesis
about a dilogarithm has to be applied at both `z` and `1/z`. -/
theorem one_div_im_ne_zero {z : ℂ} (hz : z.im ≠ 0) : (1 / z).im ≠ 0 := by
  have hz0 : z ≠ 0 := fun h => hz (by rw [h]; simp)
  rw [one_div, Complex.inv_im, div_ne_zero_iff]
  exact ⟨neg_ne_zero.mpr hz, (Complex.normSq_pos.mpr hz0).ne'⟩

/-- The opposite of a horizontal vector is horizontal: `(-b)_z = 0`. -/
theorem horiz_neg {b : EuclideanSpace ℝ (Fin 3)} (hb : b 2 = 0) : (-b) 2 = 0 := by
  rw [PiLp.neg_apply, hb, neg_zero]

end QOU.Archimedean
