import QOU.Transcendental.MathlibExt.Polylog.Basic.HasDerivAtPolylog
import QOU.Transcendental.MathlibExt.Polylog.Basic.ContinuousOnPolylogClosedBall
import QOU.Transcendental.MathlibExt.Polylog.Basic.PolylogZero
import QOU.Transcendental.MathlibExt.Polylog.Basic.PolylogZeroRight
import QOU.Transcendental.MathlibExt.Polylog.Basic.HasDerivAtPolylogTsum
import QOU.Transcendental.MathlibExt.Polylog.Basic.SummableTermOfNormLe
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# `Sign`, step 1 of 23: `hasDerivAt_polylog_radial`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 hasDerivAt_polylog_radial
-/

namespace Polylog
open Complex

/-- Radial derivative. -/
theorem hasDerivAt_polylog_radial (s : ℕ) {z : ℂ} {u : ℝ} (hu : 0 < u) (hz0 : z ≠ 0)
    (hz : ‖(u : ℂ) * z‖ < 1) :
    HasDerivAt (fun v : ℝ => (polylog (s + 1) ((v : ℂ) * z)).im)
      ((polylog s ((u : ℂ) * z)).im / u) u := by
  have hu0 : (u : ℂ) ≠ 0 := by exact_mod_cast hu.ne'
  have h := hasDerivAt_polylog (s := s + 1) (by omega) hz (mul_ne_zero hu0 hz0)
  have hl : HasDerivAt (fun v : ℂ => v * z) z (u : ℂ) := by
    simpa using (hasDerivAt_id (u : ℂ)).mul_const z
  have h2 := (h.comp (u : ℂ) hl).comp_ofReal
  have h3 := (Complex.imCLM.hasFDerivAt.comp_hasDerivAt u h2)
  refine h3.congr_deriv ?_
  simp only [Nat.add_sub_cancel, imCLM_apply]
  have : polylog s (↑u * z) / (↑u * z) * z = polylog s (↑u * z) / (u : ℂ) := by field_simp
  rw [this, div_ofReal_im]

end Polylog
