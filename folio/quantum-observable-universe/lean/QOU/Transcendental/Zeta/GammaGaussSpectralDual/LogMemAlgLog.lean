import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.RingTheory.Algebraic.Integral

/-!
# Logarithms of algebraic numbers

Step of the Koblitz–Ogus criterion, `GammaTateTypeOfIsBalanced`.

Archimedean step: T3 log_mem_algLog
-/

set_option autoImplicit false
namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual

/-- The logarithms of positive algebraic numbers, a `ℚ`-subspace of `ℝ`. -/
noncomputable def algLog : Submodule ℚ ℝ where
  carrier := {x | IsAlgebraic ℚ (Real.exp x)}
  zero_mem' := by simpa using isAlgebraic_one
  add_mem' := fun {a b} ha hb => by
    simp only [Set.mem_setOf_eq, Real.exp_add]; exact IsAlgebraic.mul ha hb
  smul_mem' := fun q x hx => by
    simp only [Set.mem_setOf_eq] at hx ⊢
    refine IsAlgebraic.of_pow q.den_pos ?_
    have h1 : Real.exp (q • x) ^ q.den = Real.exp x ^ q.num := by
      rw [← Real.exp_nat_mul, ← Real.rpow_intCast, ← Real.exp_mul, Rat.smul_def, ← mul_assoc]
      congr 1
      have : (q.den : ℝ) * (q : ℝ) = q.num := by exact_mod_cast Rat.den_mul_eq_num q
      rw [this, mul_comm]
    rw [h1]
    obtain ⟨n, hn | hn⟩ := q.num.eq_nat_or_neg
    · rw [hn, zpow_natCast]; exact IsAlgebraic.pow hx n
    · rw [hn, zpow_neg, zpow_natCast]; exact IsAlgebraic.inv (IsAlgebraic.pow hx n)

/-- The logarithm of a positive algebraic number lies in `algLog`. -/
theorem log_mem_algLog {x : ℝ} (h0 : 0 < x) (hx : IsAlgebraic ℚ x) : Real.log x ∈ algLog := by
  change IsAlgebraic ℚ (Real.exp (Real.log x)); rwa [Real.exp_log h0]

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
