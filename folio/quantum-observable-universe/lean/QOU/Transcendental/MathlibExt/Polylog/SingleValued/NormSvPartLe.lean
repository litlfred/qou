import QOU.Transcendental.MathlibExt.Polylog.SingleValued.CorrectedPolylogConj

/-!
# `SingleValued`, `norm_svPart_le`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 norm_svPart_le
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- The real or imaginary part is bounded by the absolute value. -/
theorem norm_svPart_le (n : ℕ) (w : ℂ) : ‖svPart n w‖ ≤ ‖w‖ := by
  unfold svPart
  split_ifs
  · exact abs_im_le_norm w
  · exact abs_re_le_norm w

end Polylog
