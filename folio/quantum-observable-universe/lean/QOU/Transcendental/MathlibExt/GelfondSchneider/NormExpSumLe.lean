import QOU.Transcendental.MathlibExt.GelfondSchneider.IteratedDerivExpSum
import QOU.Transcendental.MathlibExt.GelfondSchneider.NormIteratedDerivLe

/-!
# The first nonzero derivative of an exponential sum with many zeros

Archimedean step: T1 norm_expSum_le
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

open Finset

/-- An exponential sum whose derivatives of order below `r` vanish at `0, …, m - 1` has a small `r`-th derivative there. -/
theorem norm_expSum_le {ι : Type*} [Fintype ι] {c w : ι → ℂ} {X W : ℝ} {q r m : ℕ} (hq : 0 < q) (hr : q ≤ r) (hW : 0 ≤ W) (hX : 0 ≤ X)
    (hc : ∀ i, ‖c i‖ ≤ X) (hw : ∀ i, ‖w i‖ ≤ q * W) (h : ∀ l < m, ∀ k < r, ∑ i, c i * w i ^ k * Complex.exp (w i * (l : ℕ)) = 0)
    {l₀ : ℕ} (hl : l₀ < m) : ‖∑ i, c i * w i ^ r * Complex.exp (w i * (l₀ : ℕ))‖ * ((r : ℝ) / q) ^ (r * m) ≤
      r.factorial * (m : ℝ) ^ (r * m) * (Fintype.card ι * (X * Real.exp (W * (2 * m + 1) * r))) := by
  let f : ℂ → ℂ := fun z => ∑ i, c i * Complex.exp (w i * z)
  have hf : Differentiable ℂ f := by fun_prop
  let S : Finset ℂ := (range m).image fun l : ℕ => (l : ℂ)
  have hS : #S = m := by rw [card_image_of_injective _ Nat.cast_injective, card_range]
  have q0 : (0 : ℝ) < q := by exact_mod_cast hq
  have hm : (1 : ℝ) ≤ m := by exact_mod_cast (Nat.zero_le _).trans_lt hl
  let T : ℝ := r / q
  have hT : 1 ≤ T := (one_le_div₀ q0).2 (by exact_mod_cast hr)
  have hdist : ∀ b ∈ S, ‖(l₀ : ℂ) - b‖ ≤ m := fun b hb => by
    obtain ⟨l, hl', rfl⟩ := mem_image.1 hb
    have h1 : (l : ℝ) ≤ m := by exact_mod_cast (mem_range.1 hl').le
    have h2 : (l₀ : ℝ) ≤ m := by exact_mod_cast hl.le
    rw [show (l₀ : ℂ) - l = ((l₀ - l : ℝ) : ℂ) by push_cast; ring, Complex.norm_real, Real.norm_eq_abs, abs_le]
    constructor <;> linarith [Nat.cast_nonneg (α := ℝ) l, Nat.cast_nonneg (α := ℝ) l₀]
  have key := norm_iteratedDeriv_le hf (S := S) (r := r) (fun a ha k hk => by
      obtain ⟨l, hl', rfl⟩ := mem_image.1 ha
      rw [iteratedDeriv_expSum]; exact h l (mem_range.1 hl') k hk) (a := l₀) (mem_image_of_mem _ (mem_range.2 hl)) (ρ := m + T) (T := T)
    (B := Fintype.card ι * (X * Real.exp (W * (2 * m + 1) * r))) (by linarith) (by linarith) (fun z hz b hb => by
      have h1 := norm_sub_norm_le (z - l₀) (b - l₀)
      rw [show z - l₀ - (b - l₀) = z - b by ring, hz, norm_sub_rev b] at h1
      linarith [hdist b hb]) fun z hz => by
      have hz' : ‖z‖ ≤ (2 * m + 1) * T := by
        have h1 := norm_add_le (z - l₀) l₀
        rw [sub_add_cancel, hz, Complex.norm_natCast] at h1
        have h2 : (l₀ : ℝ) ≤ m := by exact_mod_cast hl.le
        nlinarith
      refine (norm_sum_le _ _).trans ?_
      rw [← nsmul_eq_mul, ← card_univ]
      refine sum_le_card_nsmul _ _ _ fun i _ => ?_
      rw [norm_mul]
      refine mul_le_mul (hc i) ?_ (norm_nonneg _) ((norm_nonneg _).trans (hc i))
      refine (Complex.norm_exp_le_exp_norm _).trans (Real.exp_le_exp.2 ?_)
      rw [norm_mul]
      refine (mul_le_mul (hw i) hz' (norm_nonneg _) (by positivity)).trans (le_of_eq ?_)
      simp only [T]
      field_simp
  rw [iteratedDeriv_expSum, hS] at key
  refine key.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left ?_ (by positivity)) ?_)
  · calc ∏ b ∈ S.erase l₀, ‖(l₀ : ℂ) - b‖ ^ r ≤ ∏ _b ∈ S.erase (l₀ : ℂ), (m : ℝ) ^ r :=
          prod_le_prod₀ (fun _ _ => by positivity) fun b hb => pow_le_pow_left₀ (norm_nonneg _) (hdist b (mem_of_mem_erase hb)) r
      _ = (m : ℝ) ^ (r * #(S.erase (l₀ : ℂ))) := by rw [prod_const, pow_mul]
      _ ≤ _ := pow_le_pow_right₀ hm (Nat.mul_le_mul_left r ((card_erase_le).trans hS.le))
  · positivity

end MathlibExt.GelfondSchneider
