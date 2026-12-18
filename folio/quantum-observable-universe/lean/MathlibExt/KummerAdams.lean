import MathlibExt.KummerLevels

/-!
# Kummer's congruences in full, and Adams' theorem

`MathlibExt.KummerLevels` proves Kummer's congruence at every level `p^e` when `p ∤ k, k'`.
The obstacle in the classes `p ∣ k` is the division by `k` at the end of Voronoi's argument.
This file removes it by running Voronoi's congruence one level deeper: modulo `p^E` with
`E ≥ e + v_p(k)`, dividing by `k` costs only `p^{v_p(k)}` and leaves a congruence mod `p^e`
(`padicNorm_voronoi_div_le`):

`(c^k − 1) · (1 − p^{k−1}) B_k / k ≡ c^{k−1} W_E(k)  (mod p^e)`.

The right side still depends on `k` only modulo `φ(p^e)`, because each `a^{k−1}` and `c^{k−1}` is
reduced mod `p^e` by Euler's theorem, whatever the level `E` of the sum.

* `padicNorm_X_le_one`, `padicNorm_bernoulli_div_le_one`: **Adams' theorem.** For
  `(p − 1) ∤ K`, `B_K / K` is `p`-integral (case `e = 0` of the congruence above).
* `padicNorm_zetaReg_sub_le_pow'`: the congruence at level `p^e` with no hypothesis `p ∤ k`.
* `kummerCongruence p : KummerCongruence p` for every prime `p`. **The named Prop of
  `MathlibExt.KummerCongruence` is now a theorem.**

Reference: L. C. Washington, *Introduction to Cyclotomic Fields*, 2nd ed., GTM 83, Cor. 5.14
and Prop. 15.2 (Adams); J. C. Adams, *On some properties of Bernoulli's numbers*, Proc. LMS
(1878).

Sorry-free, axiom-free.
-/

namespace KummerAdams

open Finset VonStaudt Kummer KummerLevels

variable {p : ℕ} [hp : Fact p.Prime]

/-- The Euler-corrected value `X_K = (1 − p^{K−1}) B_K / K`, so `zetaReg p K = −X_K`. -/
def X (p K : ℕ) : ℚ := (1 - (p : ℚ) ^ (K - 1)) * bernoulli K / K

omit hp in
lemma zetaReg_eq_neg_X (K : ℕ) : zetaReg p K = -X p K := by
  unfold zetaReg X; ring

lemma padicNorm_nat_pow_mul (v m : ℕ) (hm : ¬ p ∣ m) :
    padicNorm p ((p ^ v * m : ℕ) : ℚ) = ((p : ℚ)⁻¹) ^ v := by
  push_cast
  rw [padicNorm.mul, padicNorm_p_pow, (padicNorm.nat_eq_one_iff m).2 hm, mul_one]

/-- **Voronoi's congruence divided by `K`, at a deeper level.** Write `K = p^v m` with `p ∤ m`.
Working modulo `p^E` with `E ≥ e + v` and then dividing by `K` loses only `p^v`:
`(c^K − 1) X_K ≡ c^{K−1} W_E(K) (mod p^e)`. -/
theorem padicNorm_voronoi_div_le (hp5 : 5 ≤ p) (e E v m : ℕ) (hE : e + v ≤ E) (hE1 : 1 ≤ E)
    (c : ℕ) (hc : ¬ p ∣ c) (hm : ¬ p ∣ m) (hK2 : 2 ≤ p ^ v * m) (hKe : Even (p ^ v * m))
    (hK : ¬ (p - 1) ∣ p ^ v * m) :
    padicNorm p (((c : ℚ) ^ (p ^ v * m) - 1) * X p (p ^ v * m) -
      (c : ℚ) ^ (p ^ v * m - 1) * (W p E c (p ^ v * m) : ℚ)) ≤ ((p : ℚ)⁻¹) ^ e := by
  set K := p ^ v * m with hKdef
  have h := padicNorm_voronoi_le hp5 E hE1 c hc K hK2 hKe hK
  have hK0 : (K : ℚ) ≠ 0 := by exact_mod_cast (by omega : K ≠ 0)
  have hnK : padicNorm p (K : ℚ) = ((p : ℚ)⁻¹) ^ v := padicNorm_nat_pow_mul v m hm
  have hid : ((c : ℚ) ^ K - 1) * X p K - (c : ℚ) ^ (K - 1) * (W p E c K : ℚ) =
      (((c : ℚ) ^ K - 1) * ((1 - (p : ℚ) ^ (K - 1)) * bernoulli K) -
        (K : ℚ) * (c : ℚ) ^ (K - 1) * (W p E c K : ℚ)) / K := by
    unfold X
    simp only [div_eq_mul_inv]
    linear_combination ((c : ℚ) ^ (K - 1) * (W p E c K : ℚ)) * mul_inv_cancel₀ hK0
  rw [hid, padicNorm.div, hnK, div_le_iff₀ (pow_pos inv_pos' v), ← pow_add]
  exact h.trans (pow_le_pow_of_le_one inv_nonneg' inv_le_one' hE)

/-- **Adams' theorem.** For a prime `p`, even `K ≥ 2` with `(p − 1) ∤ K`, the value
`(1 − p^{K−1}) B_K / K` is `p`-integral: every power of `p` dividing `K` also divides the
numerator of `B_K`. -/
theorem padicNorm_X_le_one (K : ℕ) (hK2 : 2 ≤ K) (hKe : Even K) (hK : ¬ (p - 1) ∣ K) :
    padicNorm p (X p K) ≤ 1 := by
  have hp2 := hp.out.two_le
  rcases Nat.lt_or_ge p 5 with hp5 | hp5
  · exfalso
    have : p - 1 ∣ 2 := by
      interval_cases p
      · exact one_dvd _
      · exact dvd_refl _
      · exact absurd hp.out (by decide)
    exact hK (this.trans (even_iff_two_dvd.1 hKe))
  obtain ⟨v, m, hm, hKm⟩ := Nat.exists_eq_pow_mul_and_not_dvd (by omega : K ≠ 0) p
    (by omega)
  obtain ⟨c, -, hc0, hck⟩ := exists_pow_ne_one (p := p) K hK
  have hc : ¬ p ∣ c := by rwa [Ne, ZMod.natCast_eq_zero_iff] at hc0
  subst hKm
  have h := padicNorm_voronoi_div_le hp5 0 (v + 1) v m (by omega) (by omega) c hc hm hK2 hKe hK
  rw [pow_zero] at h
  have hW : padicNorm p ((c : ℚ) ^ (p ^ v * m - 1) * (W p (v + 1) c (p ^ v * m) : ℚ)) ≤ 1 := by
    have := padicNorm.of_int (p := p) ((c : ℤ) ^ (p ^ v * m - 1) * (W p (v + 1) c (p ^ v * m) : ℤ))
    push_cast at this; exact this
  have hu : padicNorm p ((c : ℚ) ^ (p ^ v * m) - 1) = 1 := by
    have := (padicNorm.int_eq_one_iff (p := p) ((c : ℤ) ^ (p ^ v * m) - 1)).2 (fun h => by
      have h' := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).2 h
      push_cast at h'
      exact hck (sub_eq_zero.1 h'))
    push_cast at this; exact this
  have hsum : ((c : ℚ) ^ (p ^ v * m) - 1) * X p (p ^ v * m) =
      (((c : ℚ) ^ (p ^ v * m) - 1) * X p (p ^ v * m) -
        (c : ℚ) ^ (p ^ v * m - 1) * (W p (v + 1) c (p ^ v * m) : ℚ)) +
      (c : ℚ) ^ (p ^ v * m - 1) * (W p (v + 1) c (p ^ v * m) : ℚ) := by ring
  have := padicNorm.nonarchimedean (p := p) (q := ((c : ℚ) ^ (p ^ v * m) - 1) * X p (p ^ v * m) -
        (c : ℚ) ^ (p ^ v * m - 1) * (W p (v + 1) c (p ^ v * m) : ℚ))
      (r := (c : ℚ) ^ (p ^ v * m - 1) * (W p (v + 1) c (p ^ v * m) : ℚ))
  rw [← hsum, padicNorm.mul, hu, one_mul] at this
  exact this.trans (max_le h hW)

/-- Adams' theorem in its classical form: `B_K / K` is `p`-integral when `(p − 1) ∤ K`. -/
theorem padicNorm_bernoulli_div_le_one (K : ℕ) (hK2 : 2 ≤ K) (hKe : Even K)
    (hK : ¬ (p - 1) ∣ K) : padicNorm p (bernoulli K / K) ≤ 1 := by
  have hX := padicNorm_X_le_one (p := p) K hK2 hKe hK
  have hu : padicNorm p (1 - (p : ℚ) ^ (K - 1)) = 1 := by
    have := (padicNorm.int_eq_one_iff (p := p) (1 - (p : ℤ) ^ (K - 1))).2 (fun h => by
      have h2 : (p : ℤ) ∣ (p : ℤ) ^ (K - 1) := dvd_pow_self _ (by omega)
      have h3 : (p : ℤ) ∣ 1 := by simpa using dvd_add h h2
      exact hp.out.not_dvd_one (by exact_mod_cast h3))
    push_cast at this; exact this
  have : X p K = (1 - (p : ℚ) ^ (K - 1)) * (bernoulli K / K) := by unfold X; ring
  rwa [this, padicNorm.mul, hu, one_mul] at hX

theorem padicNorm_voronoi_div_le' (hp5 : 5 ≤ p) (e E v m K : ℕ) (hKm : K = p ^ v * m)
    (hE : e + v ≤ E) (hE1 : 1 ≤ E) (c : ℕ) (hc : ¬ p ∣ c) (hm : ¬ p ∣ m) (hK2 : 2 ≤ K)
    (hKe : Even K) (hK : ¬ (p - 1) ∣ K) :
    padicNorm p (((c : ℚ) ^ K - 1) * X p K - (c : ℚ) ^ (K - 1) * (W p E c K : ℚ)) ≤
      ((p : ℚ)⁻¹) ^ e := by
  subst hKm
  exact padicNorm_voronoi_div_le hp5 e E v m hE hE1 c hc hm hK2 hKe hK

/-- **Kummer's congruence at level `p^e`, all classes.** For a prime `p ≥ 5`, `e ≥ 1`, even
`k ≥ 2` with `(p − 1) ∤ k`, and `k' = k + t φ(p^e)`: `‖ζ*(1−k) − ζ*(1−k')‖_p ≤ p^{−e}`.
No hypothesis `p ∤ k`: Voronoi's congruence is run modulo `p^{e + v_p(k) + v_p(k')}`. -/
theorem padicNorm_zetaReg_sub_le_pow' (hp5 : 5 ≤ p) (e : ℕ) (he : 1 ≤ e) (k t : ℕ)
    (hk2 : 2 ≤ k) (hke : Even k) (hk : ¬ (p - 1) ∣ k) :
    padicNorm p (zetaReg p k - zetaReg p (k + t * Nat.totient (p ^ e))) ≤ ((p : ℚ)⁻¹) ^ e := by
  set φ := Nat.totient (p ^ e) with hφ
  have hφv : φ = p ^ (e - 1) * (p - 1) := Nat.totient_prime_pow hp.out (by omega)
  have hdφ : (p - 1) ∣ φ := hφv ▸ dvd_mul_left _ _
  have hpe : Even (p - 1) := by
    rcases hp.out.eq_two_or_odd' with h | h
    · omega
    · exact h.tsub_odd odd_one
  have hφe : Even φ := hφv ▸ hpe.mul_left _
  set k' := k + t * φ with hk'
  have hk'd : ¬ (p - 1) ∣ k' := fun h => hk ((Nat.dvd_add_left (dvd_mul_of_dvd_right hdφ t)).1 h)
  have hk'e : Even k' := hke.add (hφe.mul_left t)
  have hk'2 : 2 ≤ k' := by omega
  obtain ⟨v, m, hm, hkm⟩ := Nat.exists_eq_pow_mul_and_not_dvd (by omega : k ≠ 0) p
    (by omega)
  obtain ⟨v', m', hm', hkm'⟩ := Nat.exists_eq_pow_mul_and_not_dvd (by omega : k' ≠ 0) p
    (by omega)
  set E := e + v + v' with hE
  obtain ⟨c, -, hc0, hck⟩ := exists_pow_ne_one (p := p) k hk
  have hc : ¬ p ∣ c := by rwa [Ne, ZMod.natCast_eq_zero_iff] at hc0
  have h1 := padicNorm_voronoi_div_le' hp5 e E v m k hkm (by omega) (by omega) c hc hm hk2 hke hk
  have h1' := padicNorm_voronoi_div_le' hp5 e E v' m' k' hkm' (by omega) (by omega) c hc hm'
    hk'2 hk'e hk'd
  clear_value E
  have hcK : padicNorm p ((c : ℚ) ^ k' - (c : ℚ) ^ k) ≤ ((p : ℚ)⁻¹) ^ e := by
    have := padicNorm_int_le_of_zmod (p := p) e ((c : ℤ) ^ k' - (c : ℤ) ^ k) (by
      push_cast
      rw [hk', pow_add, pow_mul', zmod_pow_totient e c hc, one_pow, mul_one, sub_self])
    push_cast at this; exact this
  have hW : padicNorm p ((c : ℚ) ^ (k - 1) * (W p E c k : ℚ) -
      (c : ℚ) ^ (k' - 1) * (W p E c k' : ℚ)) ≤ ((p : ℚ)⁻¹) ^ e := by
    have hk'1 : k' - 1 = (k - 1) + t * φ := by omega
    have := padicNorm_int_le_of_zmod (p := p) e
      ((c : ℤ) ^ (k - 1) * (W p E c k : ℤ) - (c : ℤ) ^ (k' - 1) * (W p E c k' : ℤ)) (by
      simp only [W, hk'1, Int.cast_sub, Int.cast_mul, Int.cast_pow, Int.cast_natCast,
        Nat.cast_sum, Nat.cast_mul, Nat.cast_pow, Int.cast_sum]
      rw [pow_add, pow_mul', zmod_pow_totient e c hc, one_pow, mul_one, sub_eq_zero]
      congr 1
      refine sum_congr rfl fun a ha => ?_
      have ha' : ¬ p ∣ a := (mem_filter.1 ha).2
      rw [pow_add, pow_mul', zmod_pow_totient e a ha', one_pow, mul_one])
    push_cast at this; exact this
  have hX' : padicNorm p (X p k') ≤ 1 := padicNorm_X_le_one k' hk'2 hk'e hk'd
  have hu : padicNorm p ((c : ℚ) ^ k - 1) = 1 := by
    have := (padicNorm.int_eq_one_iff (p := p) ((c : ℤ) ^ k - 1)).2 (fun h => by
      have h' := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).2 h
      push_cast at h'
      exact hck (sub_eq_zero.1 h'))
    push_cast at this; exact this
  have hid : ((c : ℚ) ^ k - 1) * (zetaReg p k - zetaReg p k') =
      (((c : ℚ) ^ k' - 1) * X p k' - (c : ℚ) ^ (k' - 1) * (W p E c k' : ℚ)) +
        -(((c : ℚ) ^ k - 1) * X p k - (c : ℚ) ^ (k - 1) * (W p E c k : ℚ)) +
        (-((c : ℚ) ^ (k - 1) * (W p E c k : ℚ) - (c : ℚ) ^ (k' - 1) * (W p E c k' : ℚ)) +
          -(((c : ℚ) ^ k' - (c : ℚ) ^ k) * X p k')) := by
    rw [zetaReg_eq_neg_X, zetaReg_eq_neg_X]; ring
  have hfin : padicNorm p (((c : ℚ) ^ k - 1) * (zetaReg p k - zetaReg p k')) ≤
      ((p : ℚ)⁻¹) ^ e := by
    rw [hid]
    refine padicNorm.nonarchimedean.trans (max_le
      (padicNorm.nonarchimedean.trans (max_le h1' ?_))
      (padicNorm.nonarchimedean.trans (max_le ?_ ?_)))
    · rw [padicNorm.neg]; exact h1
    · rw [padicNorm.neg]; exact hW
    · rw [padicNorm.neg, padicNorm.mul]
      calc _ ≤ ((p : ℚ)⁻¹) ^ e * 1 :=
            mul_le_mul hcK hX' (padicNorm.nonneg _) (pow_nonneg inv_nonneg' _)
        _ = _ := mul_one _
  rwa [padicNorm.mul, hu, one_mul] at hfin

/-- **Kummer's congruences, in full.** `KummerCongruence p` holds for every prime `p`: the named
Prop of `MathlibExt.KummerCongruence` is a theorem, including the classes `p ∣ k`. -/
theorem kummerCongruence (p : ℕ) [hp : Fact p.Prime] : KummerCongruence p := by
  intro e k k' he hk2 hk'2 hke hk'e hk hkk
  have hp2 := hp.out.two_le
  rcases Nat.lt_or_ge p 5 with hp5 | hp5
  · exfalso
    have : p - 1 ∣ 2 := by
      interval_cases p
      · exact one_dvd _
      · exact dvd_refl _
      · exact absurd hp.out (by decide)
    exact hk (this.trans (even_iff_two_dvd.1 hke))
  have hφ : Nat.totient (p ^ e) = (p - 1) * p ^ (e - 1) := by
    rw [Nat.totient_prime_pow hp.out (by omega), mul_comm]
  rw [← hφ] at hkk
  apply congrModPow_of_padicNorm_le
  rcases le_total k k' with hle | hle
  · obtain ⟨t, ht⟩ := (Nat.modEq_iff_dvd' hle).1 hkk
    have hk' : k' = k + t * Nat.totient (p ^ e) := by
      have := Nat.sub_add_cancel hle; rw [ht] at this; rw [mul_comm]; omega
    subst hk'
    exact padicNorm_zetaReg_sub_le_pow' hp5 e he k t hk2 hke hk
  · obtain ⟨t, ht⟩ := (Nat.modEq_iff_dvd' hle).1 hkk.symm
    have hkeq : k = k' + t * Nat.totient (p ^ e) := by
      have := Nat.sub_add_cancel hle; rw [ht] at this; rw [mul_comm]; omega
    have hdφ : (p - 1) ∣ Nat.totient (p ^ e) := hφ ▸ dvd_mul_right _ _
    have hk'd : ¬ (p - 1) ∣ k' := fun h => by
      apply hk; rw [hkeq]; exact dvd_add h (dvd_mul_of_dvd_right hdφ _)
    rw [← padicNorm.neg, neg_sub]
    subst hkeq
    exact padicNorm_zetaReg_sub_le_pow' hp5 e he k' t hk'2 hk'e hk'd

end KummerAdams
