import QOU.Transcendental.FormalGroups.LogAdditivityDomain
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import QOU.Core.MultiplicativeFormalGroupDomain

/-!
# `LogAdditivityDomain`, step 2 of 3: `exp_log_one_add_F`

Split from `QOU.Transcendental.FormalGroups.LogAdditivityDomain` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `LogAdditivityDomain.lean`, which holds step 1.

Archimedean step: T3 exp_log_one_add_F
-/

namespace QOU.Transcendental.FormalGroups.LogAdditivityDomain
open Complex Real QOU.Core.MultiplicativeFormalGroupDomain

theorem exp_log_one_add_F {x y : ℂ} (hx : 1 + x ≠ 0) (hy : 1 + y ≠ 0) :
    Complex.exp (Complex.log (1 + F x y)) =
      Complex.exp (Complex.log (1 + x) + Complex.log (1 + y)) := by
  rw [one_add_F, Complex.exp_log (mul_ne_zero hx hy), Complex.exp_add,
    Complex.exp_log hx, Complex.exp_log hy]

end QOU.Transcendental.FormalGroups.LogAdditivityDomain
