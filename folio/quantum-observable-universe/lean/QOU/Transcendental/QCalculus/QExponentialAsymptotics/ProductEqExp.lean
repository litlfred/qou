import QOU.Transcendental.QCalculus.QExponentialAsymptotics.DoubleSeries
import QCalculus.QExponential
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

/-!
# `QExponentialAsymptotics`, step 4 of 5: `tprod_eq_exp_tsum`

`log (1 + q^{2a+1} x) = -Σ_{n≥1} (-q^{2a+1} x)ⁿ/n`. Summing over `a` first turns the coefficient of
`(-x)ⁿ/n` into `-qⁿ/(1 - q^{2n}) = 1/(qⁿ - q⁻ⁿ)`.

Archimedean step: T3 tprod_eq_exp_tsum
-/

namespace QOU.QCalculus.QExponentialAsymptotics

/-- **The product is the exponential of the `q`-dilogarithm:** for complex `q ≠ 0` with `‖q‖ < 1`
and `‖x‖ ≤ 1`, `Π_{a≥1} (1 + q^{2a-1} x) = exp (L₂(-x; q))`. Here
`L₂(x; q) = Σ_{n≥1} xⁿ/(n (qⁿ - q⁻ⁿ))`, and the term `n = 0` is `0`. Hence
`log Ψ_q(x) = -L₂(-x; q)`. -/
theorem tprod_eq_exp_tsum {q x : ℂ} (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (hx : ‖x‖ ≤ 1) :
    ∏' a : ℕ, (1 + q ^ (2 * a + 1) * x) =
      Complex.exp (∑' n : ℕ, (-x) ^ n / (n * (q ^ n - (q⁻¹) ^ n))) := by
  obtain ⟨z, hz⟩ : ∃ z : ℕ → ℂ, ∀ a, z a = q ^ (2 * a + 1) * -x := ⟨_, fun _ => rfl⟩
  have hr0 : 0 ≤ ‖q‖ := norm_nonneg q
  have hzn : ∀ a, ‖z a‖ ≤ ‖q‖ ^ (2 * a + 1) := fun a => by
    rw [hz, norm_mul, norm_pow, norm_neg]
    exact mul_le_of_le_one_right (by positivity) hx
  have hz1 : ∀ a, ‖z a‖ < 1 := fun a => (hzn a).trans_lt (pow_lt_one₀ hr0 hq (by omega))
  have hz' : ∀ a, 1 + q ^ (2 * a + 1) * x = 1 - z a := fun a => by rw [hz]; ring
  -- the double series
  obtain ⟨F, hF⟩ : ∃ F : ℕ × ℕ → ℂ, ∀ p, F p = z p.1 ^ p.2 / p.2 := ⟨_, fun _ => rfl⟩
  have hFs : Summable F := (summable_pow_div hr0 hq hzn).congr fun p => (hF p).symm
  have hrow : ∀ a, HasSum (fun n => F (a, n)) (-Complex.log (1 - z a)) := fun a => by
    simpa only [hF] using Complex.hasSum_taylorSeries_neg_log (hz1 a)
  have hlogs : Summable fun a => Complex.log (1 - z a) := by
    have := (hFs.hasSum.prod_fiberwise hrow).summable.neg
    simpa using this
  have hcol : ∀ n, ∑' a, F (a, n) = -((-x) ^ n / (n * (q ^ n - (q⁻¹) ^ n))) := by
    intro n
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [hF]
    have hq2 : ‖q ^ (2 * n)‖ < 1 := by
      rw [norm_pow]; exact pow_lt_one₀ hr0 hq (by omega)
    have e : (fun a => F (a, n)) = fun a => (q ^ (2 * n)) ^ a * (q ^ n * (-x) ^ n / n) := by
      funext a
      simp only [hF, hz, mul_pow]
      rw [← pow_mul, ← pow_mul, show (2 * a + 1) * n = 2 * n * a + n by ring, pow_add]
      ring
    rw [e, tsum_mul_right, tsum_geometric_of_norm_lt_one hq2]
    rw [inv_pow, two_mul, pow_add]
    have hu : q ^ n ≠ 0 := pow_ne_zero n hq0
    have hd : 1 - q ^ n * q ^ n ≠ 0 := by
      intro h0
      rw [two_mul, pow_add, ← sub_eq_zero.mp h0, norm_one] at hq2
      exact lt_irrefl _ hq2
    have hd' : q ^ n - (q ^ n)⁻¹ ≠ 0 := by
      intro h0
      exact hd (by linear_combination (-(q ^ n)) * h0 - mul_inv_cancel₀ hu)
    have key := QCalculus.QExponential.coeff_identity (mul_inv_cancel₀ hu) (mul_inv_cancel₀ hd)
      (mul_inv_cancel₀ hd')
    calc (1 - q ^ n * q ^ n)⁻¹ * (q ^ n * (-x) ^ n / n)
        = ((1 - q ^ n * q ^ n)⁻¹ * q ^ n) * ((-x) ^ n / n) := by ring
      _ = _ := by rw [key, div_mul_eq_div_div, div_eq_mul_inv ((-x) ^ n / (n : ℂ))]; ring
  have hsum : ∑' a, Complex.log (1 - z a) =
      ∑' n : ℕ, (-x) ^ n / (n * (q ^ n - (q⁻¹) ^ n)) := by
    have h1 : ∑' a, -Complex.log (1 - z a) = ∑' a, ∑' n, F (a, n) :=
      tsum_congr fun a => (hrow a).tsum_eq.symm
    have h2 : ∑' a, ∑' n, F (a, n) = ∑' n, ∑' a, F (a, n) :=
      (Summable.tsum_comm' (f := fun a n => F (a, n)) hFs (fun a => (hrow a).summable)
        fun n => hFs.comp_injective (Prod.mk_left_injective n)).symm
    rw [tsum_neg, h2, tsum_congr hcol, tsum_neg, neg_inj] at h1
    exact h1
  have hne : ∀ a, 1 - z a ≠ 0 := by
    intro a h0
    have := hz1 a
    rw [← sub_eq_zero.mp h0] at this
    simp at this
  rw [tprod_congr hz', ← Complex.cexp_tsum_eq_tprod hne hlogs, hsum]

end QOU.QCalculus.QExponentialAsymptotics
