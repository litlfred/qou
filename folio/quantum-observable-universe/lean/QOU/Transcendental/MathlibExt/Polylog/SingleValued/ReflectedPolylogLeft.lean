import QOU.Transcendental.MathlibExt.Polylog.SingleValued.NormExpMul
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.CorrectedPolylogConj

/-!
# `SingleValued`, `reflectedPolylog_left`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 reflectedPolylog_left
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- Inside the disc the reflected function is the corrected polylogarithm. -/
theorem reflectedPolylog_left {n : ℕ} {c : ℕ → ℝ} {u : ℂ} (hu : ‖u‖ = 1) {t : ℝ} (ht : t < 0) :
    reflectedPolylog n c (Complex.exp t * u) = correctedPolylog n c (Complex.exp t * u) := by
  rw [reflectedPolylog, if_pos]
  rw [norm_exp_mul_of_norm_one hu]; exact Real.exp_le_one_iff.2 ht.le

end Polylog
