import MathlibExt.HasseDavenportComplex
import MathlibExt.HasseDavenportExactTwo
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
import Mathlib.RingTheory.WittVector.Teichmuller

/-!
# The Hasse–Davenport product formula over `ℂ`, characteristic two

The Witt vectors `𝕎 F` of a finite field `F` of characteristic `2` form a local domain of
characteristic zero whose maximal ideal is `2 𝕎 F` and which contains the `(q-1)`-th roots of unity
(Teichmüller lifts). Hasse–Davenport holds there (`HasseDavenport.hasseDavenport_local_two`). The
values of the characters over `ℂ` lie in `ℤ[ζ]`, `ζ` a primitive `(q-1)`-th root of unity, once the
additive character is fixed by Frobenius (then its values are `±1`); `ℤ[ζ]` embeds in `𝕎 F` by
`ζ ↦ [g]`, which carries the formula back to `ℂ`.
-/

set_option autoImplicit false
open Finset

namespace HasseDavenport

section Witt
variable (F : Type*) [CommRing F] [IsDomain F] [Fintype F] [CharP F 2]

local notation "W" => WittVector 2 F

instance : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩

/-- An odd integer is a unit of `𝕎 F`. -/
theorem witt_isUnit_odd {m : ℕ} (hm : ¬ 2 ∣ m) : IsUnit ((m : ℕ) : W) := by
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  refine WittVector.isUnit_of_coeff_zero_ne_zero _ ?_
  have h : ((m : ℕ) : W).coeff 0 = WittVector.constantCoeff ((m : ℕ) : W) := rfl
  rw [h, map_natCast, ← Nat.mod_add_div m 2, show m % 2 = 1 by omega, Nat.cast_add,
    Nat.cast_mul, CharP.cast_eq_zero F 2, zero_mul, add_zero, Nat.cast_one]
  exact one_ne_zero

theorem witt_charZero : CharZero W := by
  refine charZero_of_inj_zero fun n hn => ?_
  by_contra h0
  obtain ⟨a, m, hm, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd h0 2 (by norm_num)
  rw [Nat.cast_mul, Nat.cast_pow] at hn
  exact mul_ne_zero (pow_ne_zero a (WittVector.p_nonzero 2 F)) (witt_isUnit_odd F hm).ne_zero hn

theorem witt_two_dvd {x : W} (hx : ¬ IsUnit x) : ∃ y, x = 2 * y := by
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  by_cases h0 : x = 0
  · exact ⟨0, by rw [h0, mul_zero]⟩
  obtain ⟨m, b, rfl⟩ := WittVector.exists_eq_pow_p_mul' x h0
  rcases m with _ | m
  · exfalso
    rw [pow_zero, one_mul] at hx
    exact hx b.isUnit
  · exact ⟨(2 : W) ^ m * b, by push_cast; ring⟩

omit [Fintype F] in
theorem witt_two_not_isUnit : ¬ IsUnit ((2 : ℕ) : W) := by
  intro hu
  have := hu.map (WittVector.constantCoeff (p := 2) (R := F))
  rw [map_natCast, CharP.cast_eq_zero F 2] at this
  exact not_isUnit_zero this

omit [CharP F 2] in
theorem witt_primitiveRoot : ∃ ζ : W, IsPrimitiveRoot ζ (Fintype.card F - 1) := by
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := Fˣ)
  have hg' : IsPrimitiveRoot g (Fintype.card F - 1) := by
    have h := IsPrimitiveRoot.orderOf g
    rwa [orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_units, Nat.card_eq_fintype_card] at h
  have hinj : Function.Injective ((WittVector.teichmuller 2 : F →* W).comp (Units.coeHom F)) :=
    fun x y h => Units.ext (by
      have := congrArg (fun v : W => v.coeff 0) h
      simpa [WittVector.teichmuller_coeff_zero] using this)
  exact ⟨_, hg'.map_of_injective hinj⟩

end Witt

section Transfer
open Polynomial

/-- A ring homomorphism `ℤ[ζ] → 𝕎 F`, `ζ ↦ ζ'`, injective. -/
theorem exists_adjoin_hom {N : ℕ} (hN : 0 < N) {ζ : ℂ}
    (hζ : IsPrimitiveRoot ζ N) {B : Type*} [CommRing B] [IsDomain B] [CharZero B] {ζ' : B}
    (hζ' : IsPrimitiveRoot ζ' N) :
    ∃ φ : Algebra.adjoin ℤ ({ζ} : Set ℂ) →+* B, Function.Injective φ := by
  have hint : IsIntegral ℤ ζ := hζ.isIntegral hN
  let e := minpoly.equivAdjoin hint
  have hroot : eval₂ (Int.castRingHom B) ζ' (minpoly ℤ ζ) = 0 := by
    rw [← cyclotomic_eq_minpoly hζ hN, eval₂_eq_eval_map, map_cyclotomic]
    exact (hζ'.isRoot_cyclotomic hN).eq_zero
  let φ : Algebra.adjoin ℤ ({ζ} : Set ℂ) →+* B :=
    (AdjoinRoot.lift (Int.castRingHom B) ζ' hroot).comp (e.symm : _ →+* AdjoinRoot (minpoly ℤ ζ))
  refine ⟨φ, (injective_iff_map_eq_zero φ).2 fun x hx => ?_⟩
  haveI : Algebra.IsIntegral ℤ (Algebra.adjoin ℤ ({ζ} : Set ℂ)) :=
    Algebra.IsIntegral.adjoin fun y hy => by rw [Set.mem_singleton_iff.1 hy]; exact hint
  have hker : RingHom.ker φ = ⊥ := by
    refine Ideal.eq_bot_of_comap_eq_bot (R := ℤ) (eq_bot_iff.2 fun n hn => ?_)
    rw [Ideal.mem_comap, RingHom.mem_ker, eq_intCast, map_intCast, Int.cast_eq_zero] at hn
    rw [hn, Ideal.mem_bot]
  have : x ∈ RingHom.ker φ := hx
  rwa [hker, Ideal.mem_bot] at this

open IsLocalRing Stickelberger in
/-- **Hasse–Davenport for an additive character fixed by Frobenius, characteristic two**, over any
field `ℂ`. -/
theorem hasseDavenport_of_frob_two {F : Type*} [CommRing F] [IsDomain F] [Fintype F] [CharP F 2]
    {f : ℕ} (hf : Fintype.card F = 2 ^ f) {ζ : ℂ}
    (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1)) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive)
    (hfrob : ∀ x, ψ (x ^ 2) = ψ x) {n : ℕ} (χ ρ : MulChar F ℂ) (hρ : orderOf ρ = n)
    (h : ∀ j < n, χ * ρ ^ j ≠ 1) :
    ∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ =
      (χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ := by
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  have h1q := Fintype.one_lt_card (α := F)
  have hpos : 0 < Fintype.card F - 1 := by omega
  haveI : NeZero (Fintype.card F - 1) := ⟨hpos.ne'⟩
  set S := Algebra.adjoin ℤ ({ζ} : Set ℂ)
  let iS : S →+* ℂ := S.val
  have hinj : Function.Injective iS := Subtype.val_injective
  have hζS : ζ ∈ S := Algebra.self_mem_adjoin_singleton ℤ ζ
  have hpowS : ∀ i : ℕ, ζ ^ i ∈ iS.range := fun i => ⟨⟨ζ ^ i, S.pow_mem hζS i⟩, rfl⟩
  obtain ⟨χS, rfl⟩ := exists_mulChar_lift iS hinj χ fun x => by
    by_cases hx : x = 0
    · rw [hx, MulChar.map_zero]; exact zero_mem _
    · obtain ⟨i, -, hi⟩ := hζ.eq_pow_of_pow_eq_one (ξ := χ x) (by
        rw [← map_pow, FiniteField.pow_card_sub_one_eq_one x hx, map_one])
      rw [← hi]; exact hpowS i
  obtain ⟨ρS, rfl⟩ := exists_mulChar_lift iS hinj ρ fun x => by
    by_cases hx : x = 0
    · rw [hx, MulChar.map_zero]; exact zero_mem _
    · obtain ⟨i, -, hi⟩ := hζ.eq_pow_of_pow_eq_one (ξ := ρ x) (by
        rw [← map_pow, FiniteField.pow_card_sub_one_eq_one x hx, map_one])
      rw [← hi]; exact hpowS i
  obtain ⟨ψS, rfl⟩ := exists_addChar_lift iS hinj ψ fun x => by
    have hsq : ψ x * ψ x = 1 := by
      rw [← AddChar.map_add_eq_mul, CharTwo.add_self_eq_zero, AddChar.map_zero_eq_one]
    rcases mul_self_eq_one_iff.1 hsq with h1 | h1
    · rw [h1]; exact one_mem _
    · rw [h1]; exact neg_mem (one_mem _)
  -- the Witt vectors
  haveI : CharZero (WittVector 2 F) := witt_charZero F
  obtain ⟨ζW, hζW⟩ := witt_primitiveRoot F
  obtain ⟨φ, hφ⟩ := exists_adjoin_hom hpos hζ hζW
  rw [isPrimitive_iff_comp _ hinj] at hψ
  rw [Stickelberger.orderOf_ringHomComp _ hinj] at hρ
  replace hfrob : ∀ x, ψS (x ^ 2) = ψS x := fun x => hinj (hfrob x)
  replace h : ∀ j < n, χS * ρS ^ j ≠ 1 := fun j hj => by
    have := h j hj
    rwa [MulChar.ringHomComp_pow, ← MulChar.ringHomComp_mul,
      MulChar.ringHomComp_ne_one_iff hinj] at this
  have hR : ∏ j ∈ range n, gaussSum (χS * ρS ^ j) ψS =
      (χS⁻¹ (n : F)) ^ n * gaussSum (χS ^ n) ψS * ∏ j ∈ Ico 1 n, gaussSum (ρS ^ j) ψS := by
    have key := hasseDavenport_local_two (O := WittVector 2 F) hf
      (fun x hx => witt_two_dvd F ((IsLocalRing.residue_eq_zero_iff x).1 hx))
      hζW ((IsLocalRing.residue_eq_zero_iff _).2 (witt_two_not_isUnit F)) ((isPrimitive_iff_comp φ hφ ψS).mpr hψ)
      (fun x => congrArg φ (hfrob x)) (χS.ringHomComp φ)
      (ρS.ringHomComp φ) ((Stickelberger.orderOf_ringHomComp φ hφ ρS).trans hρ) (fun j hj => by
        rw [MulChar.ringHomComp_pow, ← MulChar.ringHomComp_mul,
          MulChar.ringHomComp_ne_one_iff hφ]
        exact h j hj)
    obtain ⟨hl, hr⟩ := map_sides φ χS ρS ψS n
    exact hφ (by rw [hl, hr]; exact key)
  obtain ⟨hl, hr⟩ := map_sides iS χS ρS ψS n
  rw [← hl, ← hr, hR]

end Transfer

variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F]

/-- **The Hasse–Davenport product formula over `ℂ`, characteristic two.** -/
theorem hasseDavenport_complex_two (hp2 : ringChar F = 2) {n : ℕ} (χ ρ : MulChar F ℂ)
    (ψ : AddChar F ℂ) (hρ : orderOf ρ = n) (hψ : ψ.IsPrimitive) (h : ∀ j < n, χ * ρ ^ j ≠ 1) :
    ∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ =
      (χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ := by
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  have h1q := Fintype.one_lt_card (α := F)
  haveI : CharP F 2 := ringChar.of_eq hp2
  obtain ⟨f, -, hf⟩ := FiniteField.card F 2
  have hζ := Complex.isPrimitiveRoot_exp (Fintype.card F - 1) (by omega)
  obtain ⟨ψ₀, hψ₀, hfrob⟩ := FrobeniusAddChar.exists_isPrimitive_frob F
  rw [hp2] at hfrob
  have h₀ := hasseDavenport_of_frob_two hf hζ hψ₀ hfrob χ ρ hρ h
  obtain ⟨c, rfl⟩ := Stickelberger.exists_mulShift hψ₀ ψ
  have hc : c ≠ 0 := by
    rintro rfl
    exact hψ₀ one_ne_zero (by rw [AddChar.mulShift_one]; exact
      (hψ one_ne_zero (by rw [AddChar.mulShift_one, AddChar.mulShift_zero])).elim)
  have hq : (Fintype.card F : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have hX : ∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ₀ ≠ 0 :=
    prod_ne_zero_iff.mpr fun j hj => gaussSum_ne_zero_of_nontrivial hq (h j (mem_range.mp hj)) hψ₀
  have key := lhs_mul_rhs_mulShift n χ ρ ψ₀ (Units.mk0 c hc)
  rw [← h₀, Units.val_mk0, mul_comm (∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ₀)] at key
  exact mul_right_cancel₀ hX key

/-- **The Hasse–Davenport product formula over `ℂ`**, every finite field: for `ρ` of order `n`,
`ψ` primitive and `χ ρ^j ≠ 1` for `j < n`,
`∏_{j<n} g(χ ρ^j, ψ) = χ(n)^{-n} g(χ^n, ψ) ∏_{0<j<n} g(ρ^j, ψ)`. -/
theorem hasseDavenport_complex_all {n : ℕ} (χ ρ : MulChar F ℂ) (ψ : AddChar F ℂ)
    (hρ : orderOf ρ = n) (hψ : ψ.IsPrimitive) (h : ∀ j < n, χ * ρ ^ j ≠ 1) :
    ∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ =
      (χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ := by
  by_cases hp2 : ringChar F = 2
  · exact hasseDavenport_complex_two hp2 χ ρ ψ hρ hψ h
  · exact hasseDavenport_complex hp2 χ ρ ψ hρ hψ h


/-- `(n : F) ≠ 0` when `n` divides `q - 1`. -/
theorem natCast_ne_zero_of_dvd {n : ℕ} (hn : n ∣ Fintype.card F - 1) : (n : F) ≠ 0 := by
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  intro h0
  have h1q := Fintype.one_lt_card (α := F)
  have hp : ringChar F ∣ Fintype.card F - 1 := (ringChar.dvd h0).trans hn
  have hq : ringChar F ∣ Fintype.card F := ringChar.dvd (FiniteField.cast_card_eq_zero F)
  have h1 : ringChar F ∣ 1 := by
    have := Nat.dvd_sub hq hp
    rwa [Nat.sub_sub_self h1q.le] at this
  exact CharP.ringChar_ne_one (Nat.dvd_one.1 h1)

/-- **The Hasse–Davenport product formula over `ℂ`, in full generality**: every finite field,
`ρ` of order `n > 0`, `ψ` primitive, any `χ`. When `χ` lies in the group generated by `ρ` both
sides are `∏_{j<n} g(ρ^j)`. -/
theorem hasseDavenport_complex_general {n : ℕ} (hn : 0 < n) (χ ρ : MulChar F ℂ)
    (ψ : AddChar F ℂ) (hρ : orderOf ρ = n) (hψ : ψ.IsPrimitive) :
    ∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ =
      (χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ := by
  by_cases hall : ∀ j < n, χ * ρ ^ j ≠ 1
  · exact hasseDavenport_complex_all χ ρ ψ hρ hψ hall
  push_neg at hall
  obtain ⟨k, hk, hχk⟩ := hall
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  have hρn : ρ ^ n = 1 := hρ ▸ pow_orderOf_eq_one ρ
  have hχ : χ = ρ ^ (n - k) := by
    calc χ = χ * ρ ^ k * ρ ^ (n - k) := by
          rw [mul_assoc, ← pow_add, Nat.add_sub_cancel' hk.le, hρn, mul_one]
      _ = ρ ^ (n - k) := by rw [hχk, one_mul]
  have hχn : χ ^ n = 1 := by rw [hχ, ← pow_mul, mul_comm, pow_mul, hρn, one_pow]
  have hnF : (n : F) ≠ 0 := natCast_ne_zero_of_dvd
    (hρ ▸ orderOf_dvd_of_pow_eq_one (Stickelberger.mulChar_pow_card_sub_one ρ))
  have hu : (χ⁻¹ (n : F)) ^ n = 1 := by
    rw [← MulChar.pow_apply' χ⁻¹ hn.ne', inv_pow, hχn, inv_one,
      MulChar.one_apply (Ne.isUnit hnF)]
  have hL : ∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ = ∏ j ∈ range n, gaussSum (ρ ^ j) ψ := by
    rw [← prod_pow_add hn hρn (n - k) (fun σ => gaussSum σ ψ)]
    refine prod_congr rfl fun j _ => ?_
    rw [hχ, ← pow_add, add_comm]
  rw [hL, hu, hχn, gaussSum_one_eq hψ, prod_Ico_eq_neg hψ ρ hn]
  ring

end HasseDavenport
