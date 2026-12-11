import QOU.Transcendental.FormalGroups.LogAdditivityDomain.LogFEqAddIff

/-!
# `exp_log_one_add_F`

One link of `QOU.Transcendental.FormalGroups.LogAdditivityDomain`:
The domain of additivity of `log` for the multiplicative group law (ℂ place).
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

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
