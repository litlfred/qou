import Mathlib.NumberTheory.GaussSum
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Analysis.Complex.Basic
import Mathlib.NumberTheory.NumberField.InfinitePlace.Embeddings

/-!
# The two sides of the Hasse–Davenport product formula have the same absolute value

Let `F` be a finite field with `q` elements, `ψ` a primitive additive character, `ρ` a
multiplicative character of order `n` and `χ` a multiplicative character with
`χ ρ^j ≠ 1` for `j < n`, all with values in `ℂ`. The Hasse–Davenport product formula says

  `∏_{j<n} g(χ ρ^j) = χ(n)^{-n} g(χ^n) ∏_{0<j<n} g(ρ^j)`.

Here we prove that both sides have absolute value `q^{n/2}` (`norm_sq_lhs`, `norm_sq_rhs`).
For characters with values in any domain `K`, the same holds after any injective
`σ : K →+* ℂ` (`norm_map_lhs_eq_norm_map_rhs`), because `σ` carries Gauss sums to Gauss sums of
the composed characters (`map_gaussSum`). So for `K` a number field, an algebraic integer `R`
with `∏_{j<n} g(χ ρ^j) = R · χ(n)^{-n} g(χ^n) ∏_{0<j<n} g(ρ^j)` is a root of unity
(`exists_pow_eq_one_of_lhs_eq_mul_rhs`, by Kronecker's theorem). Kronecker's theorem is about
number fields by nature: it needs every conjugate of `R`, and the conjugates are the images of
`R` under the embeddings `K → ℂ` only for a finite extension of `ℚ`; so that one lemma keeps
`[Field K] [NumberField K]`. `F` is a finite integral domain, hence a field (the structure is
derived, `Finite.isField_of_domain`). The input is `|g(χ)|² = q`
for `χ ≠ 1` (`gaussSum_mul_gaussSum_eq_card`), with complex conjugation acting on characters
as inversion.
-/

namespace HasseDavenport

open Finset

variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F]

/-- A finite integral domain is a field. -/
noncomputable local instance instFieldOfFiniteNorm : Field F := (Finite.isField_of_domain F).toField

/-- An additive character of a finite field takes values on the unit circle, so complex
conjugation inverts it. -/
lemma star_addChar_apply (ψ : AddChar F ℂ) (a : F) : star (ψ a) = ψ⁻¹ a := by
  have h : ψ a ^ Fintype.card F = 1 := by
    rw [← AddChar.map_nsmul_eq_pow, card_nsmul_eq_zero, AddChar.map_zero_eq_one]
  rw [AddChar.inv_apply', RCLike.star_def,
    RCLike.inv_eq_conj (Complex.norm_eq_one_of_pow_eq_one h Fintype.card_ne_zero)]

/-- A multiplicative character of a finite field has absolute value `1` at every `a ≠ 0`. -/
lemma norm_mulChar_apply (χ : MulChar F ℂ) {a : F} (ha : a ≠ 0) : ‖χ a‖ = 1 := by
  have h : χ a ^ (Fintype.card F - 1) = 1 := by
    rw [← map_pow, FiniteField.pow_card_sub_one_eq_one a ha, map_one]
  have hn : Fintype.card F - 1 ≠ 0 := by
    have := Fintype.one_lt_card (α := F); omega
  exact Complex.norm_eq_one_of_pow_eq_one h hn

/-- Complex conjugation inverts a multiplicative character of a finite field. -/
lemma star_mulChar_apply (χ : MulChar F ℂ) (a : F) : star (χ a) = χ⁻¹ a := by
  rw [MulChar.inv_apply_eq_inv']
  by_cases ha : a = 0
  · simp [ha, MulChar.map_nonunit χ not_isUnit_zero]
  · rw [RCLike.star_def, RCLike.inv_eq_conj (norm_mulChar_apply χ ha)]

/-- Complex conjugation of a Gauss sum: `conj g(χ, ψ) = g(χ⁻¹, ψ⁻¹)`. -/
lemma star_gaussSum (χ : MulChar F ℂ) (ψ : AddChar F ℂ) :
    star (gaussSum χ ψ) = gaussSum χ⁻¹ ψ⁻¹ := by
  simp only [gaussSum, star_sum, star_mul', star_mulChar_apply, star_addChar_apply]

/-- `|g(χ, ψ)|² = q` for `χ ≠ 1` and `ψ` primitive. -/
lemma norm_sq_gaussSum {χ : MulChar F ℂ} (hχ : χ ≠ 1) {ψ : AddChar F ℂ}
    (hψ : ψ.IsPrimitive) : ‖gaussSum χ ψ‖ ^ 2 = Fintype.card F := by
  have h := gaussSum_mul_gaussSum_eq_card hχ hψ
  rw [← star_gaussSum] at h
  have h2 : gaussSum χ ψ * star (gaussSum χ ψ) = ((‖gaussSum χ ψ‖ ^ 2 : ℝ) : ℂ) := by
    rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq]
  rw [h2] at h
  exact_mod_cast h

/-- The order of a multiplicative character of `F` is prime to the characteristic: it divides
`q - 1`, and `q = 0` in `F`. -/
lemma natCast_orderOf_ne_zero {R : Type*} [CommMonoidWithZero R] (ρ : MulChar F R) :
    ((orderOf ρ : ℕ) : F) ≠ 0 := by
  intro h0
  have hp : ρ ^ Nat.card Fˣ = 1 := by
    ext u
    rw [MulChar.pow_apply_coe, ← map_pow, ← Units.val_pow_eq_pow_val, pow_card_eq_one',
      Units.val_one, map_one, MulChar.one_apply_coe]
  obtain ⟨k, hk⟩ := orderOf_dvd_of_pow_eq_one hp
  rw [Nat.card_units, Nat.card_eq_fintype_card] at hk
  have hq : ((Fintype.card F : ℕ) : F) = 0 := FiniteField.cast_card_eq_zero F
  have hq1 : ((Fintype.card F - 1 : ℕ) : F) = 0 := by rw [hk, Nat.cast_mul, h0, zero_mul]
  have h1 := congrArg (Nat.cast : ℕ → F) (Nat.sub_add_cancel (Fintype.card_pos (α := F)))
  rw [Nat.cast_add, hq1, hq, zero_add, Nat.cast_one] at h1
  exact one_ne_zero h1

/-- A multiplicative character of a finite field is determined by its value at a generator
of `Fˣ`. -/
lemma mulChar_eq_of_apply_generator {K : Type*} [CommRing K] {g : Fˣ}
    (hg : ∀ y : Fˣ, y ∈ Subgroup.zpowers g) {χ χ' : MulChar F K} (h : χ g = χ' g) : χ = χ' := by
  rw [← Equiv.apply_eq_iff_eq MulChar.equivToUnitHom, MonoidHom.eq_iff_eq_on_generator hg,
    Units.ext_iff, MulChar.coe_equivToUnitHom, MulChar.coe_equivToUnitHom]
  exact h

/-- **`χ^n ≠ 1` is automatic.** If `ρ` has order `n` and no `χ ρ^j` with `j < n` is trivial,
then `χ^n ≠ 1`: the characters killed by `n` are the powers of `ρ`, since `Fˣ` is cyclic and
`ρ` sends a generator to a primitive `n`-th root of unity. -/
lemma pow_ne_one_of_mul_pow_ne_one {K : Type*} [CommRing K] [IsDomain K] {n : ℕ}
    (χ : MulChar F K) {ρ : MulChar F K} (hρ : orderOf ρ = n) (h : ∀ j < n, χ * ρ ^ j ≠ 1) :
    χ ^ n ≠ 1 := by
  intro hχ
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := Fˣ)
  have hn : 0 < n := hρ ▸ MulChar.orderOf_pos ρ
  have hprim : IsPrimitiveRoot (ρ g) n := by
    refine IsPrimitiveRoot.mk_of_lt _ hn ?_ ?_
    · rw [← MulChar.pow_apply_coe, ← hρ, pow_orderOf_eq_one, MulChar.one_apply_coe]
    · intro l hl0 hln hl
      have : ρ ^ l = 1 := mulChar_eq_of_apply_generator hg
        (by rw [MulChar.pow_apply_coe, hl, MulChar.one_apply_coe])
      exact (pow_ne_one_of_lt_orderOf hl0.ne' (hρ ▸ hln)) this
  have hχg : (χ g) ^ n = 1 := by
    rw [← MulChar.pow_apply_coe, hχ, MulChar.one_apply_coe]
  haveI : NeZero n := ⟨hn.ne'⟩
  obtain ⟨i, hi, hi'⟩ := hprim.eq_pow_of_pow_eq_one hχg
  have hχρ : χ = ρ ^ i := mulChar_eq_of_apply_generator hg (by rw [MulChar.pow_apply_coe, hi'])
  rcases Nat.eq_zero_or_pos i with rfl | hi0
  · exact h 0 hn (by simpa using hχρ)
  · apply h (n - i) (by omega)
    rw [hχρ, ← pow_add, Nat.add_sub_cancel' hi.le, ← hρ, pow_orderOf_eq_one]

/-- **The left side.** `|∏_{j<n} g(χ ρ^j)|² = q^n` when no `χ ρ^j` is trivial. -/
theorem norm_sq_lhs (n : ℕ) (χ ρ : MulChar F ℂ) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive)
    (h : ∀ j < n, χ * ρ ^ j ≠ 1) :
    ‖∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ‖ ^ 2 = (Fintype.card F : ℝ) ^ n := by
  rw [norm_prod, ← prod_pow, prod_congr rfl fun j hj => norm_sq_gaussSum (h j (mem_range.1 hj)) hψ,
    prod_const, card_range]

/-- **The right side.** `|χ(n)^{-n} g(χ^n) ∏_{0<j<n} g(ρ^j)|² = q^n` when `ρ` has order
`n` and `χ^n ≠ 1`. -/
theorem norm_sq_rhs {n : ℕ} (χ : MulChar F ℂ) {ρ : MulChar F ℂ} (hρ : orderOf ρ = n)
    (hχ : χ ^ n ≠ 1) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) :
    ‖(χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ‖ ^ 2 =
      (Fintype.card F : ℝ) ^ n := by
  have hn : 0 < n := hρ ▸ MulChar.orderOf_pos ρ
  have hn0 : (n : F) ≠ 0 := hρ ▸ natCast_orderOf_ne_zero ρ
  rw [norm_mul, norm_mul, norm_pow, norm_mulChar_apply _ hn0, one_pow, one_mul, mul_pow,
    norm_sq_gaussSum hχ hψ, norm_prod, ← prod_pow,
    prod_congr rfl fun j hj => norm_sq_gaussSum (pow_ne_one_of_lt_orderOf
      (by have := (mem_Ico.1 hj).1; omega) (hρ ▸ (mem_Ico.1 hj).2)) hψ,
    prod_const, Nat.card_Ico, ← pow_succ', Nat.sub_add_cancel hn]

/-- A ring homomorphism carries a Gauss sum to the Gauss sum of the composed characters. -/
lemma map_gaussSum {R K R' : Type*} [CommRing R] [Fintype R] [CommRing K] [CommRing R']
    (σ : K →+* R') (χ : MulChar R K) (ψ : AddChar R K) :
    σ (gaussSum χ ψ) = gaussSum (χ.ringHomComp σ) (σ.toMonoidHom.compAddChar ψ) := by
  simp only [gaussSum, map_sum, map_mul, MulChar.ringHomComp_apply,
    MonoidHom.compAddChar_apply, Function.comp_apply, RingHom.toMonoidHom_eq_coe,
    MonoidHom.coe_coe]

/-- An injective ring homomorphism preserves the order of a multiplicative character. -/
lemma orderOf_ringHomComp {R K R' : Type*} [CommRing R] [CommRing K] [CommRing R']
    {σ : K →+* R'} (hσ : Function.Injective σ) (ρ : MulChar R K) :
    orderOf (ρ.ringHomComp σ) = orderOf ρ := by
  let f : MulChar R K →* MulChar R R' :=
    { toFun := (MulChar.ringHomComp · σ)
      map_one' := MulChar.ringHomComp_one σ
      map_mul' := fun a b => MulChar.ringHomComp_mul a b σ }
  exact orderOf_injective f (MulChar.injective_ringHomComp hσ) ρ

/-- **Both sides have equal absolute values under every embedding into `ℂ`.** Let the
characters take values in a domain `K`, and let `σ : K →+* ℂ` be injective. With `ρ` of order `n` and
`χ ρ^j ≠ 1` for `j < n` (the hypotheses of the product formula),
`|σ(∏_{j<n} g(χ ρ^j))| = |σ(χ(n)^{-n} g(χ^n) ∏_{0<j<n} g(ρ^j))|`; both are `q^{n/2}` by
`norm_sq_lhs` and `norm_sq_rhs` applied to the composed characters, with `χ^n ≠ 1` from
`pow_ne_one_of_mul_pow_ne_one`. For `K` a number
field, it says that every conjugate of the quotient of the two sides has absolute value `1`,
which with integrality makes the quotient a root of unity (Kronecker). -/
theorem norm_map_lhs_eq_norm_map_rhs {K : Type*} [CommRing K] [IsDomain K] {σ : K →+* ℂ}
    (hσ : Function.Injective σ)
    {n : ℕ} (χ : MulChar F K) {ρ : MulChar F K} (hρ : orderOf ρ = n)
    (h : ∀ j < n, χ * ρ ^ j ≠ 1) {ψ : AddChar F K} (hψ : ψ.IsPrimitive) :
    ‖σ (∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ)‖ =
      ‖σ ((χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ)‖ := by
  set χ' := χ.ringHomComp σ
  set ρ' := ρ.ringHomComp σ
  set ψ' := σ.toMonoidHom.compAddChar ψ
  have hl : σ (∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ) =
      ∏ j ∈ range n, gaussSum (χ' * ρ' ^ j) ψ' := by
    rw [map_prod]
    refine prod_congr rfl fun j _ => ?_
    rw [map_gaussSum, MulChar.ringHomComp_mul, MulChar.ringHomComp_pow]
  have hr : σ ((χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ) =
      (χ'⁻¹ (n : F)) ^ n * gaussSum (χ' ^ n) ψ' * ∏ j ∈ Ico 1 n, gaussSum (ρ' ^ j) ψ' := by
    rw [map_mul, map_mul, map_pow, map_prod, map_gaussSum, MulChar.ringHomComp_inv,
      MulChar.ringHomComp_apply, MulChar.ringHomComp_pow]
    congr 1
    refine prod_congr rfl fun j _ => ?_
    rw [map_gaussSum, MulChar.ringHomComp_pow]
  have hψ' : ψ'.IsPrimitive := hψ.compMulHom_of_isPrimitive (f := σ.toMonoidHom) hσ
  have hρ' : orderOf ρ' = n := (orderOf_ringHomComp hσ ρ).trans hρ
  have h' : ∀ j < n, χ' * ρ' ^ j ≠ 1 := fun j hj => by
    rw [MulChar.ringHomComp_pow, ← MulChar.ringHomComp_mul,
      MulChar.ringHomComp_ne_one_iff hσ]
    exact h j hj
  have hχ' : χ' ^ n ≠ 1 := pow_ne_one_of_mul_pow_ne_one χ' hρ' h'
  rw [hl, hr]
  refine (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 ?_
  rw [norm_sq_lhs n χ' ρ' hψ' h', norm_sq_rhs χ' hρ' hχ' hψ']

/-- **The quotient of the two sides is a root of unity, once it is integral.** Let the
characters take values in a number field `K`, with the hypotheses of
`norm_map_lhs_eq_norm_map_rhs`. If `∏_{j<n} g(χ ρ^j) = R · χ(n)^{-n} g(χ^n) ∏_{0<j<n} g(ρ^j)`
with `R` an algebraic integer, then `R^m = 1` for some `m > 0`. -/
theorem exists_pow_eq_one_of_lhs_eq_mul_rhs {K : Type*} [Field K]
    [NumberField K] {n : ℕ} (χ : MulChar F K) {ρ : MulChar F K}
    (hρ : orderOf ρ = n) (h : ∀ j < n, χ * ρ ^ j ≠ 1) {ψ : AddChar F K}
    (hψ : ψ.IsPrimitive) {R : K} (hRi : IsIntegral ℤ R)
    (hR : ∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ =
      R * ((χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ)) :
    ∃ (m : ℕ) (_ : 0 < m), R ^ m = 1 := by
  refine NumberField.Embeddings.pow_eq_one_of_norm_eq_one K ℂ hRi fun σ => ?_
  have hχ : χ ^ n ≠ 1 := pow_ne_one_of_mul_pow_ne_one χ hρ h
  have he := norm_map_lhs_eq_norm_map_rhs σ.injective χ hρ h hψ
  set r := (χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ
  have hpos : 0 < ‖σ r‖ := by
    have hsq := norm_sq_rhs (χ.ringHomComp σ) ((orderOf_ringHomComp σ.injective ρ).trans hρ)
      (by rw [MulChar.ringHomComp_pow, MulChar.ringHomComp_ne_one_iff σ.injective]; exact hχ)
      (hψ.compMulHom_of_isPrimitive (f := σ.toMonoidHom) σ.injective)
    have hq : (0 : ℝ) < (Fintype.card F : ℝ) ^ n := pow_pos (by exact_mod_cast Fintype.card_pos) n
    have hl := he
    rw [hR, map_mul, norm_mul] at hl
    by_contra hz
    have h0 : ‖σ r‖ = 0 := le_antisymm (not_lt.1 hz) (norm_nonneg _)
    have : (σ r) = 0 := norm_eq_zero.1 h0
    have hr' : σ r = (((χ.ringHomComp σ))⁻¹ (n : F)) ^ n * gaussSum ((χ.ringHomComp σ) ^ n)
        (σ.toMonoidHom.compAddChar ψ) * ∏ j ∈ Ico 1 n, gaussSum ((ρ.ringHomComp σ) ^ j)
        (σ.toMonoidHom.compAddChar ψ) := by
      simp only [r, map_mul, map_pow, map_prod, map_gaussSum, MulChar.ringHomComp_inv,
        MulChar.ringHomComp_apply, MulChar.ringHomComp_pow]
    rw [← hr', this, norm_zero] at hsq
    have : (0 : ℝ) = (Fintype.card F : ℝ) ^ n := by rw [← hsq]; norm_num
    linarith
  rw [hR, map_mul, norm_mul] at he
  exact (mul_eq_right₀ hpos.ne').1 he

/-- **The two sides scale alike when `ψ` is rescaled.** Replacing `ψ` by `ψ(a ·)` multiplies
each Gauss sum `g(η, ψ)` by `η(a)⁻¹`; the characters on the two sides have the same product
`χ^n ρ^{0+1+⋯+(n-1)}`, so the quotient of the two sides does not depend on the primitive
character `ψ`. Stated cross-multiplied, over any commutative ring. -/
theorem lhs_mul_rhs_mulShift {R : Type*} [CommRing R] (n : ℕ) (χ ρ : MulChar F R)
    (ψ : AddChar F R) (a : Fˣ) :
    (∏ j ∈ range n, gaussSum (χ * ρ ^ j) (ψ.mulShift a)) *
        ((χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ) =
      (∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ) *
        ((χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) (ψ.mulShift a) *
          ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) (ψ.mulShift a)) := by
  have hl : (∏ j ∈ range n, (χ * ρ ^ j) a) * ∏ j ∈ range n, gaussSum (χ * ρ ^ j) (ψ.mulShift a) =
      ∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ := by
    rw [← prod_mul_distrib]
    exact prod_congr rfl fun j _ => gaussSum_mulShift _ _ a
  have hr : ((χ ^ n) a * ∏ j ∈ Ico 1 n, (ρ ^ j) a) *
      ((χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) (ψ.mulShift a) *
        ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) (ψ.mulShift a)) =
      (χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ := by
    rw [← gaussSum_mulShift (χ ^ n) ψ a, ← prod_congr rfl fun j _ => gaussSum_mulShift (ρ ^ j) ψ a,
      prod_mul_distrib]
    ring
  have hc : ∏ j ∈ range n, (χ * ρ ^ j) a = (χ ^ n) a * ∏ j ∈ Ico 1 n, (ρ ^ j) a := by
    simp only [MulChar.coeToFun_mul, Pi.mul_apply, prod_mul_distrib, prod_const, card_range,
      MulChar.pow_apply_coe]
    rcases n with _ | n
    · simp
    · rw [prod_range_eq_mul_Ico _ (Nat.succ_pos n), pow_zero, one_mul]
  rw [← hl, ← hr, hc]
  ring

end HasseDavenport
