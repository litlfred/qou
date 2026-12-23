import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsConjCompare
import BraidKnotOctonion.BMWThreeStrands

/-!
# The KZ monodromy satisfies the BMW relations if it does on three strands

Residues `Ω₁` on `n + 1` strands in an algebra `A₁` and residues `Ω₂` on three strands in an algebra
`A₂`, both read in an algebra `B` for `3 (n + 1)` strands. For `κ` where the collisions of blocks of
`n + 1` and of blocks of three strands are non-resonant (all `κ` near `0`,
`eventually_nonResonant`), the first pair of generators on `n + 1` strands is conjugate to the
pair on three strands (`exists_conj_compare`). So the BMW relations on three strands give those on
`n + 1` strands (`isBMWRep_of_three`).

Archimedean step: T3 `kz_isBMWRep_of_three`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD

open KZHolonomy KZHolonomy.General KZHolonomy.Cabling QOU.KZ.FuchsianFormal QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.CableBraid (len)

variable {A₁ A₂ B : Type*} [NormedRing A₁] [NormedAlgebra ℂ A₁] [CompleteSpace A₁]
  [NormedRing A₂] [NormedAlgebra ℂ A₂] [CompleteSpace A₂]
  [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B]

/-- **The relations on `n + 1` strands from three strands**, for the KZ monodromy. -/
theorem kz_isBMWRep_of_three {n L : ℕ} (hL : L = len n 2) (hn : 2 ≤ n) (hkL : 2 ≤ L) (hnL : n ≤ L)
    {P₁ : Equiv.Perm (Fin (n + 1)) →* A₁} {Ω₁ : Fin (n + 1) → Fin (n + 1) → A₁}
    {P₂ : Equiv.Perm (Fin (2 + 1)) →* A₂} {Ω₂ : Fin (2 + 1) → Fin (2 + 1) → A₂}
    {R : Equiv.Perm (Fin (L + 1)) →* B} {Θ : Fin (L + 1) → Fin (L + 1) → B}
    (hΩ₁ : FourT Ω₁) (hP₁ : Equivariant P₁ Ω₁) (hΩ₂ : FourT Ω₂) (hP₂ : Equivariant P₂ Ω₂)
    (hΘ : FourT Θ) (hR : Equivariant R Θ) (f₁ : A₁ →A[ℂ] B) (hf₁ : Function.Injective f₁)
    (f₂ : A₂ →A[ℂ] B)
    (hΩf₁ : ∀ a b, f₁ (Ω₁ a b) = Θ (a.castLE (by omega)) (b.castLE (by omega)))
    (hPf₁ : ∀ j : Fin n, f₁ (P₁ (adjSwap j)) = R (adjSwap (j.castLE hnL)))
    (hΩf₂ : ∀ a b, f₂ (Ω₂ a b) = Θ (a.castLE (by omega)) (b.castLE (by omega)))
    (hPf₂ : ∀ j : Fin 2, f₂ (P₂ (adjSwap j)) = R (adjSwap (j.castLE hkL)))
    (κ : ℂ) (h₁ : NonResonant (κ • clusterSum (fun x : Fin (L + 1) => (x : ℕ) / (n + 1)) Θ))
    (h₂ : NonResonant (κ • clusterSum (fun x : Fin (L + 1) => (x : ℕ) / (2 + 1)) Θ))
    {z r r' δ : ℂ} (hzr : z * r ≠ 0) {e : Fin n → A₁} {e₀ e₁ : A₂}
    (he : ∀ i, (z * r) • e i = 1 + z • (kzBraidRepOf hΩ₁ κ hP₁ (σ i) : A₁) -
      (kzBraidRepOf hΩ₁ κ hP₁ (σ i) : A₁) * kzBraidRepOf hΩ₁ κ hP₁ (σ i))
    (h : ThreeStrand z r r' δ (kzBraidRepOf hΩ₂ κ hP₂ (σ 0) : A₂) (kzBraidRepOf hΩ₂ κ hP₂ (σ 1))
      e₀ e₁)
    (hc : e₀ * kzBraidRepOf hΩ₂ κ hP₂ (σ 1) * e₀ = r' • e₀) (hl : e₀ * e₁ * e₀ = e₀) :
    IsBMWRep n z r r' δ (fun i => (kzBraidRepOf hΩ₁ κ hP₁ (σ i) : A₁)) e := by
  obtain ⟨D, hD⟩ := exists_conj_compare hL hn hkL hnL hΩ₁ hP₁ hΩ₂ hP₂ hΘ hR f₁ f₂ hΩf₁ hPf₁ hΩf₂
    hPf₂ κ h₁ h₂
  exact isBMWRep_of_three hn (isUnit_iff_ne_zero.2 hzr) (kzBraidRepOf hΩ₁ κ hP₁) he h hc hl
    f₁.toAlgHom hf₁ f₂.toAlgHom D (hD 0) (hD 1)

end QOU.KohnoBCD
