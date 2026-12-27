import QOU.Transcendental.MassTheory.CrewPartialTheta.Median.IsMedianResummationUnique

/-!
# `hasSum_partialTheta`

A step of `Median`.

Archimedean step: T2 hasSum_partialTheta
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The partial theta series `Σ n g(n) e^{2πi n² w}`. -/
noncomputable def partialTheta (g : ℤ → ℂ) (w : ℂ) : ℂ := qser (sq g) (-1 / 2) w

theorem hasSum_partialTheta (hq : QCoeff (sq g)) {w : ℂ} (hw : 0 < w.im) :
    HasSum (fun n : ℕ => n * g n * exp (2 * π * I * n ^ 2 * w)) (partialTheta g w) := by
  have h1 := (hq.summable_qser (-1 / 2) hw).hasSum
  have h2 := (hasSum_sq (g := g) (F := fun n => (n : ℂ) ^ (-((-1 / 2 : ℝ) : ℂ)) *
    exp (2 * π * I * n * w)) (S := partialTheta g w)).1 (h1.congr_fun fun n => by ring)
  refine h2.congr_fun fun n => ?_
  have h3 : ((n * n : ℕ) : ℂ) ^ (-((-1 / 2 : ℝ) : ℂ)) = n := by
    rw [show -((-1 / 2 : ℝ) : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; ring,
      show ((n * n : ℕ) : ℂ) = ((n ^ 2 : ℝ) : ℂ) by push_cast; ring,
      ← ofReal_cpow (by positivity), ← Real.sqrt_eq_rpow, Real.sqrt_sq (by positivity),
      ofReal_natCast]
  rw [h3]; push_cast; ring_nf

end MathlibExt.PartialTheta
