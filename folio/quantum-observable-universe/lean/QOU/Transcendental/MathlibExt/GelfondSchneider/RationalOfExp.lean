import MathlibExt.PowerGrowth
import QOU.Transcendental.MathlibExt.GelfondSchneider.ExistsAuxiliary
import QOU.Transcendental.MathlibExt.GelfondSchneider.NormExpSumLe
import QOU.Transcendental.MathlibExt.GelfondSchneider.OneLeNormMulHouse

/-!
# The Gelfond–Schneider theorem in a number field

Archimedean step: T1 exists_rat_of_exp
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

open NumberField ExpGridTerm Finset Module

/-- If `exp L`, `β` and `exp (β L)` all lie in a number field and `L ≠ 0`, then `β` is rational. -/
theorem exists_rat_of_exp {K : Type*} [Field K] [NumberField K] (σ : K →+* ℂ) {α β γ : K} {L : ℂ} (hL : L ≠ 0) (hα : Complex.exp L = σ α)
    (hγ : Complex.exp (σ β * L) = σ γ) : ∃ t : ℚ, β = t := by
  by_contra hβ
  push_neg at hβ
  obtain ⟨D, hD, E, c, hE, hc, haux⟩ := exists_auxiliary α β γ hβ
  let h := finrank ℚ K - 1
  let m := 2 * (2 * (h + 1) + 1)
  have hm : 0 < m := by simp only [m]; omega
  let W : ℝ := (1 + ‖σ β‖) * ‖L‖
  have hW : 0 ≤ W := by positivity
  have hL0 : 0 < ‖L‖ := norm_pos_iff.2 hL
  obtain ⟨s, hs⟩ := exists_nat_gt (PowerGrowth.bound h m |(D : ℝ)| E c (Real.exp (W * (2 * m + 1))) / ‖L‖)
  let t := s + 1
  have ht : 0 < t := Nat.succ_pos s
  obtain ⟨q, hqdef⟩ : ∃ q, q = 2 * m * t := ⟨_, rfl⟩
  obtain ⟨n, hndef⟩ : ∃ n, n = q * t := ⟨_, rfl⟩
  have hq : 0 < q := by rw [hqdef]; positivity
  have hn : 0 < n := by rw [hndef]; positivity
  have hqn : q ≤ n := by rw [hndef]; exact Nat.le_mul_of_pos_right _ ht
  have hqq : q * q = 2 * (m * n) := by rw [hndef]; nth_rewrite 2 [hqdef]; ring
  obtain ⟨ξ, r, l₀, hnr, hl, hne, hz, hX, hint, hA⟩ := haux hm hn hq hqq
  set X := c * ((q * q : ℝ) * (E ^ (n + 2 * (q * m)) * (q : ℝ) ^ n)) with hXdef
  have hX0 : 0 ≤ X := by positivity
  let w : Fin q × Fin q → ℂ := fun i => (((i.1 : ℕ) : ℂ) + ((i.2 : ℕ) : ℂ) * σ β) * L
  -- the derivatives in terms of the number field
  have hval : ∀ k l : ℕ, ∑ i, σ (ξ i : K) * w i ^ k * Complex.exp (w i * (l : ℕ)) = L ^ k * σ (∑ i, (ξ i : K) * term α β γ k l i) := fun k l => by
    rw [map_sum, mul_sum]
    refine sum_congr rfl fun i _ => ?_
    have h1 : Complex.exp (w i * (l : ℕ)) = σ α ^ ((i.1 : ℕ) * l) * σ γ ^ ((i.2 : ℕ) * l) := by
      rw [← hα, ← hγ, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul, ← Complex.exp_add]
      congr 1
      simp only [w]
      push_cast
      ring
    rw [h1, map_mul, map_term, term]
    simp only [w]
    rw [mul_pow]
    ring
  have key := norm_expSum_le (c := fun i => σ (ξ i : K)) (w := w) (X := X) (W := W) (q := q) (r := r) (m := m) hq (hqn.trans hnr) hW hX0
    (fun i => (norm_le_pi_norm (canonicalEmbedding K (ξ i : K)) σ).trans (hX i)) (fun i => by
      have e1 : ((i.1 : ℕ) : ℝ) ≤ q := by exact_mod_cast i.1.2.le
      have e2 : ((i.2 : ℕ) : ℝ) ≤ q := by exact_mod_cast i.2.2.le
      simp only [w, W]
      rw [norm_mul, ← mul_assoc]
      refine mul_le_mul_of_nonneg_right ((norm_add_le _ _).trans ?_) (norm_nonneg _)
      rw [norm_mul, Complex.norm_natCast, Complex.norm_natCast, mul_add, mul_one]
      exact add_le_add e1 (mul_le_mul_of_nonneg_right e2 (norm_nonneg _)))
    (fun l hl k hk => by rw [hval, hz l hl k hk, map_zero, mul_zero]) hl
  rw [hval, norm_mul, norm_pow] at key
  have low := one_le_norm_mul_house σ hint (mul_ne_zero (pow_ne_zero _ (Int.cast_ne_zero.2 hD)) hne) hA
  rw [map_mul, map_pow, map_intCast, norm_mul, norm_pow, Complex.norm_intCast] at low
  have hcard : ((Fintype.card (Fin q × Fin q) : ℕ) : ℝ) = q * q := by simp
  have hexp : Real.exp (W * (2 * m + 1) * r) = Real.exp (W * (2 * m + 1)) ^ r := by rw [← Real.exp_nat_mul, mul_comm]
  rw [hcard, hexp] at key
  have hfac : (r.factorial : ℝ) ≤ (r : ℝ) ^ r := by exact_mod_cast r.factorial_le_pow
  have fin := PowerGrowth.mul_le_bound (h := h) (m := m) (q := q) (n := n) (r := r) (d := |(D : ℝ)|) (E := E) (c := c)
    (w := Real.exp (W * (2 * m + 1))) (y := ‖L‖) rfl (by exact_mod_cast Int.one_le_abs hD) hE hc (Real.one_le_exp (by positivity)) hq
    hqq hqn hnr (by
      set A := (q * q : ℝ) * (X * (E ^ (r + 2 * (q * m)) * (q : ℝ) ^ r)) with hAdef
      have hA0 : 0 ≤ A := by positivity
      set e := ‖σ (∑ i, (ξ i : K) * term α β γ r l₀ i)‖
      have hq0 : (0 : ℝ) < (q : ℝ) ^ (r * m) := by positivity
      rw [← div_le_iff₀' hq0, mul_div_assoc, ← div_pow]
      calc ‖L‖ ^ r * ((r : ℝ) / q) ^ (r * m) ≤ ‖L‖ ^ r * ((r : ℝ) / q) ^ (r * m) * (|(D : ℝ)| ^ (r + 2 * (q * m)) * e * A ^ h) :=
            le_mul_of_one_le_right (by positivity) low
        _ = |(D : ℝ)| ^ (r + 2 * (q * m)) * (‖L‖ ^ r * e * ((r : ℝ) / q) ^ (r * m)) * A ^ h := by ring
        _ ≤ _ := by
          refine mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (key.trans ?_) (by positivity)) (by positivity)
          exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hfac (by positivity)) (by positivity))
  rw [div_lt_iff₀ hL0] at hs
  have hsr : (s : ℝ) ≤ r := by
    have h1 : s ≤ r := ((Nat.le_succ s).trans (Nat.le_mul_of_pos_left t hq)).trans (hndef.symm.le.trans hnr)
    exact_mod_cast h1
  nlinarith [mul_le_mul_of_nonneg_right hsr hL0.le]

end MathlibExt.GelfondSchneider
