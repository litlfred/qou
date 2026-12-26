import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.RingTheory.Polynomial.Cyclotomic.Expand
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.RingTheory.PrincipalIdealDomain

/-!
# Integer Laurent polynomials divisible by many cyclotomic polynomials

Write `Φ_r` for the `r`-th cyclotomic polynomial, read in `ℤ[z^{±1}]`.

**Theorem** (`cyclotomic_pow_dvd`). Let `d ≥ 1`, `e` and `A` be natural numbers and `x ∈ ℤ[z^{±1}]`. Suppose that for every
`L` there is a `y ≡ x` modulo `Φ_d^e` that is divisible by `Φ_{d 2^{A+1}}, …, Φ_{d 2^{A+L}}`. Then `Φ_d^e` divides `x`.

*Why it holds.* Modulo `2`, `Φ_{d 2^a}` is a power of `Φ_d`, so in `B = ℤ[z]/(Φ_d^e)` the product of the `L` polynomials lies
in `(2, Φ_d)^L ⊆ (2^{L-e})`. So the image of `x` in `B` is divisible by every power of `2`. But `B` is a free `ℤ`-module of
finite rank, because `Φ_d^e` is monic, and there only `0` has that property.

This is the mechanism behind the injectivity theorem of Habiro for the completion `lim ℤ[q]/((q;q)_n)`: an element is
determined by its values at the roots of unity of order `d 2^a`.

-- Ref: [habiro2004cyclotomic] Habiro, "Cyclotomic completions of polynomial rings", §§5–6
-/

namespace QCalculus.CyclotomicInterpolation

open Polynomial LaurentPolynomial Finset

/-- `Φ_r` as a Laurent polynomial. -/
noncomputable def cyc (r : ℕ) : ℤ[T;T⁻¹] := toLaurent (cyclotomic r ℤ)

/-! ### From Laurent polynomials to polynomials -/

theorem not_X_dvd_cyclotomic (r : ℕ) : ¬ (X : ℤ[X]) ∣ cyclotomic r ℤ := by
  rw [X_dvd_iff]
  rcases Nat.lt_or_ge 1 r with h | h
  · rw [cyclotomic_coeff_zero ℤ h]; norm_num
  · interval_cases r <;> simp

theorem isRelPrime_X_cyclotomic (r : ℕ) : IsRelPrime (cyclotomic r ℤ) X :=
  ((prime_X (R := ℤ)).irreducible.isRelPrime_iff_not_dvd.2 (not_X_dvd_cyclotomic r)).symm

/-- A polynomial prime to `X` that divides a polynomial among the Laurent polynomials divides it. -/
theorem dvd_of_toLaurent_dvd {g p : ℤ[X]} (hg : IsRelPrime g X) (h : toLaurent g ∣ toLaurent p) : g ∣ p := by
  obtain ⟨q, hq⟩ := h
  obtain ⟨k, q', hq'⟩ := exists_T_pow q
  have h1 : g ∣ p * X ^ k := by
    refine ⟨q', toLaurent_injective ?_⟩
    rw [map_mul, map_mul, hq, hq', toLaurent_X_pow]; ring
  exact (hg.pow_right (n := k)).dvd_of_dvd_mul_right h1

/-- Every Laurent polynomial is a polynomial up to a power of `z`. -/
theorem exists_poly (x : ℤ[T;T⁻¹]) : ∃ (p : ℤ[X]) (u : (ℤ[T;T⁻¹])ˣ), x = u * toLaurent p := by
  obtain ⟨k, p, hp⟩ := exists_T_pow x
  refine ⟨p, ⟨T (-k), T k, by rw [← T_add]; simp, by rw [← T_add]; simp⟩, ?_⟩
  rw [hp]
  change x = T (-k) * (x * T k)
  rw [mul_comm, mul_assoc, ← T_add]; simp

/-! ### Distinct cyclotomic polynomials have no common factor -/

theorem isRelPrime_cyclotomic {m n : ℕ} (hm : 0 < m) (hn : 0 < n) (h : m ≠ n) :
    IsRelPrime (cyclotomic m ℤ) (cyclotomic n ℤ) := by
  rw [(cyclotomic.irreducible hm).isRelPrime_iff_not_dvd]
  intro hd
  exact h (cyclotomic_injective (associated_of_dvd_dvd hd
    ((cyclotomic.irreducible hm).dvd_symm (cyclotomic.irreducible hn) hd) |>
      eq_of_monic_of_associated (cyclotomic.monic m ℤ) (cyclotomic.monic n ℤ)))

/-- A product of distinct cyclotomic polynomials, with exponents, divides as soon as each factor does. -/
theorem prod_cyc_pow_dvd {ι : Type*} (s : Finset ι) (f : ι → ℕ) (hf : ∀ i ∈ s, 0 < f i)
    (hinj : Set.InjOn f s) (e : ℕ) {x : ℤ[T;T⁻¹]} (h : ∀ i ∈ s, cyc (f i) ^ e ∣ x) : ∏ i ∈ s, cyc (f i) ^ e ∣ x := by
  obtain ⟨p, u, rfl⟩ := exists_poly x
  have key : ∏ i ∈ s, cyclotomic (f i) ℤ ^ e ∣ p := by
    refine Finset.prod_dvd_of_isRelPrime (fun i hi j hj hij => ?_) fun i hi => ?_
    · exact ((isRelPrime_cyclotomic (hf i hi) (hf j hj) fun h => hij (hinj hi hj h)).pow_left).pow_right
    · refine dvd_of_toLaurent_dvd (isRelPrime_X_cyclotomic _).pow_left ?_
      rw [map_pow]
      exact (u.dvd_mul_left).1 (h i hi)
  have h2 : ∏ i ∈ s, cyc (f i) ^ e = toLaurent (∏ i ∈ s, cyclotomic (f i) ℤ ^ e) := by
    rw [map_prod]; exact prod_congr rfl fun i _ => by rw [map_pow]; rfl
  rw [h2]
  exact Dvd.dvd.mul_left (map_dvd _ key) _

/-! ### Modulo `2` -/

theorem dvd_cyclotomic_two_pow_mul (d a : ℕ) :
    cyclotomic d (ZMod 2) ∣ cyclotomic (d * 2 ^ a) (ZMod 2) := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  induction a with
  | zero => simp
  | succ a ih =>
    refine ih.trans ?_
    rw [pow_succ, ← mul_assoc]
    by_cases h : 2 ∣ d * 2 ^ a
    · rw [cyclotomic_mul_prime_dvd_eq_pow (ZMod 2) h]; exact dvd_pow_self _ two_ne_zero
    · rw [cyclotomic_mul_prime_eq_pow_of_not_dvd (ZMod 2) h]; simp

/-- `Φ_{d 2^a} ∈ (2, Φ_d)`. -/
theorem cyclotomic_mem_span (d a : ℕ) :
    cyclotomic (d * 2 ^ a) ℤ ∈ Ideal.span {(2 : ℤ[X])} ⊔ Ideal.span {cyclotomic d ℤ} := by
  obtain ⟨q, hq⟩ := dvd_cyclotomic_two_pow_mul d a
  obtain ⟨Q, rfl⟩ := Polynomial.map_surjective (Int.castRingHom (ZMod 2)) (ZMod.ringHom_surjective _) q
  have h : Polynomial.C (2 : ℤ) ∣ cyclotomic (d * 2 ^ a) ℤ - cyclotomic d ℤ * Q := by
    rw [C_dvd_iff_dvd_coeff]
    intro i
    have h1 : (cyclotomic (d * 2 ^ a) ℤ - cyclotomic d ℤ * Q).map (Int.castRingHom (ZMod 2)) = 0 := by
      rw [Polynomial.map_sub, Polynomial.map_mul, map_cyclotomic, map_cyclotomic, hq, sub_self]
    have h2 := congrArg (fun p => coeff p i) h1
    simp only [coeff_map, coeff_zero] at h2
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 h2
  obtain ⟨w, hw⟩ := h
  rw [show cyclotomic (d * 2 ^ a) ℤ = 2 * w + cyclotomic d ℤ * Q by
    linear_combination hw + w * (map_ofNat Polynomial.C 2 : Polynomial.C (2 : ℤ) = 2)]
  exact Ideal.add_mem _ (Ideal.mem_sup_left (Ideal.mul_mem_right _ _ (Ideal.mem_span_singleton_self _)))
    (Ideal.mem_sup_right (Ideal.mul_mem_right _ _ (Ideal.mem_span_singleton_self _)))

/-! ### Separation -/

/-- In a ring that is free of finite rank over `ℤ`, only `0` is divisible by every power of `2`. -/
theorem eq_zero_of_two_pow_dvd {B ι : Type*} [CommRing B] (b : Module.Basis ι ℤ B) {x : B}
    (h : ∀ n : ℕ, (2 : B) ^ n ∣ x) : x = 0 := by
  refine b.repr.map_eq_zero_iff.1 (Finsupp.ext fun i => ?_)
  rw [Finsupp.zero_apply]
  have h1 : ∀ n : ℕ, (2 : ℤ) ^ n ∣ b.repr x i := fun n => by
    obtain ⟨y, hy⟩ := h n
    refine ⟨b.repr y i, ?_⟩
    have e : x = (2 ^ n : ℤ) • y := by rw [hy, zsmul_eq_mul]; push_cast; ring
    rw [e, map_smul, Finsupp.smul_apply, smul_eq_mul]
  by_contra h0
  have h2 := Int.natAbs_dvd_natAbs.2 (h1 (b.repr x i).natAbs)
  rw [Int.natAbs_pow] at h2
  exact absurd (Nat.le_of_dvd (Int.natAbs_pos.2 h0) h2) (not_le.2 (Nat.lt_pow_self (by norm_num)))

/-- **Divisibility by `Φ_d^e` from divisibility by `Φ_{d 2^a}` for many `a`.** -/
theorem cyclotomic_pow_dvd {d : ℕ} (hd : 0 < d) (e A : ℕ) {x : ℤ[T;T⁻¹]}
    (h : ∀ L : ℕ, ∃ y, cyc d ^ e ∣ x - y ∧ ∀ a ∈ range L, cyc (d * 2 ^ (A + 1 + a)) ∣ y) : cyc d ^ e ∣ x := by
  obtain ⟨p, u, rfl⟩ := exists_poly x
  suffices hp : cyclotomic d ℤ ^ e ∣ p by
    have := map_dvd (toLaurent (R := ℤ)) hp
    rw [map_pow] at this
    exact Dvd.dvd.mul_left this _
  have hmon : (cyclotomic d ℤ ^ e).Monic := (cyclotomic.monic d ℤ).pow e
  rw [← AdjoinRoot.mk_eq_zero]
  refine eq_zero_of_two_pow_dvd (AdjoinRoot.powerBasis' hmon).basis fun n => ?_
  obtain ⟨y, hy1, hy2⟩ := h (n + e)
  obtain ⟨p', u', rfl⟩ := exists_poly y
  -- the product divides `p'`
  have h1 : ∏ a ∈ range (n + e), cyclotomic (d * 2 ^ (A + 1 + a)) ℤ ∣ p' := by
    refine Finset.prod_dvd_of_isRelPrime (fun i _ j _ hij => ?_) fun i hi => ?_
    · refine isRelPrime_cyclotomic (by positivity) (by positivity) fun h => hij ?_
      have := Nat.pow_right_injective le_rfl (Nat.eq_of_mul_eq_mul_left hd h)
      simpa using this
    · exact dvd_of_toLaurent_dvd (isRelPrime_X_cyclotomic _) ((u'.dvd_mul_left).1 (hy2 i hi))
  -- so `p'` lies in `(2^n, Φ_d^e)`
  have h2 : p' ∈ Ideal.span {(2 : ℤ[X])} ^ n ⊔ Ideal.span {cyclotomic d ℤ} ^ e := by
    refine Ideal.mem_of_dvd _ h1 (Ideal.sup_pow_add_le_pow_sup_pow ?_)
    have := Ideal.prod_mem_prod (s := range (n + e)) (I := fun _ => Ideal.span {(2 : ℤ[X])} ⊔ Ideal.span {cyclotomic d ℤ})
      fun a _ => cyclotomic_mem_span d (A + 1 + a)
    rwa [prod_const, card_range] at this
  rw [Ideal.span_singleton_pow, Ideal.span_singleton_pow, Submodule.mem_sup] at h2
  obtain ⟨v, hv, w, hw, hvw⟩ := h2
  obtain ⟨v, rfl⟩ := Ideal.mem_span_singleton.1 hv
  obtain ⟨w, rfl⟩ := Ideal.mem_span_singleton.1 hw
  obtain ⟨t, ht⟩ := hy1
  have h3 : toLaurent p = (2 : ℤ[T;T⁻¹]) ^ n * (↑u⁻¹ * ↑u' * toLaurent v) +
      cyc d ^ e * (↑u⁻¹ * (↑u' * toLaurent w + t)) := by
    have e1 : toLaurent p' = (2 : ℤ[T;T⁻¹]) ^ n * toLaurent v + cyc d ^ e * toLaurent w := by
      rw [← hvw, map_add, map_mul, map_mul, map_pow, map_pow, map_ofNat]; rfl
    rw [e1] at ht
    have e2 : (↑u⁻¹ : ℤ[T;T⁻¹]) * u = 1 := u.inv_mul
    linear_combination (↑u⁻¹ : ℤ[T;T⁻¹]) * ht - toLaurent p * e2
  obtain ⟨k₁, s₁, hs₁⟩ := exists_T_pow ((↑u⁻¹ : ℤ[T;T⁻¹]) * (u' : ℤ[T;T⁻¹]) * toLaurent v)
  obtain ⟨k₂, s₂, hs₂⟩ := exists_T_pow ((↑u⁻¹ : ℤ[T;T⁻¹]) * ((u' : ℤ[T;T⁻¹]) * toLaurent w + t))
  have h4 : p * X ^ (k₁ + k₂) = 2 ^ n * (s₁ * X ^ k₂) + cyclotomic d ℤ ^ e * (s₂ * X ^ k₁) := by
    refine toLaurent_injective ?_
    simp only [map_add, map_mul, map_pow, map_ofNat, hs₁, hs₂, h3, toLaurent_X]
    simp only [T_pow, mul_one, Nat.cast_add, T_add, cyc]
    ring
  have h5 := congrArg (AdjoinRoot.mk (cyclotomic d ℤ ^ e)) h4
  rw [map_add, map_mul, map_mul _ (cyclotomic d ℤ ^ e), AdjoinRoot.mk_self, zero_mul, add_zero, map_mul, map_pow, map_pow,
    map_ofNat, AdjoinRoot.mk_X] at h5
  have hu : IsUnit (AdjoinRoot.root (cyclotomic d ℤ ^ e)) := by
    have hc : IsUnit ((cyclotomic d ℤ ^ e).coeff 0) := by
      rw [coeff_zero_eq_eval_zero, eval_pow, ← coeff_zero_eq_eval_zero]
      refine IsUnit.pow _ ?_
      rcases Nat.lt_or_ge 1 d with h | h
      · rw [cyclotomic_coeff_zero ℤ h]; exact isUnit_one
      · rw [show d = 1 by omega]; simp
    obtain ⟨g, hg⟩ := X_dvd_sub_C (p := cyclotomic d ℤ ^ e)
    have h6 := congrArg (AdjoinRoot.mk (cyclotomic d ℤ ^ e)) hg
    rw [map_sub, AdjoinRoot.mk_self, map_mul, AdjoinRoot.mk_X, zero_sub] at h6
    exact isUnit_of_mul_isUnit_left (h6 ▸ (((hc.map Polynomial.C).map (AdjoinRoot.mk (cyclotomic d ℤ ^ e))).neg))
  exact ((hu.pow (k₁ + k₂)).dvd_mul_right).1 ⟨_, h5⟩

end QCalculus.CyclotomicInterpolation
