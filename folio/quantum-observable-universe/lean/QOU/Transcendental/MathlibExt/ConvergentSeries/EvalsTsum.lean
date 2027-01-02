import QOU.Transcendental.MathlibExt.ConvergentSeries.Evals
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.Normed.Group.InfiniteSum

/-!
# The value of an infinite sum of power series

Archimedean step: T3 evals_tsum
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries

/-- If the bounds of the terms are summable, an infinite sum of power series is evaluated term by term. -/
theorem evals_tsum {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (hκ : ‖κ‖ ≤ ρ) {t : ℕ → ℂ⟦X⟧} {M : ℕ → ℝ} {v : ℕ → ℂ} {p : ℂ⟦X⟧}
    (h : ∀ n, Evals ρ κ (t n) (M n) (v n)) (hM : Summable M) (hp : ∀ i, HasSum (fun n => coeff i (t n)) (coeff i p)) :
    Evals ρ κ p (∑' n, M n) (∑' n, v n) := by
  have h1 := fun n => (h n).1
  choose S hS hs using h1
  have S0 : ∀ n, 0 ≤ S n := fun n => (hs n).nonneg fun i => by positivity
  have sS : Summable S := hM.of_nonneg_of_le S0 hS
  have sF : Summable fun x : ℕ × ℕ => ‖coeff x.2 (t x.1)‖ * ρ ^ x.2 := by
    refine (summable_prod_of_nonneg fun x => by positivity).2 ⟨fun n => (hs n).summable, ?_⟩
    exact sS.congr fun n => (hs n).tsum_eq.symm
  have hF := sF.hasSum
  have tF : ∑' x : ℕ × ℕ, ‖coeff x.2 (t x.1)‖ * ρ ^ x.2 = ∑' n, S n :=
    (hF.prod_fiberwise hs).tsum_eq.symm
  rw [tF] at hF
  have hF' := (Equiv.prodComm ℕ ℕ).hasSum_iff.2 hF
  have fib := hF'.summable.prod_factor
  have col : HasSum (fun i => ∑' n, ‖coeff i (t n)‖ * ρ ^ i) (∑' n, S n) :=
    hF'.prod_fiberwise fun i => (fib i).hasSum
  have le : ∀ i, ‖coeff i p‖ * ρ ^ i ≤ ∑' n, ‖coeff i (t n)‖ * ρ ^ i := fun i => by
    have := ((hp i).mul_right ((ρ : ℂ) ^ i))
    have e : ‖coeff i p‖ * ρ ^ i = ‖coeff i p * (ρ : ℂ) ^ i‖ := by
      rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hρ]
    rw [e]
    refine this.norm_le_of_bounded (fib i).hasSum fun n => ?_
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hρ]; rfl
  have s := col.summable.of_nonneg_of_le (fun i => by positivity) le
  refine ⟨⟨_, (hasSum_le le s.hasSum col).trans (sS.tsum_le_tsum hS hM), s.hasSum⟩, ?_⟩
  have sG : Summable fun x : ℕ × ℕ => coeff x.2 (t x.1) * κ ^ x.2 := by
    refine sF.of_norm_bounded fun x => ?_
    rw [norm_mul, norm_pow]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) hκ _) (norm_nonneg _)
  have hG := sG.hasSum
  rw [← (hG.prod_fiberwise fun n => (h n).2).tsum_eq] at hG
  exact ((Equiv.prodComm ℕ ℕ).hasSum_iff.2 hG).prod_fiberwise fun i => (hp i).mul_right (κ ^ i)

end ConvergentSeries
