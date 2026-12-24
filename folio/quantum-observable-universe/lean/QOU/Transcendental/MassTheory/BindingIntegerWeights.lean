import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.BindingIntegerWeights

/-!
# Why the classical binding count is an integer, and the mass weights give none: the archimedean step

The algebraic part of this module lives in `QOU.Core.BindingIntegerWeights` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters once: $\log(t^m / t^k) = (m - k)\log t$. The integer weights themselves are algebraic and live in Core.

Archimedean step: T2 logRatio_pow
-/

namespace QOU.MassTheory.BindingIntegerWeights

open Equiv Equiv.Perm

/-- **The log of a ratio of `t`-powers is an integer multiple of `log t`.** -/
theorem logRatio_pow {t : ℝ} (ht : 0 < t) (m k : ℕ) :
    Real.log (t ^ m / t ^ k) = ((m : ℝ) - k) * Real.log t := by
  rw [Real.log_div (pow_ne_zero _ ht.ne') (pow_ne_zero _ ht.ne'), Real.log_pow, Real.log_pow]
  ring

section Perm

variable {α : Type*} [Fintype α] [DecidableEq α]

end Perm

section Generic

variable {R : Type*} [CommRing R]

end Generic

end QOU.MassTheory.BindingIntegerWeights
