import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
import Mathlib.FieldTheory.IntermediateField.Adjoin.Algebra
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
import MathlibExt.Stickelberger.Exponents

/-!
# When a Gauss monomial is a root of unity times a power of `q`

`gauss_monomial_iff`: the monomial `∏_j g(χ^{r_j}, ψ)^{m_j}` is a root of unity times `q^u` if and
only if `Σ_{i<f} Σ_j m_j ⟨p^i t r_j / N⟩ = f u` for every `t` prime to `N`, the order of `χ`. The
average over the powers of `p` is needed: over the field with `16` elements all Gauss sums of
characters of order `5` equal `4`, although `t ↦ ⟨t/5⟩` is not constant.

If the condition holds, the quotient of the monomial by `q^u` has valuation `1` at every prime, so it
is an algebraic integer, and its absolute value is `1` at every complex embedding. By Kronecker's
theorem it is a root of unity.
-/

set_option autoImplicit false
open Finset

namespace Stickelberger
open IsLocalRing
variable {F : Type*} [Field F] [Fintype F] {K : Type*} [Field K] {ι' : Type*}

/-- The absolute value of a Gauss sum of a nontrivial character. -/
theorem norm_gaussSum_sq {χ : MulChar F ℂ} (hχ : χ ≠ 1) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) :
    ‖gaussSum χ ψ‖ ^ 2 = Fintype.card F := by
  have h1 : (starRingEnd ℂ) (gaussSum χ ψ) = gaussSum χ⁻¹ ψ⁻¹ := by
    rw [gaussSum, gaussSum, map_sum]
    refine sum_congr rfl fun x _ => ?_
    rw [map_mul, ← MulChar.star_apply', AddChar.inv_apply, AddChar.map_neg_eq_conj]; rfl
  have h2 := gaussSum_mul_gaussSum_eq_card hχ hψ
  rw [← h1, Complex.mul_conj, Complex.normSq_eq_norm_sq] at h2
  exact_mod_cast h2

/-- `⟨x⟩ + ⟨-x⟩ = 1` for the arguments that occur. -/
theorem fract_add_fract_neg' {N : ℕ} (hN : 1 < N) {r : ℕ} (hr : ¬ N ∣ r) {a b : ℕ}
    (ha : a.Coprime N) (hab : N ∣ a + b) :
    Int.fract ((a : ℚ) * (r / N)) + Int.fract ((b : ℚ) * (r / N)) = 1 := by
  have hN0 : (N : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  obtain ⟨c, hc⟩ := hab
  have h1 : (b : ℚ) * (r / N) = ((c * r : ℕ) : ℤ) + -((a : ℚ) * (r / N)) := by
    have h2 : (a : ℚ) + b = N * c := by exact_mod_cast hc
    rw [eq_sub_of_add_eq' h2, sub_mul, mul_right_comm, mul_div_cancel₀ _ hN0]
    push_cast; ring
  rw [h1, Int.fract_intCast_add, Int.fract_neg, add_sub_cancel]
  intro h
  obtain ⟨-, -, z, hz⟩ := Int.fract_eq_iff.mp h
  rw [sub_zero, mul_div_assoc', div_eq_iff hN0] at hz
  have h2 : (N : ℤ) ∣ ((a * r : ℕ) : ℤ) := ⟨z, by
    have : (((a * r : ℕ) : ℤ) : ℚ) = ((N * z : ℤ) : ℚ) := by push_cast; linarith
    exact_mod_cast this⟩
  exact hr (ha.symm.dvd_of_dvd_mul_left (Int.natCast_dvd_natCast.mp h2))

/-- A valuation subring above `p` realises `χ` as a power of an inverse Teichmüller character. -/
theorem exists_index [CharZero K] (p : ℕ) [hp : Fact p.Prime] [CharP F p]
    {ζ : K} (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1)) {χ : MulChar F K} {N : ℕ}
    (hχ : orderOf χ = N) (B : ValuationSubring K) (hpB : residue B (p : B) = 0) :
    ∃ (ι : F →+* ResidueField B) (τ : MulChar F B) (k t : ℕ),
      InverseTeichmuller (residue B) ι τ ∧ t.Coprime N ∧ k * N = t * (Fintype.card F - 1) ∧
        χ = τ.ringHomComp B.subtype ^ k := by
  have h1q := Fintype.one_lt_card (α := F)
  haveI : NeZero (Fintype.card F - 1) := ⟨by omega⟩
  have hB : ζ ∈ B := mem_of_pow_eq_one B (n := Fintype.card F - 1) (by omega) hζ.pow_eq_one
  obtain ⟨ζu, hζu, hζ1⟩ := exists_unit B hB (n := Fintype.card F - 1) (by omega) hζ.pow_eq_one
  have hζB : IsPrimitiveRoot (⟨ζ, hB⟩ : B) (Fintype.card F - 1) :=
    IsPrimitiveRoot.of_map_of_injective (f := B.subtype) hζ Subtype.val_injective
  obtain ⟨ι, g, hg, hι⟩ := exists_embedding B p hpB hζB
  obtain ⟨τ, H, hτ⟩ := exists_inverseTeichmuller B ι hg ζu hζ1 (hι.trans (by rw [hζu]))
  have h2 : (τ.ringHomComp B.subtype) (g : F) = ζ⁻¹ := by
    rw [MulChar.ringHomComp_apply, hτ]
    refine eq_inv_of_mul_eq_one_left ?_
    have h2 := congrArg B.subtype (Units.inv_mul ζu)
    rwa [map_mul, map_one, hζu] at h2
  have h3 : χ g ^ (Fintype.card F - 1) = 1 := by
    rw [← MulChar.pow_apply_coe, mulChar_pow_card_sub_one, MulChar.one_apply_coe]
  obtain ⟨k, -, hk⟩ := hζ.inv.eq_pow_of_pow_eq_one h3
  have hχτ : χ = τ.ringHomComp B.subtype ^ k := by
    refine (MulChar.eq_iff hg _ _).mpr ?_
    rw [MulChar.pow_apply_coe, h2, hk]
  have hpow : ∀ a : ℕ, χ ^ a = 1 ↔ (Fintype.card F - 1) ∣ k * a := fun a => by
    rw [hχτ, ← pow_mul, MulChar.eq_iff hg, MulChar.pow_apply_coe, h2, MulChar.one_apply_coe]
    exact hζ.inv.pow_eq_one_iff_dvd _
  obtain ⟨t, ht⟩ := (hpow N).mp (by rw [← hχ]; exact pow_orderOf_eq_one χ)
  have hN : 0 < N := by
    rw [← hχ]
    exact orderOf_pos_iff.mpr (isOfFinOrder_iff_pow_eq_one.mpr
      ⟨_, by omega, mulChar_pow_card_sub_one χ⟩)
  refine ⟨ι, τ, k, t, H, ?_, ht.trans (mul_comm _ _), hχτ⟩
  -- a common divisor `d` of `t` and `N` gives `χ^{N/d} = 1`
  obtain ⟨N', hN'⟩ := Nat.gcd_dvd_right t N
  obtain ⟨t', ht'⟩ := Nat.gcd_dvd_left t N
  set d := t.gcd N
  have hd : 0 < d := Nat.gcd_pos_of_pos_right _ hN
  have h4 : χ ^ N' = 1 := (hpow N').mpr ⟨t', by
    refine Nat.eq_of_mul_eq_mul_left hd ?_
    calc d * (k * N') = k * (d * N') := by ring
      _ = (Fintype.card F - 1) * (d * t') := by rw [← hN', ← ht', ht]
      _ = _ := by ring⟩
  have h5 : N ∣ N' := hχ ▸ orderOf_dvd_of_pow_eq_one h4
  have h6 : 0 < N' := Nat.pos_of_ne_zero (by rintro rfl; omega)
  have h7 := Nat.le_of_dvd h6 h5
  have h8 : d * N' ≤ 1 * N' := by rw [← hN', one_mul]; exact h7
  change d = 1
  have := Nat.le_of_mul_le_mul_right h8 h6
  omega

/-- **The converse, over a number field.** If `Σ_{i<f} Σ_j m_j ⟨p^i t r_j / N⟩ = f u` for every `t`
prime to `N`, then the Gauss monomial is a root of unity times `q^u`: divided by `q^u` it is an
algebraic integer of absolute value `1` at every complex embedding. -/
theorem exists_pow_eq_of_sum_weight [NumberField K] (p : ℕ) [hp : Fact p.Prime] [CharP F p] {f : ℕ}
    (hf : Fintype.card F = p ^ f) {ζ : K} (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1))
    {ψ : AddChar F K} (hψ : ψ.IsPrimitive) {χ : MulChar F K} {N : ℕ} (hN : 1 < N)
    (hχ : orderOf χ = N) (S : Finset ι') (r : ι' → ℕ) (hr : ∀ j ∈ S, ¬ N ∣ r j) (m : ι' → ℤ) (u : ℤ)
    (h : ∀ t : ℕ, t.Coprime N →
      ∑ i ∈ range f, ∑ j ∈ S, (m j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) = f * u) :
    ∃ n : ℕ, 0 < n ∧
      (∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ m j) ^ n = ((Fintype.card F : K) ^ u) ^ n := by
  have h1q := Fintype.one_lt_card (α := F)
  have hQ : (Fintype.card F : K) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have hNd : N ∣ Fintype.card F - 1 := by
    rw [← hχ]; exact orderOf_dvd_of_pow_eq_one (mulChar_pow_card_sub_one χ)
  have hq : 2 < Fintype.card F := by have := Nat.le_of_dvd (by omega) hNd; omega
  have hne : ∀ j ∈ S, χ ^ r j ≠ 1 := fun j hj h1 => hr j hj (hχ ▸ orderOf_dvd_of_pow_eq_one h1)
  set G := ∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ m j with hG
  have hpp : ((p : ℚ) - 1) ≠ 0 := by
    have : (1 : ℚ) < p := by exact_mod_cast hp.out.one_lt
    linarith
  have hf0 : f ≠ 0 := by rintro rfl; rw [pow_zero] at hf; omega
  -- integrality
  have hint : IsIntegral ℤ (G / (Fintype.card F : K) ^ u) := by
    have h1 := IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one
      (R := NumberField.RingOfIntegers K) K (G / (Fintype.card F : K) ^ u) fun P => ?_
    · obtain ⟨y, hy⟩ := h1
      rw [← hy]; exact NumberField.RingOfIntegers.isIntegral_coe y
    set B := (P.valuation K).valuationSubring with hB
    suffices h2 : B.valuation (G / (Fintype.card F : K) ^ u) = 1 from
      (B.valuation_le_one_iff _).mp h2.le
    rw [map_div₀, map_zpow₀]
    by_cases hpB : residue B (p : B) = 0
    · obtain ⟨ι, τ, k, t, H, hco, hk, hχτ⟩ := exists_index p hζ hχ B hpB
      obtain ⟨γ, h0, h1, h2, E, hE1, hE2⟩ :=
        valuation_monomial p hf hq B H hψ (by omega : 0 < N) hk hχτ S r m
      rw [h t hco] at hE2
      have h5 : E = ((p - 1) * f : ℕ) * u := by
        have : (E : ℚ) = (((p - 1) * f : ℕ) * u : ℤ) := by
          rw [hE2]; push_cast [Nat.cast_sub hp.out.one_lt.le]; ring
        exact_mod_cast this
      rw [hG, hE1, h2, ← zpow_mul, h5, div_self (zpow_ne_zero _ h0)]
    · have hpu := (residue_ne_zero_iff_isUnit _).mp hpB
      have hqu : B.valuation (Fintype.card F : K) = 1 := by
        have h3 := (B.valuation_eq_one_iff _).mp hpu
        have h4 : B.valuation (p : K) = 1 := by simpa using h3
        rw [hf, Nat.cast_pow, map_pow, h4, one_pow]
      have hle : ∀ (χ' : MulChar F K) (ψ' : AddChar F K), B.valuation (gaussSum χ' ψ') ≤ 1 :=
        fun χ' ψ' => (B.valuation_le_one_iff _).mpr
          (B.sum_mem fun x _ => B.mul_mem _ _ (mulChar_mem B χ' x) (addChar_mem B ψ' x))
      have hg1 : ∀ j ∈ S, B.valuation (gaussSum (χ ^ r j) ψ) = 1 := fun j hj => by
        have h3 := congrArg B.valuation (gaussSum_mul_gaussSum_eq_card (hne j hj) hψ)
        rw [map_mul, hqu] at h3
        refine le_antisymm (hle _ _) ?_
        rw [← h3]
        exact mul_le_of_le_one_right' (hle _ _)
      rw [hqu, one_zpow, div_one, hG, map_prod]
      refine prod_eq_one fun j hj => ?_
      rw [map_zpow₀, hg1 j hj, one_zpow]
  -- the sum of the exponents is `2u`
  have hsum : ((∑ j ∈ S, m j : ℤ) : ℚ) = 2 * u := by
    have h1 := h 1 (Nat.coprime_one_left N)
    have h2 := h (N - 1) ((Nat.coprime_self_sub_left hN.le).mpr (Nat.coprime_one_left N))
    have hcop : ∀ i, (p ^ i).Coprime N := fun i => by
      refine Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd hp.out).mpr fun h3 => ?_)
      have h4 : p ∣ Fintype.card F := hf ▸ dvd_pow_self p hf0
      have h5 := Nat.dvd_sub h4 (h3.trans hNd)
      rw [Nat.sub_sub_self h1q.le] at h5
      exact hp.out.one_lt.ne' (Nat.dvd_one.mp h5)
    have h3 : ∑ i ∈ range f, ((∑ j ∈ S, m j : ℤ) : ℚ) = f * u + f * u := by
      refine Eq.trans ?_ (congrArg₂ (· + ·) h1 h2)
      beta_reduce
      rw [← sum_add_distrib]
      refine sum_congr rfl fun i _ => ?_
      rw [← sum_add_distrib, Int.cast_sum]
      refine sum_congr rfl fun j hj => ?_
      have h4 := fract_add_fract_neg' hN (hr j hj) (a := p ^ i) (b := p ^ i * (N - 1)) (hcop i)
        ⟨p ^ i, by
          obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
          rw [Nat.add_sub_cancel]; ring⟩
      rw [← mul_add]
      push_cast at h4 ⊢
      rw [one_mul, ← mul_assoc, h4, mul_one]
    rw [sum_const, card_range, nsmul_eq_mul] at h3
    refine mul_left_cancel₀ (Nat.cast_ne_zero.mpr hf0 : (f : ℚ) ≠ 0) ?_
    rw [h3]; ring
  have hsum' : ∑ j ∈ S, m j = 2 * u := by exact_mod_cast hsum
  -- absolute values
  have hnorm : ∀ φ : K →+* ℂ, ‖φ (G / (Fintype.card F : K) ^ u)‖ = 1 := fun φ => by
    have hinj := φ.injective
    have hψ' : ((φ : K →* ℂ).compAddChar ψ).IsPrimitive := fun a ha h3 => hψ ha (by
      ext x
      have h4 := DFunLike.congr_fun h3 x
      exact hinj (h4.trans (map_one φ).symm))
    have h1 : ∀ j ∈ S, ‖φ (gaussSum (χ ^ r j) ψ)‖ ^ 2 = Fintype.card F := fun j hj => by
      rw [← gaussSum_map φ]
      refine norm_gaussSum_sq (fun h3 => hne j hj ?_) hψ'
      ext x
      have h4 := DFunLike.congr_fun h3 (x : F)
      rw [MulChar.ringHomComp_apply, MulChar.one_apply_coe] at h4
      rw [MulChar.one_apply_coe]
      exact hinj (h4.trans (map_one φ).symm)
    have h2 : ‖φ G‖ ^ 2 = ((Fintype.card F : ℝ) ^ u) ^ 2 := by
      rw [hG, map_prod, norm_prod, ← prod_pow]
      have h3 : ∀ j ∈ S, ‖φ (gaussSum (χ ^ r j) ψ ^ m j)‖ ^ 2 = (Fintype.card F : ℝ) ^ m j :=
        fun j hj => by
          rw [map_zpow₀, norm_zpow, ← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast,
            h1 j hj]
      rw [prod_congr rfl h3, ← zpow_natCast ((Fintype.card F : ℝ) ^ u), ← zpow_mul]
      have h4 : (Fintype.card F : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
      rw [show u * ((2 : ℕ) : ℤ) = ∑ j ∈ S, m j by rw [hsum']; push_cast; ring]
      clear hsum hsum' hG h3 h hne hr h1 hint
      induction S using Finset.cons_induction with
      | empty => simp
      | cons a S ha ih => rw [prod_cons, sum_cons, zpow_add₀ h4, ih]
    have h5 : ‖φ G‖ = (Fintype.card F : ℝ) ^ u :=
      (pow_left_inj₀ (norm_nonneg _) (by positivity) two_ne_zero).mp h2
    rw [map_div₀, norm_div, h5, map_zpow₀, map_natCast, norm_zpow, Complex.norm_natCast]
    exact div_self (zpow_ne_zero _ (Nat.cast_ne_zero.mpr Fintype.card_ne_zero))
  obtain ⟨n, hn, hx⟩ := NumberField.Embeddings.pow_eq_one_of_norm_eq_one K ℂ hint hnorm
  refine ⟨n, hn, ?_⟩
  rw [div_pow, div_eq_one_iff_eq (pow_ne_zero _ (zpow_ne_zero _ hQ))] at hx
  exact hx

end Stickelberger

namespace Stickelberger
variable {F : Type*} [Field F] [Fintype F] {K : Type*} [Field K] {ι' : Type*}

/-- **The criterion of Stickelberger for Gauss monomials.** Let `χ` be a multiplicative character of
order `N` of a field with `q = p^f` elements, `ψ` a primitive additive character, `r_j` integers not
divisible by `N`. The monomial `∏_j g(χ^{r_j}, ψ)^{m_j}` is a root of unity times `q^u` if and only if
`Σ_{i<f} Σ_j m_j ⟨p^i t r_j / N⟩ = f u` for every `t` prime to `N`. -/
theorem gauss_monomial_iff [CharZero K] (p : ℕ) [hp : Fact p.Prime] [CharP F p] {f : ℕ}
    (hf : Fintype.card F = p ^ f) {ζ : K} (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1))
    {ψ : AddChar F K} (hψ : ψ.IsPrimitive) {χ : MulChar F K} {N : ℕ}
    (hχ : orderOf χ = N) (S : Finset ι') (r : ι' → ℕ) (hr : ∀ j ∈ S, ¬ N ∣ r j) (m : ι' → ℤ)
    (u : ℤ) :
    (∃ n : ℕ, 0 < n ∧
      (∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ m j) ^ n = ((Fintype.card F : K) ^ u) ^ n) ↔
    ∀ t : ℕ, t.Coprime N →
      ∑ i ∈ range f, ∑ j ∈ S, (m j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) = f * u := by
  have h1q := Fintype.one_lt_card (α := F)
  have hf0 : f ≠ 0 := by rintro rfl; rw [pow_zero] at hf; omega
  have hNpos : 0 < N := by
    rw [← hχ]
    exact orderOf_pos_iff.mpr (isOfFinOrder_iff_pow_eq_one.mpr
      ⟨_, by omega, mulChar_pow_card_sub_one χ⟩)
  rcases S.eq_empty_or_nonempty with rfl | ⟨j₀, hj₀⟩
  · simp only [prod_empty, sum_empty, sum_const_zero, one_pow]
    constructor
    · rintro ⟨n, hn, h⟩ t -
      have h1 : u * n = 0 := by
        rw [← zpow_natCast, ← zpow_mul, eq_comm] at h
        have h2 : ((Fintype.card F : ℚ)) ^ (u * n) = 1 := by
          have h3 : ((((Fintype.card F : ℚ)) ^ (u * n) : ℚ) : K) = ((1 : ℚ) : K) := by
            push_cast; exact h
          exact_mod_cast h3
        exact (zpow_eq_one_iff_right₀ (by positivity)
          (by exact_mod_cast h1q.ne')).mp h2
      have h2 : u = 0 := (mul_eq_zero.mp h1).resolve_right (Nat.cast_ne_zero.mpr hn.ne')
      rw [h2, Int.cast_zero, mul_zero]
    · intro h
      have h1 := h 1 (Nat.coprime_one_left N)
      have h2 : u = 0 := by
        exact_mod_cast (mul_eq_zero.mp h1.symm).resolve_left (Nat.cast_ne_zero.mpr hf0)
      exact ⟨1, one_pos, by rw [h2, zpow_zero, one_pow]⟩
  have hN : 1 < N := by
    by_contra h
    exact hr j₀ hj₀ ((show N = 1 by omega) ▸ one_dvd _)
  refine ⟨fun ⟨n, hn, h⟩ t ht => sum_weight_eq_of_pow_eq p hf hζ hψ hN hχ S r m u hn.ne' h ht,
    fun h => ?_⟩
  -- descend to the number field generated by the values
  let T : Set K := Set.range χ ∪ Set.range ψ ∪ {ζ}
  haveI : Finite T := (((Set.finite_range χ).union (Set.finite_range ψ)).union
    (Set.finite_singleton ζ)).to_subtype
  have hTint : ∀ x ∈ T, IsIntegral ℚ x := by
    have hroot : ∀ (x : K) (n : ℕ), 0 < n → x ^ n = 1 → IsIntegral ℚ x := fun x n hn h1 =>
      IsIntegral.of_pow hn (h1 ▸ isIntegral_one)
    rintro x ((⟨y, rfl⟩ | ⟨y, rfl⟩) | rfl)
    · by_cases hy : y = 0
      · rw [hy, MulChar.map_zero]; exact isIntegral_zero
      · exact hroot _ (Fintype.card F - 1) (by omega) (by
          rw [← map_pow, FiniteField.pow_card_sub_one_eq_one y hy, map_one])
    · exact hroot _ (Fintype.card F) (by omega) (by
        rw [← AddChar.map_nsmul_eq_pow, nsmul_eq_mul, FiniteField.cast_card_eq_zero, zero_mul,
          AddChar.map_zero_eq_one])
    · exact hroot _ _ (by omega) hζ.pow_eq_one
  let L := IntermediateField.adjoin ℚ T
  haveI : FiniteDimensional ℚ L := IntermediateField.finiteDimensional_adjoin hTint
  haveI : NumberField L := ⟨⟩
  have hsub : T ⊆ L := IntermediateField.subset_adjoin ℚ T
  let j : L →+* K := L.val.toRingHom
  have hj : Function.Injective j := j.injective
  obtain ⟨χL, hχL⟩ := exists_mulChar_lift j hj χ fun x => ⟨⟨χ x, hsub (Or.inl (Or.inl ⟨x, rfl⟩))⟩, rfl⟩
  obtain ⟨ψL, hψL⟩ := exists_addChar_lift j hj ψ fun x => ⟨⟨ψ x, hsub (Or.inl (Or.inr ⟨x, rfl⟩))⟩, rfl⟩
  have hζL : IsPrimitiveRoot (⟨ζ, hsub (Or.inr rfl)⟩ : L) (Fintype.card F - 1) :=
    IsPrimitiveRoot.of_map_of_injective (f := j) hζ hj
  have hprim : ψL.IsPrimitive := fun a ha h2 => hψ ha (by
    ext x
    have h3 := congrArg j (DFunLike.congr_fun h2 x)
    rw [← hψL]
    exact h3.trans (map_one j))
  have hord : orderOf χL = N := by
    rw [← hχ]
    refine Nat.dvd_antisymm (orderOf_dvd_of_pow_eq_one ?_) (orderOf_dvd_of_pow_eq_one ?_)
    · refine MulChar.ext fun x => ?_
      have h2 := DFunLike.congr_fun (pow_orderOf_eq_one χ) (x : F)
      rw [MulChar.pow_apply_coe, MulChar.one_apply_coe] at h2 ⊢
      refine hj ?_
      rw [map_pow, map_one, ← h2, ← hχL, MulChar.ringHomComp_apply]
    · rw [← hχL, MulChar.ringHomComp_pow, pow_orderOf_eq_one, MulChar.ringHomComp_one]
  obtain ⟨n, hn, h2⟩ := exists_pow_eq_of_sum_weight p hf hζL hprim hN hord S r hr m u h
  refine ⟨n, hn, ?_⟩
  have h3 := congrArg j h2
  rw [map_pow, map_prod, map_pow, map_zpow₀, map_natCast] at h3
  rw [← h3]
  congr 1
  refine prod_congr rfl fun i _ => ?_
  rw [map_zpow₀, ← gaussSum_map, ← MulChar.ringHomComp_pow, hχL, hψL]

end Stickelberger
