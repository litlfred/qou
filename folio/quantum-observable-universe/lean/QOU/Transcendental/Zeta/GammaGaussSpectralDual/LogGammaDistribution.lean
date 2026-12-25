import QOU.Transcendental.Zeta.GammaGaussSpectralDual.LogGammaNeg
import QOU.Transcendental.Zeta.GammaMultiplication.GaussMultiplication
import MathlibExt.OddDistribution

/-!
# `log Γ` modulo logarithms of algebraic numbers is a distribution

Step of the Koblitz–Ogus criterion, `GammaTateTypeOfIsBalanced`.

Archimedean step: T3 logGamma_distribution
-/

set_option autoImplicit false
open Finset BetaSystem

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
variable {N : ℕ} [NeZero N]

/-- `logGamma` is a distribution, by Gauss's multiplication formula. -/
theorem logGamma_distribution : OddDistribution.IsDistribution (logGamma (N := N)) := by
  rintro p hp ⟨m, hm⟩ x
  have hN0 : 0 < N := Nat.pos_of_ne_zero (NeZero.ne N)
  have hm0 : 0 < m := Nat.pos_of_ne_zero (by rintro rfl; exact NeZero.ne N (by simpa using hm))
  have hNr : (N : ℝ) = p * m := by rw [hm]; push_cast; rfl
  have hpr : (0 : ℝ) < p := Nat.cast_pos.mpr hp.pos
  have hmr : (0 : ℝ) < m := Nat.cast_pos.mpr hm0
  have hNr0 : (0 : ℝ) < N := Nat.cast_pos.mpr hN0
  have hv := OddDistribution.val_mul_natCast hm x
  by_cases hx : (p : ZMod N) * x = 0
  · -- the fibre over `0` is symmetric
    rw [hx, logGamma, if_pos rfl]
    set S := ∑ y ∈ univ.filter (fun y : ZMod N => (p : ZMod N) * y = 0), logGamma y
    have h1 : S = -S := by
      rw [← sum_neg_distrib]
      refine sum_bij (fun y _ => -y) (fun y hy => ?_) (fun _ _ _ _ h => neg_injective h)
        (fun y hy => ⟨-y, ?_, neg_neg y⟩) (fun y _ => by rw [logGamma_neg, neg_neg])
      · rw [mem_filter] at hy ⊢; exact ⟨mem_univ _, by rw [mul_neg, hy.2, neg_zero]⟩
      · rw [mem_filter] at hy ⊢; exact ⟨mem_univ _, by rw [mul_neg, hy.2, neg_zero]⟩
    have h2 : (2 : ℚ) • S = 0 := by rw [two_smul]; nth_rw 1 [h1]; exact neg_add_cancel S
    exact (eq_zero_or_eq_zero_of_smul_eq_zero h2).resolve_left two_ne_zero
  rw [OddDistribution.sum_fibre _ hm]
  set a := x.val % m with ha
  have ha0 : a ≠ 0 := fun h => hx (by rw [← ZMod.val_eq_zero, hv, h, mul_zero])
  have hlt : ∀ k ∈ range p, a + k * m < N := fun k hk => by
    have h1 : a < m := Nat.mod_lt x.val hm0
    have h2 : (k + 1) * m ≤ p * m := Nat.mul_le_mul_right m (mem_range.mp hk)
    refine lt_of_lt_of_eq ?_ hm.symm
    linarith [add_mul k 1 m]
  set z : ℝ := a / N with hz
  have hz0 : 0 < z := div_pos (Nat.cast_pos.mpr (Nat.pos_of_ne_zero ha0)) hNr0
  have hb : ∀ k ∈ range p, logGamma ((a + k * m : ℕ) : ZMod N)
      = algLog.mkQ (Real.log (Real.Gamma (z + k / p)) - (z + k / p) * Real.log Real.pi) := by
    intro k hk
    have h1 : (((a + k * m : ℕ) : ZMod N)).val = a + k * m := ZMod.val_natCast_of_lt (hlt k hk)
    have h2 : (((a + k * m : ℕ) : ZMod N).val : ℝ) / N = z + k / p := by
      rw [h1, hz, hNr]; push_cast; field_simp
    rw [logGamma, if_neg, h2]
    intro h0
    have := congrArg ZMod.val h0
    rw [h1, ZMod.val_zero] at this; omega
  have h3 : (((p : ZMod N) * x).val : ℝ) / N = p * z := by
    rw [hv, hz]; push_cast; ring
  rw [sum_congr rfl hb, logGamma, if_neg hx, h3, ← map_sum, ← sub_eq_zero, ← map_sub,
    Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
  have hG : ∀ k ∈ range p, Real.Gamma (z + k / p) ≠ 0 := fun k _ =>
    (Real.Gamma_pos_of_pos (by positivity)).ne'
  have hmul : ∏ k ∈ range p, Real.Gamma (z + k / p) = (2 * Real.pi) ^ (((p : ℝ) - 1) / 2)
      * (p : ℝ) ^ ((1 : ℝ) / 2 - p * z) * Real.Gamma (p * z) := by
    have h1 := GammaMultiplication.gauss_multiplication p hp.one_lt.le (z : ℂ)
    rw [← Complex.ofReal_inj]
    push_cast [Complex.ofReal_cpow (by positivity : (0 : ℝ) ≤ 2 * Real.pi),
      Complex.ofReal_cpow hpr.le, ← Complex.Gamma_ofReal]
    exact h1
  have hlog := congrArg Real.log hmul
  rw [Real.log_prod _ _ hG, Real.log_mul (by positivity) (Real.Gamma_pos_of_pos (by positivity)).ne',
    Real.log_mul (by positivity) (by positivity), Real.log_rpow (by positivity), Real.log_rpow hpr,
    Real.log_mul two_ne_zero Real.pi_ne_zero] at hlog
  have hg : (∑ k ∈ range p, (k : ℝ)) = p * (p - 1) / 2 := by
    have := Finset.sum_range_id_mul_two p
    have h2 : ((∑ k ∈ range p, k : ℕ) : ℝ) * 2 = p * ((p - 1 : ℕ) : ℝ) := by exact_mod_cast this
    rw [Nat.cast_sum, Nat.cast_sub hp.one_lt.le, Nat.cast_one] at h2
    linear_combination h2 / 2
  have hfin : ∑ k ∈ range p, (Real.log (Real.Gamma (z + k / p)) - (z + k / p) * Real.log Real.pi)
      - (Real.log (Real.Gamma (p * z)) - p * z * Real.log Real.pi)
      = (((p : ℚ) - 1) / 2 : ℚ) • Real.log 2 + (1 / 2 - p * (a / N) : ℚ) • Real.log p := by
    rw [sum_sub_distrib, hlog, ← sum_mul, sum_add_distrib, sum_const, card_range, ← sum_div, hg,
      Rat.smul_def, Rat.smul_def, nsmul_eq_mul,
      show (p : ℝ) * (p - 1) / 2 / p = (p - 1) / 2 by field_simp, hz]
    push_cast
    ring
  rw [hfin]
  exact add_mem (Submodule.smul_mem _ _ (log_mem_algLog two_pos (by exact_mod_cast isAlgebraic_nat 2)))
    (Submodule.smul_mem _ _ (log_mem_algLog hpr (isAlgebraic_nat p)))

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
