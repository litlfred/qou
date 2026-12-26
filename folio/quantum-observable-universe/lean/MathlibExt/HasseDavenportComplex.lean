import MathlibExt.HasseDavenportExact
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# The Hasse–Davenport product formula over `ℂ`, odd characteristic

For a finite field `F` of odd characteristic, `ρ` of order `n`, `ψ` primitive and `χ ρ^j ≠ 1` for
`j < n`: `∏_{j<n} g(χ ρ^j) = χ(n)^{-n} g(χ^n) ∏_{0<j<n} g(ρ^j)` (`hasseDavenport_complex`).

The additive character is first replaced by one fixed by Frobenius (the quotient of the two sides
does not depend on it, `lhs_mul_rhs_mulShift`). The values of the characters are algebraic
integers; the ring of algebraic integers embeds in a local domain of residue characteristic `p`
(`Stickelberger.exists_localDomain`), where `hasseDavenport_local` applies.
-/

set_option autoImplicit false
open Finset

namespace HasseDavenport

universe u
variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F]

omit [IsDomain F] in
/-- The two sides of the formula commute with ring homomorphisms of the coefficients. -/
theorem map_sides {A B : Type*} [CommRing A] [CommRing B] (j : A →+* B) (χ ρ : MulChar F A)
    (ψ : AddChar F A) (n : ℕ) :
    j (∏ k ∈ range n, gaussSum (χ * ρ ^ k) ψ) =
        ∏ k ∈ range n, gaussSum (χ.ringHomComp j * (ρ.ringHomComp j) ^ k)
          ((j : A →* B).compAddChar ψ) ∧
      j ((χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ k ∈ Ico 1 n, gaussSum (ρ ^ k) ψ) =
        ((χ.ringHomComp j)⁻¹ (n : F)) ^ n * gaussSum ((χ.ringHomComp j) ^ n)
          ((j : A →* B).compAddChar ψ) *
          ∏ k ∈ Ico 1 n, gaussSum ((ρ.ringHomComp j) ^ k) ((j : A →* B).compAddChar ψ) := by
  constructor
  · rw [map_prod]
    refine prod_congr rfl fun k _ => ?_
    rw [MulChar.ringHomComp_pow, ← MulChar.ringHomComp_mul, Stickelberger.gaussSum_map]
  · rw [map_mul, map_mul, map_pow, map_prod, MulChar.ringHomComp_inv, MulChar.ringHomComp_apply,
      MulChar.ringHomComp_pow, Stickelberger.gaussSum_map]
    congr 1
    refine prod_congr rfl fun k _ => ?_
    rw [MulChar.ringHomComp_pow, Stickelberger.gaussSum_map]

open IsLocalRing Stickelberger in
/-- **Hasse–Davenport for an additive character fixed by Frobenius**, over any domain of
characteristic zero containing the `(q-1)`-th roots of unity, residue characteristic `p` odd. -/
theorem hasseDavenport_of_frob {D : Type u} [CommRing D] [IsDomain D] [CharZero D] (p : ℕ)
    [Fact p.Prime] (hp2 : p ≠ 2) [CharP F p] {f : ℕ} (hf : Fintype.card F = p ^ f) {ζ : D}
    (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1)) {ψ : AddChar F D} (hψ : ψ.IsPrimitive)
    (hfrob : ∀ x, ψ (x ^ p) = ψ x) {n : ℕ} (χ ρ : MulChar F D) (hρ : orderOf ρ = n)
    (h : ∀ j < n, χ * ρ ^ j ≠ 1) :
    ∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ =
      (χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ := by
  have h1q := Fintype.one_lt_card (α := F)
  have hpos : 0 < Fintype.card F - 1 := by omega
  set R := integralClosure ℤ D
  have hinj : Function.Injective R.subtype := Subtype.val_injective
  obtain ⟨χR, rfl⟩ := exists_mulChar_integral χ
  obtain ⟨ρR, rfl⟩ := exists_mulChar_integral ρ
  obtain ⟨ψR, rfl⟩ := exists_addChar_integral ψ
  obtain ⟨ζR, rfl⟩ : ∃ z : R, R.subtype z = ζ := ⟨⟨ζ, hζ.isIntegral hpos⟩, rfl⟩
  replace hζ := IsPrimitiveRoot.of_map_of_injective (f := R.subtype) hζ hinj
  rw [isPrimitive_iff_comp _ hinj] at hψ
  rw [Stickelberger.orderOf_ringHomComp _ hinj] at hρ
  replace hfrob : ∀ x, ψR (x ^ p) = ψR x := fun x => hinj (hfrob x)
  replace h : ∀ j < n, χR * ρR ^ j ≠ 1 := fun j hj => by
    have := h j hj
    rwa [MulChar.ringHomComp_pow, ← MulChar.ringHomComp_mul,
      MulChar.ringHomComp_ne_one_iff hinj] at this
  have hR : ∏ j ∈ range n, gaussSum (χR * ρR ^ j) ψR =
      (χR⁻¹ (n : F)) ^ n * gaussSum (χR ^ n) ψR * ∏ j ∈ Ico 1 n, gaussSum (ρR ^ j) ψR := by
    obtain ⟨g₀, hg₀⟩ := IsCyclic.exists_generator (α := Fˣ)
    obtain ⟨O, _, _, _, i₀, ι, hi₀, -⟩ := exists_localDomain hζ hg₀
    haveI : CharZero O := charZero_of_injective_ringHom hi₀
    have hpB : residue O (p : O) = 0 := by
      rw [map_natCast, ← map_natCast ι, CharP.cast_eq_zero, map_zero]
    have key := hasseDavenport_local (O := O) p hp2 hf (hζ.map_of_injective hi₀) hpB
      ((isPrimitive_iff_comp i₀ hi₀ ψR).mpr hψ)
      (fun x => congrArg i₀ (hfrob x)) (χR.ringHomComp i₀)
      (ρR.ringHomComp i₀) ((Stickelberger.orderOf_ringHomComp i₀ hi₀ ρR).trans hρ) (fun j hj => by
        rw [MulChar.ringHomComp_pow, ← MulChar.ringHomComp_mul,
          MulChar.ringHomComp_ne_one_iff hi₀]
        exact h j hj)
    obtain ⟨hl, hr⟩ := map_sides i₀ χR ρR ψR n
    exact hi₀ (by rw [hl, hr]; exact key)
  obtain ⟨hl, hr⟩ := map_sides R.subtype χR ρR ψR n
  rw [← hl, ← hr, hR]

/-- **The Hasse–Davenport product formula over `ℂ`, odd characteristic.** -/
theorem hasseDavenport_complex (hp2 : ringChar F ≠ 2) {n : ℕ} (χ ρ : MulChar F ℂ)
    (ψ : AddChar F ℂ) (hρ : orderOf ρ = n) (hψ : ψ.IsPrimitive) (h : ∀ j < n, χ * ρ ^ j ≠ 1) :
    ∏ j ∈ range n, gaussSum (χ * ρ ^ j) ψ =
      (χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Ico 1 n, gaussSum (ρ ^ j) ψ := by
  obtain ⟨_, rfl⟩ := Stickelberger.exists_field F
  have h1q := Fintype.one_lt_card (α := F)
  haveI hpF : Fact (ringChar F).Prime := ⟨CharP.char_is_prime F _⟩
  obtain ⟨f, -, hf⟩ := FiniteField.card F (ringChar F)
  have hζ := Complex.isPrimitiveRoot_exp (Fintype.card F - 1) (by omega)
  obtain ⟨ψ₀, hψ₀, hfrob⟩ := FrobeniusAddChar.exists_isPrimitive_frob F
  have h₀ := hasseDavenport_of_frob (ringChar F) hp2 hf hζ hψ₀ hfrob χ ρ hρ h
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

end HasseDavenport
