import QOU.Transcendental.Zeta.GammaGaussSpectralDual.GaussTateTypeIff

/-!
# Balanced Gauss monomials are of Tate type

One direction of Stickelberger's criterion, over every finite field.

Archimedean step: T3 gaussTateType_of_isBalanced
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex Finset
variable {F : Type*} [Field F] [Fintype F]

/-- A balanced Gauss monomial is a root of unity times `q^{w_m(1)}`, over every finite field. -/
theorem gaussTateType_of_isBalanced {N : ℕ} {χ : MulChar F ℂ} (hχ : orderOf χ = N)
    {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) {m : Monomial} (hm : IsLevel N m)
    (hb : IsBalanced N m) : GaussTateType N χ ψ m (weight m 1) := by
  obtain ⟨p, hcp⟩ := CharP.exists F
  haveI := hcp
  obtain ⟨f, hp, hf⟩ := FiniteField.card F p
  haveI : Fact p.Prime := ⟨hp⟩
  have h1q := Fintype.one_lt_card (α := F)
  refine (gaussTateType_iff p hf hχ hψ hm _).mpr fun t ht => ?_
  have hpN : IsCoprime (p : ℤ) (N : ℤ) := by
    rw [Nat.isCoprime_iff_coprime, hp.coprime_iff_not_dvd]
    intro h
    have h1 : N ∣ Fintype.card F - 1 := by
      rw [← hχ]; exact orderOf_dvd_of_pow_eq_one (Stickelberger.mulChar_pow_card_sub_one χ)
    have h2 : p ∣ Fintype.card F := hf ▸ dvd_pow_self p f.pos.ne'
    have h3 := Nat.dvd_sub h2 (h.trans h1)
    rw [Nat.sub_sub_self h1q.le] at h3
    exact hp.one_lt.ne' (Nat.dvd_one.mp h3)
  rw [sum_congr rfl fun i _ => hb _ ((hpN.pow_left).mul_left ht), sum_const, card_range,
    nsmul_eq_mul]

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
