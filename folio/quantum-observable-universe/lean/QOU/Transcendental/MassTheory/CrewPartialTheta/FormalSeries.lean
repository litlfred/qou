import QOU.Transcendental.MassTheory.CrewPartialTheta.FormalSeries.ConstTermEq

/-!
# Resurgence of partial theta series: the asymptotic series and its Borel transform

A step of `Theorem12`.

Archimedean step: T2 hasGerm_borelFn
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- **The Borel transform of the asymptotic series is the explicit function.** -/
theorem hasGerm_borelFn {b : ℕ} (hN : 0 < N) (hb : 0 < b) (g : ℤ → ℂ) :
    HasGerm (borelSeries (formalSeries N b g)) (borelFn N b g) := by
  have hbc : ∀ n : ℕ, bc (-(5 / 2)) n =
      (2 * n + 3).factorial / (3 * 2 ^ (2 * n + 1) * (n + 1).factorial * n.factorial) := fun n => by
    have h : ∀ n : ℕ, ∏ i ∈ Finset.range n, ((i : ℂ) - ((-(5 / 2) : ℝ) : ℂ)) =
        (2 * n + 3).factorial / (3 * 2 ^ (2 * n + 1) * (n + 1).factorial) := fun n => by
      induction n with
      | zero => norm_num [Nat.factorial]
      | succ n ih =>
        rw [Finset.prod_range_succ, ih, show 2 * (n + 1) + 3 = 2 * n + 3 + 1 + 1 by ring,
          Nat.factorial_succ (2 * n + 3 + 1), Nat.factorial_succ (2 * n + 3),
          Nat.factorial_succ (n + 1)]
        have h1 : ((n + 1).factorial : ℂ) ≠ 0 := by exact_mod_cast (n + 1).factorial_ne_zero
        have h2 : ((n + 1 + 1 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast (n + 1).succ_ne_zero
        push_cast at h2 ⊢
        field_simp
        ring
    rw [bc, h, div_div]
  have hs := step_pos hN hb
  have hsc : (step N b : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  refine ⟨analyticAt_borelFn hN hb g fun l _ _ => by simp, ?_⟩
  have hnear : ∀ᶠ u : ℂ in 𝓝 0, ‖u‖ ≤ ‖(step N b : ℂ)‖ / 2 := by
    have : 0 < ‖(step N b : ℂ)‖ / 2 := by have := norm_pos_iff.2 hsc; positivity
    exact (continuous_norm.tendsto' 0 0 norm_zero).eventually (ge_mem_nhds this)
  refine hnear.mono fun u hu => ?_
  have h1 := hasSum_kerSum (kerCoeff_zero N g) hsc
    (k := bc (-(5 / 2))) (R := fun x => (1 - x) ^ ((-(5 / 2) : ℝ) : ℂ)) (ℓ := 0)
    (fun x hx => (hasSum_bc (-(5 / 2)) hx).congr_fun fun n => by simp) (summable_kerCoeff N g) hu
  rw [borelFn]
  refine h1.congr_fun fun n => ?_
  rw [if_pos (Nat.zero_le _)]
  congr 1
  have h2 : HasSum (fun m : ℕ => kerCoeff N g m / (step N b * m) ^ (n + 1))
      (-(3 * N / (4 * π ^ 2)) / step N b ^ (n + 1) *
          ((-1) ^ (n + 2 + 1) * (2 * π) ^ (2 * (n + 2)) / 2 /
        (2 * (n + 2)).factorial * bernSum N g (2 * (n + 2)))) := by
    rw [← hasSum_squares fun m hm => by simp [kerCoeff, sq, hm]]
    refine ((hasSum_four (show n + 2 ≠ 0 by omega) N g).mul_left _).congr_fun fun l => ?_
    rw [kerCoeff, sq_sq]
    rcases Nat.eq_zero_or_pos l with rfl | hl
    · simp
    have hl' : (l : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
    have hp : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    push_cast
    rw [mul_pow, mul_pow]
    field_simp; ring
  rw [h2.tsum_eq, hbc, borelSeries, formalSeries, PowerSeries.coeff_mk,
    PowerSeries.coeff_mk, show 2 * (n + 1) + 2 = 2 * (n + 2) by ring]
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have hb' : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have hp : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have f1 : ((2 * (n + 2)).factorial : ℂ) = (2 * n + 4) * (2 * n + 3).factorial := by
    rw [show 2 * (n + 2) = 2 * n + 3 + 1 by ring, Nat.factorial_succ]; push_cast; ring
  have f2 : ((2 * n + 3).factorial : ℂ) ≠ 0 := by exact_mod_cast (Nat.factorial_ne_zero _)
  have f3 : ((n + 1).factorial : ℂ) ≠ 0 := by exact_mod_cast (Nat.factorial_ne_zero _)
  have f4 : (n.factorial : ℂ) ≠ 0 := by exact_mod_cast (Nat.factorial_ne_zero _)
  have f5 : (2 * n + 4 : ℂ) ≠ 0 := by exact_mod_cast (Nat.succ_ne_zero (2 * n + 3))
  have f6 : (2 * (n + 1 : ℕ) + 2 : ℂ) = 2 * n + 4 := by push_cast; ring
  rw [f1, f6, step]
  push_cast
  rw [div_pow, mul_pow, mul_pow, ← pow_mul, ← pow_mul]
  field_simp
  ring

end MathlibExt.PartialTheta
