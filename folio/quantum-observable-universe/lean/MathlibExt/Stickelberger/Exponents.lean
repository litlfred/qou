import Mathlib.NumberTheory.NumberField.Basic
import Mathlib.NumberTheory.NumberField.InfinitePlace.Embeddings
import Mathlib.RingTheory.DedekindDomain.AdicValuation
import Mathlib.RingTheory.Valuation.ValuationSubring
import MathlibExt.Stickelberger.Teichmuller

/-!
# The exponents of a Gauss monomial

Stickelberger's theorem gives the valuation of a monomial in Gauss sums at every valuation subring
above `p` (`valuation_monomial`). If the monomial is a root of unity times `q^u`, the exponents
satisfy `Σ_{i<f} Σ_j m_j ⟨p^i t r_j / N⟩ = f u` for every `t` prime to `N`
(`sum_weight_eq_of_pow_eq`).
-/

set_option autoImplicit false
open Finset

namespace Stickelberger

section Local
variable {F : Type*} [Field F] [Fintype F] {O : Type*} [CommRing O] [IsDomain O]
  {κ : Type*} [Field κ] {red : O →+* κ} {ι : F →+* κ} {τ : MulChar F O}

omit [IsDomain O] in
theorem mulChar_pow_card_sub_one (χ : MulChar F O) : χ ^ (Fintype.card F - 1) = 1 := by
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

section Valuation
open IsLocalRing
variable {F : Type*} [Field F] [Fintype F] {K : Type*} [Field K]

theorem mem_of_pow_eq_one (B : ValuationSubring K) {x : K} {n : ℕ} (hn : n ≠ 0) (h : x ^ n = 1) :
    x ∈ B := by
  rw [← B.valuation_le_one_iff]
  have h1 : B.valuation x ^ n = 1 := by rw [← map_pow, h, map_one]
  exact ((pow_eq_one_iff hn).mp h1).le

theorem mulChar_mem (B : ValuationSubring K) (χ : MulChar F K) (x : F) : χ x ∈ B := by
  by_cases hx : x = 0
  · rw [hx, MulChar.map_zero]; exact B.zero_mem
  · have h1q := Fintype.one_lt_card (α := F)
    refine mem_of_pow_eq_one B (n := Fintype.card F - 1) (by omega) ?_
    rw [← map_pow, FiniteField.pow_card_sub_one_eq_one x hx, map_one]

theorem addChar_mem (B : ValuationSubring K) (ψ : AddChar F K) (x : F) : ψ x ∈ B := by
  refine mem_of_pow_eq_one B (n := Fintype.card F) (Fintype.card_ne_zero (α := F)) ?_
  rw [← AddChar.map_nsmul_eq_pow, nsmul_eq_mul, FiniteField.cast_card_eq_zero, zero_mul,
    AddChar.map_zero_eq_one]

/-- **Stickelberger's theorem for the powers of one character.** Let `B` be a valuation subring of
`K` with `τ : F → B` an inverse Teichmüller character, `χ` a character of order `N` and `t` an
integer with `χ = τ^{t (q-1)/N}`. There is `γ < 1`, the valuation of `g(τ)`, such that `q` has
valuation `γ^{(p-1)f}` and `g(χ^r)` has valuation `γ^s` with `s = (p-1) Σ_{i<f} ⟨p^i t r/N⟩`. -/
theorem exists_valuation_gaussSum [CharZero K] (p : ℕ) [hp : Fact p.Prime] [CharP F p] {f : ℕ}
    (hf : Fintype.card F = p ^ f) (hq : 2 < Fintype.card F) (B : ValuationSubring K)
    {ι : F →+* ResidueField B} {τ : MulChar F B} (H : InverseTeichmuller (residue B) ι τ)
    {ψ : AddChar F K} (hψ : ψ.IsPrimitive) {N k t : ℕ} (hN : 0 < N)
    (hk : k * N = t * (Fintype.card F - 1)) :
    ∃ γ : B.ValueGroup, γ ≠ 0 ∧ γ < 1 ∧
      B.valuation (Fintype.card F : K) = γ ^ ((p - 1) * f) ∧
      ∀ r : ℕ, ∃ s : ℕ, B.valuation (gaussSum ((τ.ringHomComp B.subtype ^ k) ^ r) ψ) = γ ^ s ∧
        (s : ℚ) = (p - 1) * ∑ i ∈ range f, Int.fract ((p : ℚ) ^ i * (t * (r / N))) := by
  have hinj : Function.Injective B.subtype := Subtype.val_injective
  obtain ⟨ψB, hψB⟩ := exists_addChar_lift B.subtype hinj ψ fun x => ⟨⟨_, addChar_mem B ψ x⟩, rfl⟩
  have hprim : ψB.IsPrimitive := fun a ha h => hψ ha (by
    ext x
    have h2 := congrArg B.subtype (DFunLike.congr_fun h x)
    rw [← hψB]; simpa [AddChar.mulShift_apply] using h2)
  have hval : ∀ x y : B, Associated x y → B.valuation (x : K) = B.valuation (y : K) := by
    rintro x _ ⟨u, rfl⟩
    have : B.valuation ((u : B) : K) = 1 := (B.valuation_eq_one_iff _).mp u.isUnit
    rw [Subring.coe_mul, map_mul, this, mul_one]
  have hq0 : B.valuation (Fintype.card F : K) = B.valuation ((gaussSum τ ψB : B) : K) ^ ((p - 1) * f) := by
    have := hval _ _ (H.associated_card p hf hq hprim)
    simpa using this
  have hf0 : f ≠ 0 := by rintro rfl; rw [pow_zero] at hf; omega
  have hpf : (p - 1) * f ≠ 0 := Nat.mul_ne_zero (by have := hp.out.one_lt; omega) hf0
  have hlt : B.valuation (Fintype.card F : K) < 1 := by
    have h1 : residue B (Fintype.card F : B) = 0 := by
      rw [map_natCast, ← map_natCast ι, FiniteField.cast_card_eq_zero, map_zero]
    have h2 : ¬ IsUnit (Fintype.card F : B) := fun h => (residue_ne_zero_iff_isUnit _).mpr h h1
    have h3 := (B.valuation_lt_one_iff (Fintype.card F : B)).mp ((mem_maximalIdeal _).mpr h2)
    simpa using h3
  have hq1 : 0 < Fintype.card F - 1 := by omega
  refine ⟨_, fun h0 => ?_, (pow_lt_one_iff hpf).mp (hq0 ▸ hlt), hq0, fun r => ?_⟩
  · rw [h0, zero_pow hpf, map_eq_zero] at hq0
    exact Fintype.card_ne_zero (Nat.cast_eq_zero.mp hq0)
  set n := k * r % (Fintype.card F - 1)
  have hn : n < Fintype.card F - 1 := Nat.mod_lt _ hq1
  refine ⟨(Nat.digits p n).sum, ?_, ?_⟩
  · have h1 : τ ^ (k * r) = τ ^ n := by
      rw [← Nat.div_add_mod (k * r) (Fintype.card F - 1), pow_add, pow_mul,
        mulChar_pow_card_sub_one, one_pow, one_mul]
    have h2 : (τ.ringHomComp B.subtype ^ k) ^ r = (τ ^ n).ringHomComp B.subtype := by
      rw [← pow_mul, ← h1, MulChar.ringHomComp_pow]
    rw [h2, ← hψB, gaussSum_map]
    have := hval _ _ (H.associated_gaussSum_pow p hprim n hn)
    simpa using this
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

end Valuation
end Stickelberger

namespace Stickelberger
open IsLocalRing
variable {F : Type*} [Field F] [Fintype F] {K : Type*} [Field K] {ι' : Type*}

/-- The valuation of a monomial in the Gauss sums of the powers of `χ`. -/
theorem valuation_monomial [CharZero K] (p : ℕ) [hp : Fact p.Prime] [CharP F p] {f : ℕ}
    (hf : Fintype.card F = p ^ f) (hq : 2 < Fintype.card F) (B : ValuationSubring K)
    {ι : F →+* ResidueField B} {τ : MulChar F B} (H : InverseTeichmuller (residue B) ι τ)
    {ψ : AddChar F K} (hψ : ψ.IsPrimitive) {N k t : ℕ} (hN : 0 < N)
    (hk : k * N = t * (Fintype.card F - 1)) {χ : MulChar F K}
    (hχ : χ = τ.ringHomComp B.subtype ^ k) (S : Finset ι') (r : ι' → ℕ) (m : ι' → ℤ) :
    ∃ γ : B.ValueGroup, γ ≠ 0 ∧ γ < 1 ∧
      B.valuation (Fintype.card F : K) = γ ^ (((p - 1) * f : ℕ) : ℤ) ∧
      ∃ E : ℤ, B.valuation (∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ m j) = γ ^ E ∧
        (E : ℚ) = (p - 1) * ∑ i ∈ range f,
          ∑ j ∈ S, (m j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) := by
  obtain ⟨γ, h0, h1, h2, h3⟩ := exists_valuation_gaussSum p hf hq B H hψ hN hk
  choose s hs1 hs2 using h3
  refine ⟨γ, h0, h1, by rw [zpow_natCast]; exact h2, ∑ j ∈ S, (s (r j) : ℤ) * m j, ?_, ?_⟩
  · rw [map_prod, hχ]
    simp only [map_zpow₀, hs1]
    induction S using Finset.cons_induction with
    | empty => simp
    | cons a S ha ih => rw [prod_cons, sum_cons, zpow_add₀ h0, ih, zpow_mul, zpow_natCast]
  · push_cast
    rw [sum_comm, mul_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [hs2, ← mul_sum]; ring

theorem zpow_injective {G : Type*} [LinearOrderedCommGroupWithZero G] {γ : G} (h0 : γ ≠ 0)
    (h1 : γ < 1) {a b : ℤ} (h : γ ^ a = γ ^ b) : a = b :=
  zpow_right_injective₀ (zero_lt_iff.mpr h0) h1.ne h

/-- A root of unity of `K` in a valuation subring is a unit there. -/
theorem exists_unit (B : ValuationSubring K) {ζ : K} (hB : ζ ∈ B) {n : ℕ} (hn : n ≠ 0)
    (h : ζ ^ n = 1) : ∃ u : Bˣ, (u : B) = ⟨ζ, hB⟩ ∧ u ^ n = 1 := by
  have h1 : (⟨ζ, hB⟩ : B) ^ n = 1 := Subtype.ext h
  exact ⟨Units.ofPowEqOne _ n h1 hn, rfl, Units.ext h1⟩

/-- **The exponents of a Gauss monomial.** If a monomial in the Gauss sums of the powers of `χ`
(of order `N`) is a root of unity times `q^u`, then `Σ_{i<f} Σ_j m_j ⟨p^i t r_j / N⟩ = f u` for every
`t` prime to `N`. -/
theorem sum_weight_eq_of_pow_eq [CharZero K] (p : ℕ) [hp : Fact p.Prime] [CharP F p] {f : ℕ}
    (hf : Fintype.card F = p ^ f) {ζ : K} (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1))
    {ψ : AddChar F K} (hψ : ψ.IsPrimitive) {χ : MulChar F K} {N : ℕ} (hN : 1 < N)
    (hχ : orderOf χ = N) (S : Finset ι') (r : ι' → ℕ) (m : ι' → ℤ) (u : ℤ) {n : ℕ} (hn : n ≠ 0)
    (h : (∏ j ∈ S, gaussSum (χ ^ r j) ψ ^ m j) ^ n = ((Fintype.card F : K) ^ u) ^ n)
    {t : ℕ} (ht : t.Coprime N) :
    ∑ i ∈ range f, ∑ j ∈ S, (m j : ℚ) * Int.fract ((p : ℚ) ^ i * (t * (r j / N))) = f * u := by
  have hNdvd : N ∣ Fintype.card F - 1 := by
    rw [← hχ]; exact orderOf_dvd_of_pow_eq_one (mulChar_pow_card_sub_one χ)
  have h1q := Fintype.one_lt_card (α := F)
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
  have hχg : IsPrimitiveRoot (χ g₀) N := by
    refine ⟨?_, fun l hl => ?_⟩
    · rw [← MulChar.pow_apply_coe, ← hχ, pow_orderOf_eq_one, MulChar.one_apply_coe]
    · rw [← hχ]
      refine orderOf_dvd_of_pow_eq_one ((MulChar.eq_iff hg₀ _ _).mpr ?_)
      rw [MulChar.pow_apply_coe, hl, MulChar.one_apply_coe]
  have hζe : IsPrimitiveRoot (ζ⁻¹ ^ e) N := hζ.inv.pow (by omega) (he.trans (mul_comm _ _))
  obtain ⟨i, -, hco, hi⟩ := hζe.isPrimitiveRoot_iff.mp hχg
  -- a generator adapted to `t`
  obtain ⟨v, hv⟩ := ZMod.unitsMap_surjective (n := N) (m := Fintype.card F - 1) ⟨e, he⟩
    (ZMod.unitOfCoprime t ht * (ZMod.unitOfCoprime i hco)⁻¹)
  set s := (v : ZMod (Fintype.card F - 1)).val with hs
  have hsco : s.Coprime (Fintype.card F - 1) := ZMod.val_coe_unit_coprime v
  have hsi : i * s ≡ t [MOD N] := by
    rw [← ZMod.natCast_eq_natCast_iff]
    have h2 := congrArg Units.val hv
    rw [ZMod.unitsMap_val, ← ZMod.natCast_val, ← hs, Units.val_mul, ZMod.coe_unitOfCoprime] at h2
    rw [Nat.cast_mul, h2, mul_comm, mul_assoc]
    have h3 : (((ZMod.unitOfCoprime i hco)⁻¹ : (ZMod N)ˣ) : ZMod N) * i = 1 := by
      conv_lhs => rw [← ZMod.coe_unitOfCoprime i hco]
      exact Units.inv_mul _
    rw [h3, mul_one]
  obtain ⟨l, hl⟩ := exists_pow_eq_self_of_coprime (hord.symm ▸ hsco)
  have hg : ∀ x, x ∈ Subgroup.zpowers (g₀ ^ s) := fun x =>
    (Subgroup.zpowers_le.mpr (⟨l, by simp [hl]⟩ : g₀ ∈ Subgroup.zpowers (g₀ ^ s)) ) (hg₀ x)
  obtain ⟨B, hB, ι, hι⟩ := exists_valuationSubring hζ hg
  obtain ⟨ζu, hζu, hζ1⟩ := exists_unit B hB (n := Fintype.card F - 1) (by omega) hζ.pow_eq_one
  obtain ⟨τ, H, hτ⟩ := exists_inverseTeichmuller B ι hg ζu hζ1 (hι.trans (by rw [hζu]))
  have hχτ : χ = τ.ringHomComp B.subtype ^ (e * t) := by
    refine (MulChar.eq_iff hg _ _).mpr ?_
    have h2 : (τ.ringHomComp B.subtype) ((g₀ ^ s : Fˣ) : F) = ζ⁻¹ := by
      rw [MulChar.ringHomComp_apply, hτ]
      refine eq_inv_of_mul_eq_one_left ?_
      have h2 := congrArg B.subtype (Units.inv_mul ζu)
      rwa [map_mul, map_one, hζu] at h2
    rw [MulChar.pow_apply_coe, h2, Units.val_pow_eq_pow_val, map_pow, ← hi, ← pow_mul, pow_mul _ e t]
    rw [pow_eq_pow_mod (i * s) hζe.pow_eq_one, pow_eq_pow_mod t hζe.pow_eq_one, hsi]
  obtain ⟨γ, h0, h1, h2, E, hE1, hE2⟩ := valuation_monomial p hf hq B H hψ (by omega : 0 < N)
    (k := e * t) (t := t) (by rw [he]; ring) hχτ S r m
  have h3 := congrArg B.valuation h
  rw [map_pow, map_pow, map_zpow₀, h2, hE1, ← zpow_natCast, ← zpow_natCast, ← zpow_mul, ← zpow_mul,
    ← zpow_mul] at h3
  have h4 := zpow_injective h0 h1 h3
  have h5 : E = ((p - 1) * f : ℕ) * u := mul_right_cancel₀ (Nat.cast_ne_zero.mpr hn)
    (h4.trans (mul_assoc _ _ _).symm)
  have h6 : ((p : ℚ) - 1) ≠ 0 := by
    have : (1 : ℚ) < p := by exact_mod_cast hp.out.one_lt
    linarith
  refine mul_left_cancel₀ h6 ?_
  rw [← hE2, h5]; push_cast [Nat.cast_sub hp.out.one_lt.le]; ring

end Stickelberger
