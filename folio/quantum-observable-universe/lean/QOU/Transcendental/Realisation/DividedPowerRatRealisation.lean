import QOU.Core.BracketCut
import Mathlib.Data.Real.Basic

/-!
# QOU.Transcendental.Realisation.DividedPowerRatRealisation — `(dpK ℝ).dpow j x = x^j / j!`

Real-place factorial-division realisation of `QOU.Core.BracketCut.dpK` (tiny-Transcendental
layout, owner card 2026-12-04; bean `qou-tnz0`). Kept in `QOU.Transcendental.Zeta.ArchimedeanExpCut`
namespace so existing callers resolve unchanged.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.ArchimedeanExpCut

open QOU.Core.BracketCut

/-- Over the reals the divided power is `x^j / j!`. This is the archimedean reading of the
divided power `dpK`; it lives on the `Realisation/` surface because it inverts `j!`. -/
lemma dpK_eq_div (j : ℕ) (x : ℝ) : (dpK ℝ).dpow j x = x ^ j / (j.factorial : ℝ) := by
  have hf : (j.factorial : ℝ) ≠ 0 := by exact_mod_cast j.factorial_ne_zero
  rw [eq_div_iff hf, mul_comm]
  exact dpK_fact j x

end QOU.Transcendental.Zeta.ArchimedeanExpCut
