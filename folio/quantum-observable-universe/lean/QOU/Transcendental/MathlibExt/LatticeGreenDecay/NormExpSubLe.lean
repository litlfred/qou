import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# `norm_exp_sub_le`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 norm_exp_sub_le
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

theorem norm_exp_sub_le {a b : ℂ} {m : ℝ} (ha : a.re ≤ m) (hb : b.re ≤ m) :
    ‖Complex.exp a - Complex.exp b‖ ≤ exp m * ‖a - b‖ := by
  refine (convex_halfSpace_re_le m).norm_image_sub_le_of_norm_hasDerivWithin_le
    (f := Complex.exp) (f' := Complex.exp) (fun x _ => (Complex.hasDerivAt_exp x).hasDerivWithinAt)
    (fun x hx => ?_) hb ha
  rw [Complex.norm_exp]; exact exp_le_exp.2 hx

end LatticeGreenDecay
