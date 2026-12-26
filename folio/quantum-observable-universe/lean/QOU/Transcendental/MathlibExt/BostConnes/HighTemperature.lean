import Mathlib.Data.ZMod.Coprime
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import QOU.Transcendental.MathlibExt.BostConnes.PrimeReciprocals
import QOU.Transcendental.MathlibExt.BostConnes.Sieve

/-!
# Uniqueness of the scaling state for `β ≤ 1`

For `0 < β ≤ 1` there is at most one state on the periodic functions that scales with exponent `β`
(`scaling_state_unique`). A Dirichlet character `χ ≠ 1` gets the value `0`: sieving by primes `p` with
`χ(p) = ω ≠ 1` gives `|F χ| ≤ ∏ (1 - p^(-β)) / |1 - ω p^(-β)|`, and the product is as small as wanted, since the
reciprocals of these primes are not summable. The trivial character gets a product over the primes
dividing the modulus. Every periodic function is a sum of shifted combinations of characters.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per Real
open scoped ComplexOrder

variable {β : ℝ} {F : Per →ₗ[ℂ] ℂ}

/-- One factor of the estimate. -/
theorem one_sub_le_exp_mul {t c : ℝ} {ω : ℂ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (hc : 0 ≤ c) (hc1 : c ≤ 1)
    (hω : ω.re ≤ 1 - c) : 1 - t ≤ exp (-(c * t)) * ‖1 - ω * t‖ := by
  have h1 : 1 - (1 - c) * t ≤ ‖1 - ω * t‖ := by
    refine le_trans ?_ (Complex.re_le_norm _)
    simp only [Complex.sub_re, Complex.one_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      mul_zero, sub_zero]
    nlinarith
  have h2 : 1 - c * t ≤ exp (-(c * t)) := by linarith [add_one_le_exp (-(c * t))]
  have h3 : 0 ≤ 1 - (1 - c) * t := by nlinarith
  calc 1 - t ≤ (1 - c * t) * (1 - (1 - c) * t) := by nlinarith [mul_nonneg hc (sub_nonneg.2 hc1), sq_nonneg t]
    _ ≤ exp (-(c * t)) * (1 - (1 - c) * t) := mul_le_mul_of_nonneg_right h2 h3
    _ ≤ _ := mul_le_mul_of_nonneg_left h1 (exp_pos _).le

/-- **A nontrivial character gets the value zero.** -/
theorem apply_character_eq_zero (hβ0 : 0 < β) (hβ : β ≤ 1) (hF : IsState F) (hs : Scales β F)
    {N : ℕ} (hN : 0 < N) {χ : DirichletCharacter ℂ N} (hχ : χ ≠ 1) :
    F (ofResidue N hN χ) = 0 := by
  haveI : NeZero N := ⟨hN.ne'⟩
  obtain ⟨a, ha⟩ : ∃ a : (ZMod N)ˣ, χ a ≠ 1 := by
    by_contra h
    push_neg at h
    exact hχ (MulChar.ext fun a => by rw [h, MulChar.one_apply_coe])
  set ω : ℂ := χ a with hω
  have hω1 : ‖ω‖ = 1 := χ.unit_norm_eq_one a
  have hre : ω.re < 1 := by
    refine lt_of_le_of_ne ((Complex.re_le_norm _).trans hω1.le) fun h => ha ?_
    have := Complex.normSq_eq_norm_sq ω
    rw [Complex.normSq_apply, h, hω1] at this
    have him : ω.im = 0 := by nlinarith
    exact Complex.ext h him
  set c : ℝ := 1 - max ω.re 0 with hc
  have hc0 : 0 < c := by rw [hc, sub_pos]; exact max_lt hre one_pos
  have hc1 : c ≤ 1 := by rw [hc]; linarith [le_max_right ω.re 0]
  have hωc : ω.re ≤ 1 - c := by rw [hc]; linarith [le_max_left ω.re 0]
  set h := ofResidue N hN χ with hh
  refine norm_le_zero_iff.1 (le_of_forall_pos_le_add fun ε hε => ?_)
  rw [zero_add]
  obtain ⟨S, hS, hSε⟩ := exists_prod_lt a.isUnit hc0 hε
  have hS' : ∀ p ∈ S, p.Prime := fun p hp => (hS p hp).1
  have e1 := hs.apply_mul_cop (h := h) (ω := fun _ => ω) S hS' fun p hp => by
    ext x
    rw [dil_apply, Per.smul_apply, hh, ofResidue_apply, ofResidue_apply, Int.cast_mul, map_mul,
      Int.cast_natCast, (hS p hp).2]
  have e2 : ‖F (h * cop S)‖ ≤ (F (cop S)).re := norm_le_of_le hF.nonneg fun x => by
    rw [cop_apply hS', mul_apply, cop_apply hS']
    split_ifs
    · rw [mul_one, hh, ofResidue_apply]
      exact_mod_cast χ.norm_le_one _
    · simp
  rw [hs.apply_cop hF.one S hS', Complex.ofReal_re, e1, norm_mul, norm_prod] at e2
  have ht : ∀ p ∈ S, 0 < (p : ℝ) ^ (-β) ∧ (p : ℝ) ^ (-β) < 1 ∧ (p : ℝ)⁻¹ ≤ (p : ℝ) ^ (-β) := by
    intro p hp
    have h1 : (1 : ℝ) < p := by exact_mod_cast (hS' p hp).one_lt
    refine ⟨rpow_pos_of_pos (by linarith) _, rpow_lt_one_of_one_lt_of_neg h1 (by linarith), ?_⟩
    rw [← rpow_neg_one]
    exact rpow_le_rpow_of_exponent_le h1.le (by linarith)
  have hpos : 0 < ∏ p ∈ S, ‖1 - ω * ((p : ℝ) ^ (-β) : ℝ)‖ := Finset.prod_pos fun p hp => by
    refine norm_pos_iff.2 fun h0 => ?_
    have h1 := congrArg norm (sub_eq_zero.1 h0)
    rw [norm_one, norm_mul, hω1, one_mul, Complex.norm_real, norm_of_nonneg (ht p hp).1.le] at h1
    exact (ht p hp).2.1.ne h1.symm
  have e3 : ∏ p ∈ S, (1 - (p : ℝ) ^ (-β)) ≤
      ε * ∏ p ∈ S, ‖1 - ω * ((p : ℝ) ^ (-β) : ℝ)‖ := by
    calc ∏ p ∈ S, (1 - (p : ℝ) ^ (-β))
        ≤ ∏ p ∈ S, (exp (-(c * (p : ℝ)⁻¹)) * ‖1 - ω * ((p : ℝ) ^ (-β) : ℝ)‖) := by
          refine Finset.prod_le_prod₀ (fun p hp => by linarith [(ht p hp).2.1]) fun p hp => ?_
          obtain ⟨h1, h2, h3⟩ := ht p hp
          refine (one_sub_le_exp_mul h1.le h2.le hc0.le hc1 hωc).trans ?_
          refine mul_le_mul_of_nonneg_right (exp_le_exp.2 ?_) (norm_nonneg _)
          exact neg_le_neg (mul_le_mul_of_nonneg_left h3 hc0.le)
      _ ≤ _ := by
          rw [Finset.prod_mul_distrib, ← exp_sum]
          refine mul_le_mul_of_nonneg_right (le_trans (le_of_eq ?_) hSε.le) hpos.le
          rw [Finset.mul_sum, Finset.sum_neg_distrib]
  rw [mul_comm] at e2
  exact le_of_mul_le_mul_right (e2.trans e3) hpos

/-- An integer is a unit modulo `N` if no prime factor of `N` divides it. -/
theorem isUnit_iff_forall_primeFactors {N : ℕ} (hN : 0 < N) (x : ℤ) :
    IsUnit (x : ZMod N) ↔ ∀ p ∈ N.primeFactors, ¬ (p : ℤ) ∣ x := by
  have h1 : IsUnit (x : ZMod N) ↔ Nat.Coprime N x.natAbs := by
    rw [ZMod.coe_int_isUnit_iff_isCoprime, Int.isCoprime_iff_gcd_eq_one, Int.gcd_def,
      Int.natAbs_natCast]
  rw [h1, ← not_iff_not, Nat.Prime.not_coprime_iff_dvd]
  push_neg
  refine exists_congr fun p => ?_
  rw [Nat.mem_primeFactors, Int.natCast_dvd]
  exact ⟨fun h => ⟨⟨h.1, h.2.1, hN.ne'⟩, h.2.2⟩, fun h => ⟨h.1.1, h.1.2.1, h.2⟩⟩

/-- The trivial character is the indicator of the integers prime to the modulus. -/
theorem ofResidue_one {N : ℕ} (hN : 0 < N) :
    ofResidue N hN (1 : DirichletCharacter ℂ N) = cop N.primeFactors := by
  ext x
  rw [cop_apply fun p hp => Nat.prime_of_mem_primeFactors hp, ofResidue_apply]
  have key := isUnit_iff_forall_primeFactors hN x
  by_cases hx : IsUnit (x : ZMod N)
  · rw [MulChar.one_apply hx, if_pos (key.1 hx)]
  · rw [MulChar.map_nonunit _ hx, if_neg fun h => hx (key.2 h)]

/-- Functions on the units modulo `N` are combinations of Dirichlet characters. -/
theorem eq_sum_characters {N : ℕ} [NeZero N] (g : ZMod N → ℂ) (hg : ∀ z, ¬ IsUnit z → g z = 0) :
    ∃ c : DirichletCharacter ℂ N → ℂ, ∀ z, g z = ∑ χ, c χ * χ z := by
  refine ⟨fun χ => (N.totient : ℂ)⁻¹ * ∑ a : ZMod N, g a * χ a⁻¹, fun z => ?_⟩
  have ht : (N.totient : ℂ) ≠ 0 := by exact_mod_cast (Nat.totient_pos.2 (NeZero.pos N)).ne'
  have e : ∑ χ : DirichletCharacter ℂ N, (N.totient : ℂ)⁻¹ * (∑ a : ZMod N, g a * χ a⁻¹) * χ z =
      (N.totient : ℂ)⁻¹ * ∑ a : ZMod N, g a * ∑ χ : DirichletCharacter ℂ N, χ a⁻¹ * χ z := by
    simp only [Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
  rw [e, Finset.sum_eq_single z]
  · by_cases hz : IsUnit z
    · rw [DirichletCharacter.sum_char_inv_mul_char_eq ℂ hz, if_pos rfl]
      field_simp
    · rw [hg z hz]; ring
  · intro a _ haz
    by_cases ha : IsUnit a
    · rw [DirichletCharacter.sum_char_inv_mul_char_eq ℂ ha, if_neg haz, mul_zero]
    · rw [hg a ha, zero_mul]
  · exact fun h => absurd (Finset.mem_univ z) h

/-- **Decomposition of a periodic function** by the greatest common divisor with the period. -/
theorem ofResidue_eq_sum_shift {N : ℕ} (hN : 0 < N) (g : ZMod N → ℂ) :
    ∃ k : (d : ℕ) → ZMod (N / d) → ℂ, (∀ d z, ¬ IsUnit z → k d z = 0) ∧
      ofResidue N hN g = ∑ d ∈ N.divisors.attach,
        shift d.1 (Nat.pos_of_mem_divisors d.2) (ofResidue (N / d.1)
          (Nat.div_pos (Nat.divisor_le d.2) (Nat.pos_of_mem_divisors d.2)) (k d.1)) := by
  haveI : NeZero N := ⟨hN.ne'⟩
  let k : (d : ℕ) → ZMod (N / d) → ℂ := fun d z =>
    (1 : DirichletCharacter ℂ (N / d)) z * g ((d : ZMod N) * ((z.val : ℕ) : ZMod N))
  refine ⟨k, fun d z hz => by simp only [k, MulChar.map_nonunit _ hz, zero_mul], ?_⟩
  ext x
  rw [ofResidue_apply, PerR.sum_apply]
  -- the summand of `d` is `g x` if `d = gcd(x, N)`, and `0` otherwise
  have hterm : ∀ d ∈ N.divisors.attach, shift d.1 (Nat.pos_of_mem_divisors d.2) (ofResidue (N / d.1)
      (Nat.div_pos (Nat.divisor_le d.2) (Nat.pos_of_mem_divisors d.2)) (k d.1)) x =
      if d.1 = Int.gcd N x then g x else 0 := by
    rintro ⟨d, hd⟩ -
    obtain ⟨m, rfl⟩ := Nat.dvd_of_mem_divisors hd
    have hd0 := Nat.pos_of_mem_divisors hd
    have hm0 : 0 < m := Nat.pos_of_ne_zero (by rintro rfl; simp at hN)
    have hq : d * m / d = m := Nat.mul_div_cancel_left _ hd0
    by_cases hx : (d : ℤ) ∣ x
    · obtain ⟨y, rfl⟩ := hx
      rw [shift_mul_apply, ofResidue_apply]
      have hu : IsUnit ((y : ℤ) : ZMod (d * m / d)) ↔ d = Int.gcd (d * m : ℕ) (d * y) := by
        rw [ZMod.coe_int_isUnit_iff_isCoprime, Int.isCoprime_iff_gcd_eq_one, hq, Nat.cast_mul,
          Int.gcd_mul_left, Int.natAbs_natCast]
        constructor
        · intro h; rw [h, mul_one]
        · intro h; exact (Nat.eq_of_mul_eq_mul_left hd0 (by rw [mul_one]; exact h)).symm
      have hg : ((d : ℕ) : ZMod (d * m)) * ((((y : ℤ) : ZMod (d * m / d)).val : ℕ) : ZMod (d * m)) =
          ((d * y : ℤ) : ZMod (d * m)) := by
        haveI : NeZero (d * m / d) := ⟨by rw [hq]; exact hm0.ne'⟩
        have h1 : ((((y : ℤ) : ZMod (d * m / d)).val : ℕ) : ℤ) = y % m := by
          rw [ZMod.val_intCast, hq]
        have h2 : ((d * (((y : ℤ) : ZMod (d * m / d)).val : ℕ) : ℤ) : ZMod (d * m)) =
            ((d * y : ℤ) : ZMod (d * m)) := by
          rw [h1, ZMod.intCast_eq_intCast_iff, Nat.cast_mul]
          exact (Int.mod_modEq y m).mul_left'
        rw [← h2]
        push_cast
        rfl
      by_cases hy : IsUnit ((y : ℤ) : ZMod (d * m / d))
      · rw [if_pos (hu.1 hy)]
        simp only [k, MulChar.one_apply hy, one_mul]
        exact congrArg g hg
      · rw [if_neg fun h => hy (hu.2 h)]
        simp only [k, MulChar.map_nonunit _ hy, zero_mul]
    · rw [shift_of_not_dvd _ _ hx, if_neg]
      intro h
      have h' : d = Int.gcd (d * m : ℕ) x := h
      exact hx (h' ▸ Int.gcd_dvd_right _ _)
  rw [Finset.sum_congr rfl hterm, Finset.sum_attach N.divisors
    (fun d => if d = Int.gcd N x then g x else 0), Finset.sum_ite_eq', if_pos]
  exact Nat.mem_divisors.2 ⟨by exact_mod_cast Int.gcd_dvd_left (N : ℤ) x, hN.ne'⟩

/-- **Uniqueness for `0 < β ≤ 1`.** -/
theorem scaling_state_unique (hβ0 : 0 < β) (hβ : β ≤ 1) {F' : Per →ₗ[ℂ] ℂ} (hF : IsState F)
    (hs : Scales β F) (hF' : IsState F') (hs' : Scales β F') : F = F' := by
  have hchar : ∀ (N : ℕ) (hN : 0 < N) (χ : DirichletCharacter ℂ N),
      F (ofResidue N hN χ) = F' (ofResidue N hN χ) := by
    intro N hN χ
    by_cases hχ : χ = 1
    · have hS : ∀ p ∈ N.primeFactors, p.Prime := fun p hp => Nat.prime_of_mem_primeFactors hp
      rw [hχ, ofResidue_one, hs.apply_cop hF.one _ hS, hs'.apply_cop hF'.one _ hS]
    · rw [apply_character_eq_zero hβ0 hβ hF hs hN hχ, apply_character_eq_zero hβ0 hβ hF' hs' hN hχ]
  have hunit : ∀ (N : ℕ) (hN : 0 < N) (g : ZMod N → ℂ), (∀ z, ¬ IsUnit z → g z = 0) →
      F (ofResidue N hN g) = F' (ofResidue N hN g) := by
    intro N hN g hg
    haveI : NeZero N := ⟨hN.ne'⟩
    obtain ⟨c, hc⟩ := eq_sum_characters g hg
    have e : ofResidue N hN g = ∑ χ : DirichletCharacter ℂ N, c χ • ofResidue N hN χ := by
      ext x
      rw [PerR.sum_apply, ofResidue_apply, hc]
      rfl
    rw [e, map_sum, map_sum]
    exact Finset.sum_congr rfl fun χ _ => by rw [map_smul, map_smul, hchar]
  ext h
  obtain ⟨N, hN, g, rfl⟩ := exists_eq_ofResidue h
  obtain ⟨k, hk, e⟩ := ofResidue_eq_sum_shift hN g
  rw [e, map_sum, map_sum]
  exact Finset.sum_congr rfl fun d _ => by rw [hs, hs', hunit _ _ _ (hk d.1)]

end BostConnes
