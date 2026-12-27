import QOU.Transcendental.MathlibExt.Polylog.SingleValued.CorrectedPolylogConj
import Mathlib.Analysis.Asymptotics.Lemmas

/-!
# `SingleValued`, `svPart_isLittleO`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 svPart_isLittleO
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- Taking the real or the imaginary part keeps a bound `o(g)`. -/
theorem svPart_isLittleO (n : ℕ) {G : ℝ → ℂ} {l : Filter ℝ} {g : ℝ → ℝ} (h : G =o[l] g) : (fun t => svPart n (G t)) =o[l] g := by
  refine (IsBigO.of_bound 1 (Eventually.of_forall fun t => ?_)).trans_isLittleO h
  rw [one_mul]
  unfold svPart
  split_ifs
  · exact abs_im_le_norm _
  · exact abs_re_le_norm _

end Polylog
