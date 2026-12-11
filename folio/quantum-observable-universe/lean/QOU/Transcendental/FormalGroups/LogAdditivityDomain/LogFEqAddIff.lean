import Mathlib.Analysis.SpecialFunctions.Complex.Log
import QOU.Core.MultiplicativeFormalGroupDomain

/-!
# `log_F_eq_add_iff`

One link of `QOU.Transcendental.FormalGroups.LogAdditivityDomain`:
The domain of additivity of `log` for the multiplicative group law (ℂ place).
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 log_F_eq_add_iff
-/

namespace QOU.Transcendental.FormalGroups.LogAdditivityDomain

open Complex Real QOU.Core.MultiplicativeFormalGroupDomain

theorem log_F_eq_add_iff {x y : ℂ} (hx : 1 + x ≠ 0) (hy : 1 + y ≠ 0) :
    Complex.log (1 + F x y) = Complex.log (1 + x) + Complex.log (1 + y) ↔
      (1 + x).arg + (1 + y).arg ∈ Set.Ioc (-π) π := by
  rw [one_add_F]
  exact Complex.log_mul_eq_add_log_iff hx hy

end QOU.Transcendental.FormalGroups.LogAdditivityDomain
