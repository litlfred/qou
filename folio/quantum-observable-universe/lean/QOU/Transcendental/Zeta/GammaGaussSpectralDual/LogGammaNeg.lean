import QOU.Transcendental.Zeta.GammaGaussSpectralDual.LogMemAlgLog
import QOU.Transcendental.Zeta.GammaGaussSpectralDual.IsAlgebraicSinPiRat
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.LinearAlgebra.Quotient.Basic

/-!
# `log Γ` modulo logarithms of algebraic numbers is odd

Step of the Koblitz–Ogus criterion, `GammaTateTypeOfIsBalanced`.

Archimedean step: T3 logGamma_neg
-/

set_option autoImplicit false
open Finset BetaSystem

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
variable {N : ℕ} [NeZero N]

/-- `log Γ(a) - a log π` on `ℤ/N`, modulo logarithms of algebraic numbers. -/
noncomputable def logGamma (r : ZMod N) : ℝ ⧸ algLog :=
  if r = 0 then 0 else
    algLog.mkQ (Real.log (Real.Gamma (r.val / N)) - (r.val / N : ℝ) * Real.log Real.pi)

/-- `logGamma` is odd, by Euler's reflection formula. -/
theorem logGamma_neg (r : ZMod N) : logGamma (-r) = -logGamma r := by
  have hN : (0 : ℝ) < N := Nat.cast_pos.mpr (Nat.pos_of_ne_zero (NeZero.ne N))
  by_cases h : r = 0
  · simp [logGamma, h]
  haveI : NeZero r := ⟨h⟩
  rw [logGamma, logGamma, if_neg (neg_ne_zero.mpr h), if_neg h, eq_neg_iff_add_eq_zero, ← map_add,
    Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, ZMod.val_neg_of_ne_zero,
    Nat.cast_sub (ZMod.val_lt r).le, sub_div, div_self hN.ne']
  set a : ℝ := r.val / N with ha
  have ha0 : 0 < a := div_pos (Nat.cast_pos.mpr
    (Nat.pos_of_ne_zero fun h' => h ((ZMod.val_eq_zero r).mp h'))) hN
  have ha1 : a < 1 := (div_lt_one hN).mpr (Nat.cast_lt.mpr (ZMod.val_lt r))
  have hs : 0 < Real.sin (Real.pi * a) := Real.sin_pos_of_pos_of_lt_pi
    (mul_pos Real.pi_pos ha0) (by nlinarith [Real.pi_pos])
  have h1 := Real.Gamma_mul_Gamma_one_sub a
  have h2 : Real.log (Real.Gamma (1 - a)) - (1 - a) * Real.log Real.pi
      + (Real.log (Real.Gamma a) - a * Real.log Real.pi) = -Real.log (Real.sin (Real.pi * a)) := by
    have := congrArg Real.log h1
    rw [Real.log_mul (Real.Gamma_pos_of_pos ha0).ne' (Real.Gamma_pos_of_pos (by linarith)).ne',
      Real.log_div Real.pi_ne_zero hs.ne'] at this
    linear_combination this
  rw [h2]
  refine neg_mem (log_mem_algLog hs ?_)
  have h3 := isAlgebraic_sin_pi_rat ((r.val : ℚ) / N)
  have h4 : ((((r.val : ℚ) / N : ℚ)) : ℝ) = a := by rw [ha]; push_cast; rfl
  rw [h4] at h3
  exact (isAlgebraic_algebraMap_iff (algebraMap ℝ ℂ).injective).mp h3

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
