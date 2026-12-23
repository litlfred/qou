import Mathlib.Algebra.CharZero.Infinite
import Mathlib.RingTheory.LocalRing.ResidueField.Basic
import MathlibExt.Stickelberger.Teichmuller

/-!
# The exponents of a Gauss monomial

Let `O` be a local domain with an inverse Teichmüller character of the field `F` with `q = p^f`
elements, and `χ` a character of order `N`. Two monomials in the Gauss sums `g(χ^{r_j})` and `q` are
associated in `O` if and only if their exponents agree, where `g(χ^r)` has exponent
`Σ_{i<f} ⟨p^i t r / N⟩` and `q` has exponent `f` (`associated_monomial_iff`). The integer `t` depends
on `O`, and every `t` prime to `N` occurs. So an identity between two such monomials, up to a root of
unity, forces the exponents to agree for every `t` (`sum_weight_eq_of_pow_eq`).
-/

set_option autoImplicit false
open Finset

namespace Stickelberger

section Local
variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F] {O : Type*} [CommRing O] [IsDomain O]
  {κ : Type*} [CommRing κ] [IsDomain κ] {red : O →+* κ} {ι : F →+* κ} {τ : MulChar F O}

omit [IsDomain O] in
theorem mulChar_pow_card_sub_one (χ : MulChar F O) : χ ^ (Fintype.card F - 1) = 1 := by
  obtain ⟨_, rfl⟩ := exists_field F
  ext x
  rw [MulChar.pow_apply_coe, ← map_pow, ← Units.val_pow_eq_pow_val, MulChar.one_apply_coe]
  have h1 : x ^ (Fintype.card F - 1) = 1 := by
    have := pow_card_eq_one' (x := x)
    rwa [Nat.card_units, Nat.card_eq_fintype_card] at this
  rw [h1, Units.val_one, map_one]

/-- In the setting of Stickelberger's theorem, `q` is associated to `g(τ)^{(p-1)f}`, `q = p^f`. -/
theorem InverseTeichmuller.associated_card (H : InverseTeichmuller red ι τ) (p : ℕ)
    [hp : Fact p.Prime] [CharP F p] {f : ℕ} (hf : Fintype.card F = p ^ f)
    (hq : 2 < Fintype.card F) {ψ : AddChar F O} (hψ : ψ.IsPrimitive) :
    Associated (Fintype.card F : O) (gaussSum τ ψ ^ ((p - 1) * f)) := by
  obtain ⟨_, rfl⟩ := exists_field F
  have h1 : τ ^ (Fintype.card F - 2) = τ⁻¹ := by
    refine eq_inv_of_mul_eq_one_left ?_
    rw [← pow_succ, show Fintype.card F - 2 + 1 = Fintype.card F - 1 by omega,
      mulChar_pow_card_sub_one]
  have h2 : τ ≠ 1 := by simpa using H.pow_ne_one 1 (by omega) one_ne_zero
  have h3 := gaussSum_mul_gaussSum_eq_card h2 hψ
  have h4 : (ψ⁻¹ : AddChar F O) ≠ 1 := by
    rw [Ne, inv_eq_one]
    intro h; exact hψ one_ne_zero (by rw [AddChar.mulShift_one, h])
  have h5 := (associated_gaussSum τ⁻¹ hψ h4).trans
    (h1 ▸ H.associated_gaussSum_pow p hψ (Fintype.card F - 2) (by omega))
  have h6 := digits_sum_add p hp.out.one_lt f 1 one_pos (by omega)
  rw [← hf, show Fintype.card F - 1 - 1 = Fintype.card F - 2 by omega] at h6
  have h7 : (Nat.digits p 1).sum = 1 := by
    rw [Nat.digits_of_lt p 1 one_ne_zero hp.out.one_lt]; rfl
  rw [h7] at h6
  rw [← h6, ← h3, add_comm 1, pow_succ']
  exact h5.mul_left _

end Local

section LocalDomain
open IsLocalRing
variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F]
  {O : Type*} [CommRing O] [IsDomain O] [IsLocalRing O] {ι' : Type*}

/-- The exponent of a monomial in the Gauss sums of the powers of `χ = τ^k`, `k = t (q-1)/N`. -/
theorem associated_monomial (p : ℕ) [hp : Fact p.Prime] [CharP F p] {f : ℕ}
    (hf : Fintype.card F = p ^ f) (hq : 2 < Fintype.card F)
    {ι : F →+* ResidueField O} {τ : MulChar F O} (H : InverseTeichmuller (residue O) ι τ)
    {ψ : AddChar F O} (hψ : ψ.IsPrimitive) {N k t : ℕ} (hN : 0 < N)
    (hk : k * N = t * (Fintype.card F - 1)) (S : Finset ι') (r a : ι' → ℕ) :
    ∃ E : ℕ, Associated (∏ j ∈ S, gaussSum ((τ ^ k) ^ r j) ψ ^ a j) (gaussSum τ ψ ^ E) ∧
      (E : ℚ) = (p - 1) * ∑ i ∈ range f,
        ∑ j ∈ S, (a j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) := by
  have hq1 : 0 < Fintype.card F - 1 := by omega
  have h3 : ∀ r : ℕ, ∃ s : ℕ, Associated (gaussSum ((τ ^ k) ^ r) ψ) (gaussSum τ ψ ^ s) ∧
      (s : ℚ) = (p - 1) * ∑ i ∈ range f, Int.fract ((p : ℚ) ^ i * (t * (r / N))) := fun r => by
    set n := k * r % (Fintype.card F - 1)
    have hn : n < Fintype.card F - 1 := Nat.mod_lt _ hq1
    refine ⟨(Nat.digits p n).sum, ?_, ?_⟩
    · have h1 : (τ ^ k) ^ r = τ ^ n := by
        rw [← pow_mul, ← Nat.div_add_mod (k * r) (Fintype.card F - 1), pow_add, pow_mul,
          mulChar_pow_card_sub_one, one_pow, one_mul]
      rw [h1]
      exact H.associated_gaussSum_pow p hψ n hn
    · rw [digits_sum_eq p hp.out.one_lt f n (by omega)]
      congr 1
      refine sum_congr rfl fun i _ => Int.fract_eq_fract.mpr ⟨-((p ^ i * (k * r / (Fintype.card F - 1)) : ℕ) : ℤ), ?_⟩
      have hN' : (N : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
      have hQ : (p : ℚ) ^ f - 1 = ((Fintype.card F - 1 : ℕ) : ℚ) := by
        rw [Nat.cast_sub (by omega), hf]; push_cast; rfl
      have hQ0 : ((Fintype.card F - 1 : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hq1.ne'
      have e1 : (((Fintype.card F - 1 : ℕ) : ℚ)) * ((k * r / (Fintype.card F - 1) : ℕ) : ℚ) + n
          = k * r := by exact_mod_cast Nat.div_add_mod (k * r) (Fintype.card F - 1)
      have e2 : (k : ℚ) * N = t * ((Fintype.card F - 1 : ℕ) : ℚ) := by exact_mod_cast hk
      have e3 : (t : ℚ) * (r / N) = k * r / ((Fintype.card F - 1 : ℕ) : ℚ) := by
        rw [← mul_div_assoc, div_eq_div_iff hN' hQ0]
        linear_combination -(r : ℚ) * e2
      rw [hQ, e3, ← e1, add_div, mul_div_cancel_left₀ _ hQ0]
      generalize k * r / (Fintype.card F - 1) = c
      generalize ((Fintype.card F - 1 : ℕ) : ℚ) = Q
      push_cast; ring
  choose s hs1 hs2 using h3
  refine ⟨∑ j ∈ S, s (r j) * a j, ?_, ?_⟩
  · rw [← prod_pow_eq_pow_sum]
    refine Associated.prod S _ _ fun j _ => ?_
    rw [pow_mul]; exact (hs1 (r j)).pow_pow
  · push_cast
    rw [sum_comm, mul_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [hs2, ← mul_sum]; ring

/-- **Association of Gauss monomials.** With `χ = τ^k`, `k = t (q-1)/N`, two monomials in the Gauss
sums `g(χ^{r_j})` and `q` are associated if and only if their exponents agree. -/
theorem associated_monomial_iff [CharZero O] (p : ℕ) [hp : Fact p.Prime] [CharP F p] {f : ℕ}
    (hf : Fintype.card F = p ^ f) (hq : 2 < Fintype.card F)
    {ι : F →+* ResidueField O} {τ : MulChar F O} (H : InverseTeichmuller (residue O) ι τ)
    {ψ : AddChar F O} (hψ : ψ.IsPrimitive) {N k t : ℕ} (hN : 0 < N)
    (hk : k * N = t * (Fintype.card F - 1)) (S : Finset ι') (r a b : ι' → ℕ) (u v : ℕ) :
    Associated ((∏ j ∈ S, gaussSum ((τ ^ k) ^ r j) ψ ^ a j) * (Fintype.card F : O) ^ u)
      ((∏ j ∈ S, gaussSum ((τ ^ k) ^ r j) ψ ^ b j) * (Fintype.card F : O) ^ v) ↔
    ∑ i ∈ range f, ∑ j ∈ S, (a j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) + f * u
      = ∑ i ∈ range f, ∑ j ∈ S, (b j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) + f * v := by
  obtain ⟨A, hA1, hA2⟩ := associated_monomial p hf hq H hψ hN hk S r a
  obtain ⟨B, hB1, hB2⟩ := associated_monomial p hf hq H hψ hN hk S r b
  have hc := H.associated_card p hf hq hψ
  set γ := gaussSum τ ψ
  have h1 : ∀ (x : O) (E w : ℕ), Associated x (γ ^ E) →
      Associated (x * (Fintype.card F : O) ^ w) (γ ^ (E + (p - 1) * f * w)) := fun x E w hx => by
    rw [pow_add, pow_mul]; exact hx.mul_mul hc.pow_pow
  have hq0 : (Fintype.card F : O) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hf0 : f ≠ 0 := by rintro rfl; rw [pow_zero] at hf; omega
  have hpf : (p - 1) * f ≠ 0 := Nat.mul_ne_zero (by have := hp.out.one_lt; omega) hf0
  have hγ0 : γ ≠ 0 := fun h => hq0 (by rw [h, zero_pow hpf] at hc; exact hc.eq_zero_iff.mpr rfl)
  have hγu : ¬ IsUnit γ := fun h => by
    have h2 : IsUnit (Fintype.card F : O) := hc.symm.isUnit (h.pow _)
    have h3 := (residue_ne_zero_iff_isUnit _).mpr h2
    have h4 : (Fintype.card F : F) = 0 := Nat.cast_card_eq_zero F
    rw [map_natCast, ← map_natCast ι, h4, map_zero] at h3
    exact h3 rfl
  have h2 : Associated (γ ^ (A + (p - 1) * f * u)) (γ ^ (B + (p - 1) * f * v))
      ↔ A + (p - 1) * f * u = B + (p - 1) * f * v :=
    ⟨fun h => le_antisymm ((pow_dvd_pow_iff hγ0 hγu).mp h.dvd) ((pow_dvd_pow_iff hγ0 hγu).mp h.symm.dvd),
      fun h => by rw [h]⟩
  have h3 := h1 _ A u hA1
  have h4 := h1 _ B v hB1
  refine (⟨fun h => h3.symm.trans (h.trans h4), fun h => h3.trans (h.trans h4.symm)⟩ :
    _ ↔ _).trans (h2.trans ?_)
  have hpp : ((p : ℚ) - 1) ≠ 0 := by
    have : (1 : ℚ) < p := by exact_mod_cast hp.out.one_lt
    linarith
  rw [← Nat.cast_inj (R := ℚ)]
  push_cast [Nat.cast_sub hp.out.one_lt.le]
  rw [hA2, hB2]
  constructor
  · intro h; refine mul_left_cancel₀ hpp ?_; linear_combination h
  · intro h; linear_combination ((p : ℚ) - 1) * h

end LocalDomain

section Domain
open IsLocalRing
universe u
variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F] {D : Type u} [CommRing D] [IsDomain D]
  {ι' : Type*}

omit [IsDomain D] in
/-- Lift of a multiplicative character to the algebraic integers. -/
theorem exists_mulChar_integral (χ : MulChar F D) :
    ∃ χ' : MulChar F (integralClosure ℤ D),
      χ'.ringHomComp (integralClosure ℤ D).subtype = χ := by
  obtain ⟨_, rfl⟩ := exists_field F
  refine exists_mulChar_lift _ Subtype.val_injective χ fun x => ⟨⟨χ x, ?_⟩, rfl⟩
  by_cases hx : x = 0
  · rw [hx, MulChar.map_zero]; exact isIntegral_zero
  · have h1q := Fintype.one_lt_card (α := F)
    refine IsIntegral.of_pow (n := Fintype.card F - 1) (by omega) ?_
    rw [← map_pow, FiniteField.pow_card_sub_one_eq_one x hx, map_one]
    exact isIntegral_one

omit [IsDomain D] in
/-- Lift of an additive character to the algebraic integers. -/
theorem exists_addChar_integral (ψ : AddChar F D) :
    ∃ ψ' : AddChar F (integralClosure ℤ D),
      ((integralClosure ℤ D).subtype : integralClosure ℤ D →* D).compAddChar ψ' = ψ := by
  obtain ⟨_, rfl⟩ := exists_field F
  refine exists_addChar_lift _ Subtype.val_injective ψ fun x => ⟨⟨ψ x, ?_⟩, rfl⟩
  refine IsIntegral.of_pow (n := Fintype.card F) Fintype.card_pos ?_
  rw [← AddChar.map_nsmul_eq_pow, nsmul_eq_mul, FiniteField.cast_card_eq_zero, zero_mul,
    AddChar.map_zero_eq_one]
  exact isIntegral_one

omit [IsDomain F] [Fintype F] in
/-- Injective ring homomorphisms preserve primitive additive characters. -/
theorem isPrimitive_iff_comp {A B : Type*} [CommRing A] [CommRing B] (j : A →+* B)
    (hj : Function.Injective j) (ψ : AddChar F A) :
    ((j : A →* B).compAddChar ψ).IsPrimitive ↔ ψ.IsPrimitive := by
  refine forall₂_congr fun a _ => not_congr ⟨fun h => ?_, fun h => ?_⟩
  · ext x; exact hj ((DFunLike.congr_fun h x).trans (map_one j).symm)
  · ext x; exact (congrArg j (DFunLike.congr_fun h x)).trans (map_one j)

omit [IsDomain F] [Fintype F] in
/-- Injective ring homomorphisms preserve the order of a multiplicative character. -/
theorem orderOf_ringHomComp {A B : Type*} [CommRing A] [CommRing B] (j : A →+* B)
    (hj : Function.Injective j) (χ : MulChar F A) : orderOf (χ.ringHomComp j) = orderOf χ := by
  refine Nat.dvd_antisymm (orderOf_dvd_of_pow_eq_one ?_) (orderOf_dvd_of_pow_eq_one ?_)
  · rw [MulChar.ringHomComp_pow, pow_orderOf_eq_one, MulChar.ringHomComp_one]
  · have h := pow_orderOf_eq_one (χ.ringHomComp j)
    rw [MulChar.ringHomComp_pow] at h
    refine MulChar.ext fun x => hj ?_
    have h2 := DFunLike.congr_fun h (x : F)
    rw [MulChar.ringHomComp_apply, MulChar.one_apply_coe] at h2
    rw [h2, MulChar.one_apply_coe, map_one]

omit [IsDomain F] in
/-- A monomial in Gauss sums and `q` is mapped to the same monomial. -/
theorem map_monomial {A B : Type*} [CommRing A] [CommRing B] (j : A →+* B) (χ : MulChar F A)
    (ψ : AddChar F A) (S : Finset ι') (r a : ι' → ℕ) (u : ℕ) :
    j ((∏ i ∈ S, gaussSum (χ ^ r i) ψ ^ a i) * (Fintype.card F : A) ^ u)
      = (∏ i ∈ S, gaussSum (χ.ringHomComp j ^ r i) ((j : A →* B).compAddChar ψ) ^ a i)
        * (Fintype.card F : B) ^ u := by
  rw [map_mul, map_pow, map_natCast, map_prod]
  congr 1
  refine prod_congr rfl fun i _ => ?_
  rw [map_pow, ← gaussSum_map, MulChar.ringHomComp_pow]

/-- An injective ring homomorphism reflects an equality of powers. -/
theorem pow_eq_pow_of_map {A B : Type*} [CommRing A] [CommRing B] (j : A →+* B)
    (hj : Function.Injective j) {x y : A} {X Y : B} (hx : j x = X) (hy : j y = Y) {n : ℕ}
    (h : X ^ n = Y ^ n) : x ^ n = y ^ n :=
  hj (by rw [map_pow, map_pow, hx, hy, h])

/-- **The exponents of a Gauss monomial.** If two monomials in the Gauss sums of the powers of `χ`
(of order `N`) and `q` agree up to a root of unity, their exponents agree for every `t` prime to
`N`. -/
theorem sum_weight_eq_of_pow_eq [CharZero D] (p : ℕ) [hp : Fact p.Prime] [CharP F p] {f : ℕ}
    (hf : Fintype.card F = p ^ f) {ζ : D} (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1))
    {ψ : AddChar F D} (hψ : ψ.IsPrimitive) {χ : MulChar F D} {N : ℕ} (hN : 1 < N)
    (hχ : orderOf χ = N) (S : Finset ι') (r a b : ι' → ℕ) (u v : ℕ) {n : ℕ} (hn : n ≠ 0)
    (h : ((∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ a j) * (Fintype.card F : D) ^ u) ^ n
      = ((∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ b j) * (Fintype.card F : D) ^ v) ^ n)
    {t : ℕ} (ht : t.Coprime N) :
    ∑ i ∈ range f, ∑ j ∈ S, (a j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) + f * u
      = ∑ i ∈ range f, ∑ j ∈ S, (b j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) + f * v := by
  obtain ⟨_, rfl⟩ := exists_field F
  have h1q := Fintype.one_lt_card (α := F)
  have hpos : 0 < Fintype.card F - 1 := by omega
  -- everything lives in the algebraic integers
  set R := integralClosure ℤ D
  have hinj : Function.Injective R.subtype := Subtype.val_injective
  obtain ⟨χR, rfl⟩ := exists_mulChar_integral χ
  obtain ⟨ψR, rfl⟩ := exists_addChar_integral ψ
  obtain ⟨ζR, rfl⟩ : ∃ z : R, R.subtype z = ζ := ⟨⟨ζ, hζ.isIntegral hpos⟩, rfl⟩
  replace hζ := IsPrimitiveRoot.of_map_of_injective (f := R.subtype) hζ hinj
  rw [isPrimitive_iff_comp _ hinj] at hψ
  rw [orderOf_ringHomComp _ hinj] at hχ
  replace h : ((∏ j ∈ S, gaussSum (χR ^ r j) ψR ^ a j) * (Fintype.card F : R) ^ u) ^ n
      = ((∏ j ∈ S, gaussSum (χR ^ r j) ψR ^ b j) * (Fintype.card F : R) ^ v) ^ n := by
    exact pow_eq_pow_of_map R.subtype hinj (map_monomial R.subtype χR ψR S r a u)
      (map_monomial R.subtype χR ψR S r b v) h
  -- a generator adapted to `t`
  have hNdvd : N ∣ Fintype.card F - 1 := by
    rw [← hχ]; exact orderOf_dvd_of_pow_eq_one (mulChar_pow_card_sub_one χR)
  obtain ⟨e, he⟩ := hNdvd
  have hq : 2 < Fintype.card F := by
    rcases Nat.eq_zero_or_pos e with rfl | h0
    · rw [mul_zero] at he; omega
    · have := Nat.le_mul_of_pos_right N h0; omega
  haveI : NeZero (Fintype.card F - 1) := ⟨by omega⟩
  haveI : NeZero N := ⟨by omega⟩
  obtain ⟨g₀, hg₀⟩ := IsCyclic.exists_generator (α := Fˣ)
  have hord : orderOf g₀ = Fintype.card F - 1 := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hg₀, Nat.card_units, Nat.card_eq_fintype_card]
  have hχg : IsPrimitiveRoot (χR g₀) N := by
    refine ⟨?_, fun l hl => ?_⟩
    · rw [← MulChar.pow_apply_coe, ← hχ, pow_orderOf_eq_one, MulChar.one_apply_coe]
    · rw [← hχ]
      refine orderOf_dvd_of_pow_eq_one ((MulChar.eq_iff hg₀ _ _).mpr ?_)
      rw [MulChar.pow_apply_coe, hl, MulChar.one_apply_coe]
  obtain ⟨zu, hzu⟩ : IsUnit ζR := hζ.isUnit (by omega)
  have hzu' : IsPrimitiveRoot zu (Fintype.card F - 1) :=
    IsPrimitiveRoot.coe_units_iff.mp (hzu ▸ hζ)
  have hζe : IsPrimitiveRoot (((zu⁻¹ : Rˣ) : R) ^ e) N :=
    (IsPrimitiveRoot.coe_units_iff.mpr hzu'.inv).pow (by omega) (he.trans (mul_comm _ _))
  obtain ⟨i, -, hco, hi⟩ := hζe.isPrimitiveRoot_iff.mp hχg
  obtain ⟨w, hw⟩ := ZMod.unitsMap_surjective (n := N) (m := Fintype.card F - 1) ⟨e, he⟩
    (ZMod.unitOfCoprime t ht * (ZMod.unitOfCoprime i hco)⁻¹)
  set s := (w : ZMod (Fintype.card F - 1)).val with hs
  have hsco : s.Coprime (Fintype.card F - 1) := ZMod.val_coe_unit_coprime w
  have hsi : i * s ≡ t [MOD N] := by
    rw [← ZMod.natCast_eq_natCast_iff]
    have h2 := congrArg Units.val hw
    rw [ZMod.unitsMap_val, ← ZMod.natCast_val, ← hs, Units.val_mul, ZMod.coe_unitOfCoprime] at h2
    rw [Nat.cast_mul, h2, mul_comm, mul_assoc]
    have h3 : (((ZMod.unitOfCoprime i hco)⁻¹ : (ZMod N)ˣ) : ZMod N) * i = 1 := by
      conv_lhs => rw [← ZMod.coe_unitOfCoprime i hco]
      exact Units.inv_mul _
    rw [h3, mul_one]
  obtain ⟨l, hl⟩ := exists_pow_eq_self_of_coprime (hord.symm ▸ hsco)
  have hg : ∀ x, x ∈ Subgroup.zpowers (g₀ ^ s) := fun x =>
    (Subgroup.zpowers_le.mpr (⟨l, by simp [hl]⟩ : g₀ ∈ Subgroup.zpowers (g₀ ^ s)) ) (hg₀ x)
  obtain ⟨O, _, _, _, i₀, ι, hi₀, hι⟩ := exists_localDomain hζ hg
  haveI : CharZero O := charZero_of_injective_ringHom hi₀
  have hz1 : (Units.map (i₀ : R →* O) zu) ^ (Fintype.card F - 1) = 1 := by
    rw [← map_pow, hzu'.pow_eq_one, map_one]
  obtain ⟨τ, H, hτ⟩ := exists_inverseTeichmuller ι hg (Units.map (i₀ : R →* O) zu) hz1
    (hι.trans (by rw [← hzu]; rfl))
  have hχτ : χR.ringHomComp i₀ = τ ^ (e * t) := by
    refine (MulChar.eq_iff hg _ _).mpr ?_
    have h2 : τ ((g₀ ^ s : Fˣ) : F) = i₀ ((zu⁻¹ : Rˣ) : R) := by
      rw [hτ, ← map_inv]; rfl
    rw [MulChar.pow_apply_coe, h2, MulChar.ringHomComp_apply, Units.val_pow_eq_pow_val, map_pow, ← hi,
      ← map_pow, ← pow_mul, pow_mul _ e t, pow_eq_pow_mod (i * s) hζe.pow_eq_one,
      pow_eq_pow_mod t hζe.pow_eq_one, hsi]
  have h3 := congrArg i₀ h
  rw [map_pow, map_pow, map_monomial, map_monomial, hχτ, mul_pow, mul_pow, ← prod_pow, ← prod_pow,
    ← pow_mul, ← pow_mul] at h3
  simp only [← pow_mul (gaussSum _ _)] at h3
  have h4 := (associated_monomial_iff p hf hq H ((isPrimitive_iff_comp i₀ hi₀ ψR).mpr hψ)
    (by omega : 0 < N) (k := e * t) (t := t) (by rw [he]; ring) S r (fun j => a j * n)
    (fun j => b j * n) (u * n) (v * n)).mp (h3 ▸ Associated.refl _)
  refine mul_right_cancel₀ (Nat.cast_ne_zero.mpr hn : (n : ℚ) ≠ 0) ?_
  have h5 : ∀ c : ι' → ℕ, ∑ i ∈ range f, ∑ j ∈ S, ((c j * n : ℕ) : ℚ)
      * Int.fract ((p : ℚ) ^ i * (t * (r j / N)))
      = (∑ i ∈ range f, ∑ j ∈ S, (c j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N)))) * n :=
    fun c => by
      rw [sum_mul]
      refine sum_congr rfl fun i _ => ?_
      rw [sum_mul]
      exact sum_congr rfl fun j _ => by push_cast; ring
  rw [h5, h5] at h4
  push_cast at h4
  linear_combination h4

end Domain
end Stickelberger
