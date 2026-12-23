import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
import Mathlib.FieldTheory.IntermediateField.Adjoin.Algebra
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
import Mathlib.NumberTheory.NumberField.Basic
import Mathlib.NumberTheory.NumberField.InfinitePlace.Embeddings
import Mathlib.RingTheory.DedekindDomain.AdicValuation
import Mathlib.RingTheory.Valuation.ValuationSubring
import MathlibExt.Stickelberger.Exponents

/-!
# When a Gauss monomial is a root of unity times a power of `q`

`gauss_monomial_iff`: two monomials `q^u ∏_j g(χ^{r_j}, ψ)^{a_j}` agree up to a root of unity if and only
if their exponents `f u + Σ_{i<f} Σ_j a_j ⟨p^i t r_j / N⟩` agree for every `t` prime to `N`, the order
of `χ`. The
average over the powers of `p` is needed: over the field with `16` elements all Gauss sums of
characters of order `5` equal `4`, although `t ↦ ⟨t/5⟩` is not constant.

If the condition holds, the two sides are associated at every prime and have the same absolute value at
every complex embedding. By Kronecker's theorem their quotient is a root of unity
(`exists_pow_eq_pow`).
-/

set_option autoImplicit false
open Finset

namespace Stickelberger
open IsLocalRing
universe u

/-- `exists_pow_eq_pow` for a domain contained in a number field. -/
theorem exists_pow_eq_pow_of_numberField {R : Type u} [CommRing R] [IsDomain R]
    [Algebra.IsIntegral ℤ R] {x y : R} (hy : y ≠ 0)
    (hL : ∃ (L : Type u) (_ : Field L) (_ : NumberField L) (j : R →+* L), Function.Injective j)
    (h1 : ∀ (O : Type u) [CommRing O] [IsDomain O] [IsLocalRing O] (i : R →+* O),
      Function.Injective i → Associated (i x) (i y))
    (h2 : ∀ φ : R →+* ℂ, Function.Injective φ → ‖φ x‖ = ‖φ y‖) :
    ∃ n : ℕ, 0 < n ∧ x ^ n = y ^ n := by
  obtain ⟨L, _, _, jL, hjL⟩ := hL
  have hintL : ∀ r : R, IsIntegral ℤ (jL r) := fun r =>
    ((Algebra.IsIntegral.isIntegral r : IsIntegral ℤ r).map jL.toIntAlgHom : IsIntegral ℤ (jL r))
  have hy0 : jL y ≠ 0 := fun h => hy (hjL (h.trans (map_zero jL).symm))
  have hz : IsIntegral ℤ (jL x / jL y) := by
    obtain ⟨w, hw⟩ := IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one
      (R := NumberField.RingOfIntegers L) L (jL x / jL y) fun P => by
        set B := (P.valuation L).valuationSubring
        suffices h3 : B.valuation (jL x / jL y) = 1 from (B.valuation_le_one_iff _).mp h3.le
        have hB : ∀ r, jL r ∈ B := fun r => by
          exact (Valuation.mem_valuationSubring_iff _ _).mpr
            (P.valuation_le_one (⟨jL r, hintL r⟩ : NumberField.RingOfIntegers L))
        obtain ⟨c, hc⟩ := h1 B (jL.codRestrict B.toSubring hB) fun a b h =>
          hjL (congrArg Subtype.val h)
        have h4 : jL x * ((c : B) : L) = jL y := congrArg Subtype.val hc
        have h5 : B.valuation ((c : B) : L) = 1 := (B.valuation_eq_one_iff _).mp c.isUnit
        have h6 := congrArg B.valuation h4
        rw [map_mul, h5, mul_one] at h6
        rw [map_div₀, h6, div_self ((map_ne_zero _).mpr hy0)]
    rw [← hw]; exact NumberField.RingOfIntegers.isIntegral_coe w
  obtain ⟨n, hn, h3⟩ := NumberField.Embeddings.pow_eq_one_of_norm_eq_one L ℂ hz fun φ => by
    rw [map_div₀, norm_div, show ‖φ (jL x)‖ = ‖φ (jL y)‖ from
      h2 (φ.comp jL) (φ.injective.comp hjL), div_self (norm_ne_zero_iff.mpr ((map_ne_zero φ).mpr hy0))]
  refine ⟨n, hn, hjL ?_⟩
  rw [div_pow, div_eq_one_iff_eq (pow_ne_zero _ hy0)] at h3
  rw [map_pow, map_pow, h3]

/-- **Kronecker's theorem for two algebraic integers.** Let `R` be a domain of characteristic `0`,
finite over `ℤ`, and `x, y ∈ R` with `y ≠ 0`. If `x` and `y` are associated in every local domain
that contains `R`, and have the same absolute value at every embedding of `R` in `ℂ`, then
`x^n = y^n` for some `n > 0`. -/
theorem exists_pow_eq_pow {R : Type u} [CommRing R] [IsDomain R] [CharZero R] [Module.Finite ℤ R]
    {x y : R} (hy : y ≠ 0)
    (h1 : ∀ (O : Type u) [CommRing O] [IsDomain O] [IsLocalRing O] (i : R →+* O),
      Function.Injective i → Associated (i x) (i y))
    (h2 : ∀ φ : R →+* ℂ, Function.Injective φ → ‖φ x‖ = ‖φ y‖) :
    ∃ n : ℕ, 0 < n ∧ x ^ n = y ^ n := by
  obtain ⟨K, _, j, hj⟩ := exists_field_embedding R
  haveI : CharZero K := charZero_of_injective_ringHom hj
  have hint : ∀ r : R, IsIntegral ℤ (j r) := fun r =>
    ((Algebra.IsIntegral.isIntegral r : IsIntegral ℤ r).map j.toIntAlgHom : IsIntegral ℤ (j r))
  obtain ⟨s, hs⟩ := (Module.Finite.fg_top : (⊤ : Submodule ℤ R).FG)
  let L := IntermediateField.adjoin ℚ (j '' s)
  haveI : Finite (j '' (s : Set R)) := (s.finite_toSet.image j).to_subtype
  haveI : FiniteDimensional ℚ L := IntermediateField.finiteDimensional_adjoin (by
    rintro _ ⟨r, -, rfl⟩; exact (hint r).tower_top)
  haveI : NumberField L := ⟨⟩
  have hmem : ∀ r : R, j r ∈ L := fun r => by
    have h3 : r ∈ Submodule.span ℤ (s : Set R) := hs ▸ Submodule.mem_top
    induction h3 using Submodule.span_induction with
    | mem r hr => exact IntermediateField.subset_adjoin ℚ _ ⟨r, hr, rfl⟩
    | zero => rw [map_zero]; exact L.zero_mem
    | add a b _ _ ha hb => rw [map_add]; exact L.add_mem ha hb
    | smul n a _ ha => rw [map_zsmul]; exact zsmul_mem ha n
  let jL : R →+* L := j.codRestrict L.toSubring hmem
  have hjL : Function.Injective jL := fun a b h => hj (congrArg Subtype.val h)
  exact exists_pow_eq_pow_of_numberField hy ⟨L, inferInstance, inferInstance, jL, hjL⟩ h1 h2

variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F] {ι' : Type*}

/-- The absolute value of a Gauss sum of a nontrivial character. -/
theorem norm_gaussSum_sq {χ : MulChar F ℂ} (hχ : χ ≠ 1) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) :
    ‖gaussSum χ ψ‖ ^ 2 = Fintype.card F := by
  obtain ⟨_, rfl⟩ := exists_field F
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

/-- A local domain of residue characteristic `p` realises `χ` as a power of an inverse Teichmüller character. -/
theorem exists_index {O : Type*} [CommRing O] [IsDomain O] [IsLocalRing O] (p : ℕ)
    [hp : Fact p.Prime] [CharP F p] {ζ : O} (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1))
    {χ : MulChar F O} {N : ℕ} (hχ : orderOf χ = N) (hpB : residue O (p : O) = 0) :
    ∃ (ι : F →+* ResidueField O) (τ : MulChar F O) (k t : ℕ),
      InverseTeichmuller (residue O) ι τ ∧ t.Coprime N ∧ k * N = t * (Fintype.card F - 1) ∧
        χ = τ ^ k := by
  obtain ⟨_, rfl⟩ := exists_field F
  have h1q := Fintype.one_lt_card (α := F)
  haveI : NeZero (Fintype.card F - 1) := ⟨by omega⟩
  obtain ⟨zu, hzu⟩ : IsUnit ζ := hζ.isUnit (by omega)
  have hzu' : IsPrimitiveRoot zu (Fintype.card F - 1) :=
    IsPrimitiveRoot.coe_units_iff.mp (hzu ▸ hζ)
  have hinv : IsPrimitiveRoot ((zu⁻¹ : Oˣ) : O) (Fintype.card F - 1) :=
    IsPrimitiveRoot.coe_units_iff.mpr hzu'.inv
  obtain ⟨ι, g, hg, hι⟩ := exists_embedding p hpB hζ
  obtain ⟨τ, H, h2⟩ := exists_inverseTeichmuller ι hg zu hzu'.pow_eq_one (hι.trans (by rw [hzu]))
  have h3 : χ g ^ (Fintype.card F - 1) = 1 := by
    rw [← MulChar.pow_apply_coe, mulChar_pow_card_sub_one, MulChar.one_apply_coe]
  obtain ⟨k, -, hk⟩ := hinv.eq_pow_of_pow_eq_one h3
  have hχτ : χ = τ ^ k := by
    refine (MulChar.eq_iff hg _ _).mpr ?_
    rw [MulChar.pow_apply_coe, h2, hk]
  have hpow : ∀ a : ℕ, χ ^ a = 1 ↔ (Fintype.card F - 1) ∣ k * a := fun a => by
    rw [hχτ, ← pow_mul, MulChar.eq_iff hg, MulChar.pow_apply_coe, h2, MulChar.one_apply_coe]
    exact hinv.pow_eq_one_iff_dvd _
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

/-- Equal exponents make two Gauss monomials associated in every local domain that contains the
values of the characters. -/
theorem associated_of_sum_weight {O : Type*} [CommRing O] [IsDomain O] [IsLocalRing O] [CharZero O]
    (p : ℕ) [hp : Fact p.Prime] [CharP F p] {f : ℕ} (hf : Fintype.card F = p ^ f)
    {ζ : O} (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1)) {ψ : AddChar F O} (hψ : ψ.IsPrimitive)
    {χ : MulChar F O} {N : ℕ} (hN : 1 < N) (hχ : orderOf χ = N) (S : Finset ι') (r : ι' → ℕ)
    (hr : ∀ j ∈ S, ¬ N ∣ r j) (a b : ι' → ℕ) (u v : ℕ)
    (h : ∀ t : ℕ, t.Coprime N →
      ∑ i ∈ range f, ∑ j ∈ S, (a j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) + f * u
        = ∑ i ∈ range f, ∑ j ∈ S, (b j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) + f * v) :
    Associated ((∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ a j) * (Fintype.card F : O) ^ u)
      ((∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ b j) * (Fintype.card F : O) ^ v) := by
  obtain ⟨_, rfl⟩ := exists_field F
  have h1q := Fintype.one_lt_card (α := F)
  have hNd : N ∣ Fintype.card F - 1 := by
    rw [← hχ]; exact orderOf_dvd_of_pow_eq_one (mulChar_pow_card_sub_one χ)
  have hq : 2 < Fintype.card F := by have := Nat.le_of_dvd (by omega) hNd; omega
  by_cases hpB : residue O (p : O) = 0
  · obtain ⟨ι, τ, k, t, H, hco, hk, rfl⟩ := exists_index p hζ hχ hpB
    exact (associated_monomial_iff p hf hq H hψ (by omega) hk S r a b u v).mpr (h t hco)
  · have hqu : IsUnit (Fintype.card F : O) := by
      rw [hf, Nat.cast_pow]; exact ((residue_ne_zero_iff_isUnit _).mp hpB).pow f
    have hu : ∀ (c : ι' → ℕ) (w : ℕ),
        IsUnit ((∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ c j) * (Fintype.card F : O) ^ w) := fun c w => by
      refine IsUnit.mul ((IsUnit.prod_iff).mpr fun j hj => IsUnit.pow _ ?_) (hqu.pow w)
      have h3 := gaussSum_mul_gaussSum_eq_card
        (fun h1 => hr j hj (hχ ▸ orderOf_dvd_of_pow_eq_one h1) : χ ^ r j ≠ 1) hψ
      exact isUnit_of_mul_isUnit_left (h3 ▸ hqu)
    exact ((associated_one_iff_isUnit).mpr (hu a u)).trans
      ((associated_one_iff_isUnit).mpr (hu b v)).symm

/-- Equal exponents give two Gauss monomials the same absolute value. -/
theorem norm_eq_of_sum_weight (p : ℕ) [hp : Fact p.Prime] [CharP F p] {f : ℕ}
    (hf : Fintype.card F = p ^ f) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive)
    {χ : MulChar F ℂ} {N : ℕ} (hN : 1 < N) (hχ : orderOf χ = N) (S : Finset ι') (r : ι' → ℕ)
    (hr : ∀ j ∈ S, ¬ N ∣ r j) (a b : ι' → ℕ) (u v : ℕ)
    (h : ∀ t : ℕ, t.Coprime N →
      ∑ i ∈ range f, ∑ j ∈ S, (a j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) + f * u
        = ∑ i ∈ range f, ∑ j ∈ S, (b j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) + f * v) :
    ‖(∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ a j) * (Fintype.card F : ℂ) ^ u‖
      = ‖(∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ b j) * (Fintype.card F : ℂ) ^ v‖ := by
  obtain ⟨_, rfl⟩ := exists_field F
  have h1q := Fintype.one_lt_card (α := F)
  have hNd : N ∣ Fintype.card F - 1 := by
    rw [← hχ]; exact orderOf_dvd_of_pow_eq_one (mulChar_pow_card_sub_one χ)
  have hf0 : f ≠ 0 := by rintro rfl; rw [pow_zero] at hf; omega
  have hcop : ∀ i, (p ^ i).Coprime N := fun i => by
    refine Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd hp.out).mpr fun h3 => ?_)
    have h4 : p ∣ Fintype.card F := hf ▸ dvd_pow_self p hf0
    have h5 := Nat.dvd_sub h4 (h3.trans hNd)
    rw [Nat.sub_sub_self h1q.le] at h5
    exact hp.out.one_lt.ne' (Nat.dvd_one.mp h5)
  -- the exponents at `1` and `-1` add up to the sum of the exponents of the Gauss sums
  have hs : ∀ c : ι' → ℕ,
      (∑ i ∈ range f, ∑ j ∈ S, (c j : ℚ) * Int.fract ((p : ℚ) ^ i * ((1 : ℕ) * (r j / N))))
      + ∑ i ∈ range f, ∑ j ∈ S, (c j : ℚ) * Int.fract ((p : ℚ) ^ i * ((N - 1 : ℕ) * (r j / N)))
      = f * ((∑ j ∈ S, c j : ℕ) : ℚ) := fun c => by
    rw [← sum_add_distrib, ← nsmul_eq_mul, ← card_range f, ← sum_const, card_range]
    refine sum_congr rfl fun i _ => ?_
    rw [← sum_add_distrib, Nat.cast_sum]
    refine sum_congr rfl fun j hj => ?_
    have h4 := fract_add_fract_neg' hN (hr j hj) (a := p ^ i) (b := p ^ i * (N - 1)) (hcop i)
      ⟨p ^ i, by
        obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
        rw [Nat.add_sub_cancel]; ring⟩
    rw [← mul_add]
    push_cast at h4 ⊢
    rw [one_mul, ← mul_assoc, h4, mul_one]
  have hexp : ∑ j ∈ S, a j + 2 * u = ∑ j ∈ S, b j + 2 * v := by
    have e1 := h 1 (Nat.coprime_one_left N)
    have e2 := h (N - 1) ((Nat.coprime_self_sub_left hN.le).mpr (Nat.coprime_one_left N))
    have e3 : (f : ℚ) * ((∑ j ∈ S, a j + 2 * u : ℕ) : ℚ) = f * ((∑ j ∈ S, b j + 2 * v : ℕ) : ℚ) := by
      rw [Nat.cast_add, Nat.cast_add, mul_add, mul_add, ← hs a, ← hs b]
      push_cast at e1 e2 ⊢
      linear_combination e1 + e2
    exact_mod_cast mul_left_cancel₀ (Nat.cast_ne_zero.mpr hf0 : (f : ℚ) ≠ 0) e3
  have hsq : ∀ (c : ι' → ℕ) (w : ℕ),
      ‖(∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ c j) * (Fintype.card F : ℂ) ^ w‖ ^ 2
        = (Fintype.card F : ℝ) ^ (∑ j ∈ S, c j + 2 * w) := fun c w => by
    rw [norm_mul, mul_pow, norm_pow, Complex.norm_natCast, ← pow_mul, mul_comm w, pow_add, norm_prod,
      ← prod_pow, ← prod_pow_eq_pow_sum]
    congr 1
    refine prod_congr rfl fun j hj => ?_
    rw [norm_pow, ← pow_mul, mul_comm, pow_mul,
      norm_gaussSum_sq (fun h1 => hr j hj (hχ ▸ orderOf_dvd_of_pow_eq_one h1)) hψ]
  refine (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp ?_
  rw [hsq, hsq, hexp]

/-- **The criterion of Stickelberger for Gauss monomials.** Let `χ` be a multiplicative character of
order `N` of a field with `q = p^f` elements, `ψ` a primitive additive character, `r_j` integers not
divisible by `N`. The monomials `q^u ∏_j g(χ^{r_j}, ψ)^{a_j}` and `q^v ∏_j g(χ^{r_j}, ψ)^{b_j}` agree
up to a root of unity if and only if their exponents agree for every `t` prime to `N`. -/
theorem gauss_monomial_iff {D : Type u} [CommRing D] [IsDomain D] [CharZero D] (p : ℕ)
    [hp : Fact p.Prime] [CharP F p] {f : ℕ} (hf : Fintype.card F = p ^ f)
    {ζ : D} (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1)) {ψ : AddChar F D} (hψ : ψ.IsPrimitive)
    {χ : MulChar F D} {N : ℕ} (hχ : orderOf χ = N) (S : Finset ι') (r : ι' → ℕ)
    (hr : ∀ j ∈ S, ¬ N ∣ r j) (a b : ι' → ℕ) (u v : ℕ) :
    (∃ n : ℕ, 0 < n ∧ ((∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ a j) * (Fintype.card F : D) ^ u) ^ n
      = ((∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ b j) * (Fintype.card F : D) ^ v) ^ n) ↔
    ∀ t : ℕ, t.Coprime N →
      ∑ i ∈ range f, ∑ j ∈ S, (a j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) + f * u
        = ∑ i ∈ range f, ∑ j ∈ S, (b j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) + f * v := by
  obtain ⟨_, rfl⟩ := exists_field F
  have h1q := Fintype.one_lt_card (α := F)
  have hf0 : f ≠ 0 := by rintro rfl; rw [pow_zero] at hf; omega
  have hNpos : 0 < N := by
    rw [← hχ]
    exact orderOf_pos_iff.mpr (isOfFinOrder_iff_pow_eq_one.mpr
      ⟨_, by omega, mulChar_pow_card_sub_one χ⟩)
  rcases S.eq_empty_or_nonempty with rfl | ⟨j₀, hj₀⟩
  · simp only [prod_empty, sum_empty, sum_const_zero, one_mul, zero_add]
    constructor
    · rintro ⟨n, hn, h⟩ t -
      have h1 : Fintype.card F ^ (u * n) = Fintype.card F ^ (v * n) := by
        rw [← pow_mul, ← pow_mul] at h; exact_mod_cast h
      rw [Nat.eq_of_mul_eq_mul_right hn (Nat.pow_right_injective h1q h1)]
    · intro h
      have h1 := mul_left_cancel₀ (Nat.cast_ne_zero.mpr hf0) (h 1 (Nat.coprime_one_left N))
      exact ⟨1, one_pos, by rw [Nat.cast_injective h1]⟩
  have hN : 1 < N := by
    by_contra h
    exact hr j₀ hj₀ ((show N = 1 by omega) ▸ one_dvd _)
  refine ⟨fun ⟨n, hn, h⟩ t ht => sum_weight_eq_of_pow_eq p hf hζ hψ hN hχ S r a b u v hn.ne' h ht,
    fun h => ?_⟩
  -- descend to the ring generated by the values
  obtain ⟨T, hT, hT1, hT2, hT3, hTint⟩ : ∃ T : Set D, T.Finite ∧ (∀ x, χ x ∈ T) ∧ (∀ x, ψ x ∈ T) ∧
      ζ ∈ T ∧ ∀ x ∈ T, IsIntegral ℤ x := by
    refine ⟨Set.range χ ∪ Set.range ψ ∪ {ζ}, ((Set.finite_range χ).union
      (Set.finite_range ψ)).union (Set.finite_singleton ζ), fun x => Or.inl (Or.inl ⟨x, rfl⟩),
      fun x => Or.inl (Or.inr ⟨x, rfl⟩), Or.inr rfl, ?_⟩
    rintro x ((⟨y, rfl⟩ | ⟨y, rfl⟩) | rfl)
    · obtain ⟨χ', rfl⟩ := exists_mulChar_integral χ; exact (χ' y).2
    · obtain ⟨ψ', rfl⟩ := exists_addChar_integral ψ; exact (ψ' y).2
    · exact hζ.isIntegral (by omega)
  haveI : Module.Finite ℤ (Algebra.adjoin ℤ T) :=
    Algebra.finite_adjoin_of_finite_of_isIntegral hT hTint
  have hsub : T ⊆ Algebra.adjoin ℤ T := Algebra.subset_adjoin
  obtain ⟨j, hjv⟩ : ∃ j : Algebra.adjoin ℤ T →+* D, ∀ x, j x = x :=
    ⟨(Algebra.adjoin ℤ T).val.toRingHom, fun _ => rfl⟩
  have hj : Function.Injective j := fun x y h => Subtype.ext (by rwa [hjv, hjv] at h)
  obtain ⟨χR, rfl⟩ := exists_mulChar_lift j hj χ fun x => ⟨⟨χ x, hsub (hT1 x)⟩, hjv _⟩
  obtain ⟨ψR, rfl⟩ := exists_addChar_lift j hj ψ fun x => ⟨⟨ψ x, hsub (hT2 x)⟩, hjv _⟩
  obtain ⟨ζR, rfl⟩ : ∃ z, j z = ζ := ⟨⟨ζ, hsub hT3⟩, hjv _⟩
  rw [isPrimitive_iff_comp _ hj] at hψ
  rw [orderOf_ringHomComp _ hj] at hχ
  replace hζ := IsPrimitiveRoot.of_map_of_injective (f := j) hζ hj
  have hy : (∏ i ∈ S, gaussSum (χR ^ r i) ψR ^ b i) * (Fintype.card F : Algebra.adjoin ℤ T) ^ v ≠ 0 := by
    have hq0 : (Fintype.card F : Algebra.adjoin ℤ T) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
    refine mul_ne_zero (prod_ne_zero_iff.mpr fun i hi => pow_ne_zero _ ?_) (pow_ne_zero _ hq0)
    exact gaussSum_ne_zero_of_nontrivial hq0
      (fun h1 => hr i hi (hχ ▸ orderOf_dvd_of_pow_eq_one h1)) hψ
  obtain ⟨n, hn, h2⟩ := exists_pow_eq_pow (R := Algebra.adjoin ℤ T)
    (x := (∏ i ∈ S, gaussSum (χR ^ r i) ψR ^ a i) * (Fintype.card F : Algebra.adjoin ℤ T) ^ u) hy
    (fun O _ _ _ i hi => by
      haveI : CharZero O := charZero_of_injective_ringHom hi
      rw [map_monomial, map_monomial]
      exact associated_of_sum_weight p hf (hζ.map_of_injective hi)
        ((isPrimitive_iff_comp i hi ψR).mpr hψ) hN ((orderOf_ringHomComp i hi χR).trans hχ) S r hr
        a b u v h)
    (fun φ hφ => by
      rw [map_monomial, map_monomial]
      exact norm_eq_of_sum_weight p hf ((isPrimitive_iff_comp φ hφ ψR).mpr hψ) hN
        ((orderOf_ringHomComp φ hφ χR).trans hχ) S r hr a b u v h)
  refine ⟨n, hn, ?_⟩
  rw [← map_monomial, ← map_monomial, ← map_pow, ← map_pow, h2]

end Stickelberger
