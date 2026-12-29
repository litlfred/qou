import QOU.Transcendental.MathlibExt.PowerStateIntegral.LambertDefs
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The two forms of the Eisenstein series of weight two

One step of `PowerStateIntegral.lean`.

Sum `n q^{nk}` over both indices in the two orders.

Archimedean step: T3 lambert_swap
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- `∑ n qⁿ/(1 − qⁿ) = ∑ qʲ/(1 − qʲ)²`. -/
theorem lambert_swap {q : ℂ} (hq : ‖q‖ < 1) :
    HasSum (fun n : ℕ => (n + 1 : ℂ) * (q ^ (n + 1) / (1 - q ^ (n + 1)))) (lamTwoInf q) := by
  have q0 := norm_nonneg q
  have lt : ∀ j : ℕ, ‖q ^ (j + 1)‖ < 1 := fun j => by
    rw [norm_pow]; exact pow_lt_one₀ q0 hq j.succ_ne_zero
  have nz : ∀ j : ℕ, 1 - q ^ (j + 1) ≠ 0 := fun j h => by
    have h1 := lt j
    rw [← sub_eq_zero.1 h, norm_one] at h1
    exact lt_irrefl _ h1
  let F : ℕ × ℕ → ℂ := fun p => (p.1 + 1 : ℂ) * q ^ ((p.1 + 1) * (p.2 + 1))
  have sF : Summable F := by
    have s1 : Summable fun n : ℕ => ((n : ℝ) + 1) * ‖q‖ ^ n := by
      have a := summable_pow_mul_geometric_of_norm_lt_one 1 (by simpa using hq : ‖(‖q‖ : ℝ)‖ < 1)
      simpa [add_mul] using a.add (summable_geometric_of_lt_one q0 hq)
    refine (s1.mul_of_nonneg (summable_geometric_of_lt_one q0 hq) (fun n => by positivity)
      fun k => by positivity).of_norm_bounded fun p => ?_
    have n1 : ‖(p.1 + 1 : ℂ)‖ = p.1 + 1 := by
      have : (p.1 + 1 : ℂ) = ((p.1 + 1 : ℕ) : ℂ) := by push_cast; ring
      rw [this, Complex.norm_natCast]; push_cast; ring
    rw [norm_mul, norm_pow, n1, mul_assoc, ← pow_add]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one q0 hq.le (by nlinarith)) (by positivity)
  have r1 : ∀ n : ℕ, HasSum (fun k : ℕ => F (n, k)) ((n + 1 : ℂ) * (q ^ (n + 1) / (1 - q ^ (n + 1)))) := fun n => by
    have h := ((hasSum_geometric_of_norm_lt_one (lt n)).mul_left (q ^ (n + 1))).mul_left (n + 1 : ℂ)
    refine (h.congr_fun fun k => ?_)
    simp only [F]
    rw [← pow_mul, ← pow_add]; congr 2; ring
  have r2 : ∀ k : ℕ, HasSum (fun n : ℕ => F (n, k)) (q ^ (k + 1) / (1 - q ^ (k + 1)) ^ 2) := fun k => by
    have h0 := hasSum_coe_mul_geometric_of_norm_lt_one (lt k)
    have h := (hasSum_nat_add_iff' (f := fun n : ℕ => (n : ℂ) * (q ^ (k + 1)) ^ n) 1).2 h0
    simp only [Finset.range_one, Finset.sum_singleton, Nat.cast_zero, zero_mul, sub_zero] at h
    refine (h.congr_fun fun n => ?_)
    simp only [F]
    rw [← pow_mul]; push_cast; congr 2; ring
  have t := sF.hasSum.prod_fiberwise r1
  have t' := ((Equiv.prodComm ℕ ℕ).hasSum_iff.2 sF.hasSum).prod_fiberwise r2
  rwa [← t'.tsum_eq] at t

end Complex.Faddeev
