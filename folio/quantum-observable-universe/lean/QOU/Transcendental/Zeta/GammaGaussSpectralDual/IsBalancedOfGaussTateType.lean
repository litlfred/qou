import QOU.Transcendental.Zeta.GammaGaussSpectralDual.GaussTateTypeIff

/-!
# Gauss monomials of Tate type are balanced when `p ≡ 1 (mod N)`

The hypothesis on `p` cannot be dropped: see `exists_gaussTateType_not_isBalanced`.

Archimedean step: T3 isBalanced_of_gaussTateType
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex Finset
variable {F : Type*} [Field F] [Fintype F]

/-- For a field of characteristic `p ≡ 1 (mod N)`, a Gauss monomial that is a root of unity times
`q^{w_m(1)}` is balanced. -/
theorem isBalanced_of_gaussTateType (p : ℕ) [hp : Fact p.Prime] [CharP F p] {N : ℕ}
    (hpN : p ≡ 1 [MOD N]) {χ : MulChar F ℂ} (hχ : orderOf χ = N)
    {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) {m : Monomial} (hm : IsLevel N m)
    (h : GaussTateType N χ ψ m (weight m 1)) : IsBalanced N m := by
  obtain ⟨f, -, hf⟩ := FiniteField.card F p
  have h1q := Fintype.one_lt_card (α := F)
  have hN : 0 < N := by
    rw [← hχ]
    exact orderOf_pos_iff.mpr (isOfFinOrder_iff_pow_eq_one.mpr
      ⟨_, by omega, Stickelberger.mulChar_pow_card_sub_one χ⟩)
  intro t ht
  have h1 := (gaussTateType_iff p hf hχ hψ hm _).mp h t ht
  have h2 : ∀ i ∈ range (f : ℕ), weight m (p ^ i * t) = weight m t := fun i _ => by
    refine weight_congr hN (fun a ha => (hm a ha).imp fun _ h => h.1) ?_
    have h3 : ((p : ℤ)) ^ i ≡ 1 [ZMOD N] := by
      simpa using (Int.natCast_modEq_iff.mpr hpN).pow i
    simpa using h3.mul_right t
  rw [sum_congr rfl h2, sum_const, card_range, nsmul_eq_mul] at h1
  exact mul_left_cancel₀ (Nat.cast_ne_zero.mpr f.pos.ne') h1

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
