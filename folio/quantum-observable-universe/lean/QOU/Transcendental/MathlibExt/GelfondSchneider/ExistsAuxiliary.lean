import MathlibExt.PowerSumInjective
import QOU.Transcendental.MathlibExt.GelfondSchneider.HouseTerm
import QOU.Transcendental.MathlibExt.GelfondSchneider.SiegelHalf

/-!
# The auxiliary function of the Gelfond–Schneider method

Archimedean step: T1 exists_auxiliary
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

open NumberField ExpGridTerm Finset

/-- **The auxiliary function.** There are integral coefficients of controlled size, so that the derivatives of order below `r` vanish at `0, …, m - 1`
and one of order `r` does not. The size of the latter is controlled too. -/
theorem exists_auxiliary {K : Type*} [Field K] [NumberField K] (α β γ : K) (hβ : ∀ t : ℚ, β ≠ t) :
    ∃ D : ℤ, D ≠ 0 ∧ ∃ E c : ℝ, 1 ≤ E ∧ 1 ≤ c ∧ ∀ {m q n : ℕ}, 0 < m → 0 < n → 0 < q → q * q = 2 * (m * n) →
      ∃ (ξ : Fin q × Fin q → 𝓞 K) (r l₀ : ℕ), n ≤ r ∧ l₀ < m ∧ (∑ i, (ξ i : K) * term α β γ r l₀ i ≠ 0) ∧
        (∀ l < m, ∀ k < r, ∑ i, (ξ i : K) * term α β γ k l i = 0) ∧
        (∀ i, house (ξ i : K) ≤ c * ((q * q : ℝ) * (E ^ (n + 2 * (q * m)) * (q : ℝ) ^ n))) ∧
        IsIntegral ℤ ((D : K) ^ (r + 2 * (q * m)) * ∑ i, (ξ i : K) * term α β γ r l₀ i) ∧
        house ((D : K) ^ (r + 2 * (q * m)) * ∑ i, (ξ i : K) * term α β γ r l₀ i) ≤
          (q * q : ℝ) * (c * ((q * q : ℝ) * (E ^ (n + 2 * (q * m)) * (q : ℝ) ^ n)) * (E ^ (r + 2 * (q * m)) * (q : ℝ) ^ r)) := by
  obtain ⟨D, hD, E, hE, hterm⟩ := exists_term_bound α β γ
  obtain ⟨c, hc, hS⟩ := exists_siegel K
  refine ⟨D, hD, E, c, hE, hc, fun {m q n} hm hn hq hqq => ?_⟩
  have hDK : (D : K) ≠ 0 := Int.cast_ne_zero.2 hD
  have q1 : (1 : ℝ) ≤ q := by exact_mod_cast hq
  have hN : ∀ l < m, q * l ≤ q * m := fun l hl => Nat.mul_le_mul_left q hl.le
  haveI : Nonempty (Fin n × Fin m) := ⟨(⟨0, hn⟩, ⟨0, hm⟩)⟩
  obtain ⟨ξ, h0, h1, h2⟩ := hS (α := Fin n × Fin m) (β := Fin q × Fin q) (by simp only [Fintype.card_prod, Fintype.card_fin]; rw [hqq, mul_comm m n])
    (fun j i => ⟨(D : K) ^ ((j.1 : ℕ) + 2 * (q * m)) * term α β γ j.1 j.2 i, (hterm i j.1 j.2 (q * m) (hN _ j.2.2)).1⟩)
    (A := E ^ (n + 2 * (q * m)) * (q : ℝ) ^ n) (one_le_mul_of_one_le_of_one_le (one_le_pow₀ hE) (one_le_pow₀ q1)) fun j i =>
      ((hterm i j.1 j.2 (q * m) (hN _ j.2.2)).2).trans (mul_le_mul (pow_le_pow_right₀ hE (by have := j.1.2; omega))
        (pow_le_pow_right₀ q1 j.1.2.le) (by positivity) (by positivity))
  have hcard : ((Fintype.card (Fin q × Fin q) : ℕ) : ℝ) = q * q := by simp
  rw [hcard] at h2
  have hz : ∀ k < n, ∀ l < m, ∑ i, (ξ i : K) * term α β γ k l i = 0 := fun k hk l hl => by
    have h3 := congrArg (algebraMap (𝓞 K) K) (h1 (⟨k, hk⟩, ⟨l, hl⟩))
    rw [map_sum, map_zero] at h3
    refine (mul_eq_zero.1 (?_ : (D : K) ^ (k + 2 * (q * m)) * _ = 0)).resolve_left (pow_ne_zero _ hDK)
    rw [mul_sum, ← h3]
    refine sum_congr rfl fun i _ => ?_
    rw [map_mul]
    change _ = ((D : K) ^ (k + 2 * (q * m)) * term α β γ k l i) * (ξ i : K)
    ring
  have hex : ∃ r, ∃ l < m, ∑ i, (ξ i : K) * term α β γ r l i ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    refine h0 (funext fun i => ?_)
    have h4 := MathlibExt.PowerSumInjective.eq_zero_of_sum_pow (c := fun i => (ξ i : K)) (w := fun i : Fin q × Fin q => ((i.1 : ℕ) : K) + ((i.2 : ℕ) : K) * β)
      (fun i j hij => ?_) (fun k => ?_) i
    · exact RingOfIntegers.ext h4
    · refine (isRegular_of_ne_zero (sub_ne_zero.2 fun e => hij ?_)).left
      replace e : ((i.1 : ℕ) : K) + ((i.2 : ℕ) : K) * β = ((j.1 : ℕ) : K) + ((j.2 : ℕ) : K) * β := e
      by_cases h5 : (i.2 : ℕ) = j.2
      · rw [h5] at e
        exact Prod.ext (Fin.ext (Nat.cast_injective (add_right_cancel e))) (Fin.ext h5)
      · have h6 : ((i.2 : ℕ) : K) - ((j.2 : ℕ) : K) ≠ 0 := sub_ne_zero.2 fun e => h5 (Nat.cast_injective e)
        refine absurd ?_ (hβ ((((j.1 : ℕ) : ℚ) - ((i.1 : ℕ) : ℚ)) / (((i.2 : ℕ) : ℚ) - ((j.2 : ℕ) : ℚ))))
        push_cast
        rw [eq_div_iff h6]
        linear_combination e
    · have h5 := hcon k 0 hm
      simpa [term] using h5
  obtain ⟨_dP⟩ : Nonempty (DecidablePred fun r => ∃ l < m, ∑ i, (ξ i : K) * term α β γ r l i ≠ 0) := by
    haveI : ∀ r, Nonempty (Decidable (∃ l < m, ∑ i, (ξ i : K) * term α β γ r l i ≠ 0)) := fun r => by
      by_cases h : ∃ l < m, ∑ i, (ξ i : K) * term α β γ r l i ≠ 0
      exacts [⟨isTrue h⟩, ⟨isFalse h⟩]
    unfold DecidablePred
    infer_instance
  obtain ⟨l₀, hl, hne⟩ := Nat.find_spec hex
  refine ⟨ξ, Nat.find hex, l₀, ?_, hl, hne, fun l hl k hk => ?_, h2, ?_, ?_⟩
  · by_contra hlt
    exact hne (hz _ (not_le.1 hlt) l₀ hl)
  · by_contra h5
    exact Nat.find_min hex hk ⟨l, hl, h5⟩
  · rw [mul_sum]
    refine IsIntegral.sum _ fun i _ => ?_
    rw [mul_left_comm]
    exact (ξ i).2.mul (hterm i _ l₀ (q * m) (hN _ hl)).1
  · rw [mul_sum]
    refine (house_sum_le_sum_house _ _).trans ((sum_le_card_nsmul _ _ _ fun i _ => ?_).trans (le_of_eq (by rw [nsmul_eq_mul, card_univ, hcard])))
    rw [mul_left_comm]
    exact (house_mul_le _ _).trans (mul_le_mul (h2 i) (hterm i _ l₀ (q * m) (hN _ hl)).2 (house_nonneg _) (by positivity))

end MathlibExt.GelfondSchneider
