import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsConjFirst

/-!
# Comparing two numbers of strands

Let `k ≤ n`. The KZ monodromy of `n + 1` strands, restricted to the first `k + 1`, is conjugate to
the KZ monodromy of `k + 1` strands. Both are read in the algebra `B` of `(n + 1)(k + 1)` strands,
where `exists_conj_first` applies to blocks of `n + 1` and to blocks of `k + 1`; no statement
about blocks of different sizes is needed.

Archimedean step: T3 `exists_conj_compare`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.KZ.FuchsianFormal QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.CableBraid

variable {A₁ A₂ B : Type*} [NormedRing A₁] [NormedAlgebra ℂ A₁] [CompleteSpace A₁]
  [NormedRing A₂] [NormedAlgebra ℂ A₂] [CompleteSpace A₂]
  [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B]

/-- **The first `k + 1` of `n + 1` strands.** -/
theorem exists_conj_compare {n k L : ℕ} (hL : L = len n k) (hk : k ≤ n) (hkL : k ≤ L) (hnL : n ≤ L)
    {P₁ : Equiv.Perm (Fin (n + 1)) →* A₁} {Ω₁ : Fin (n + 1) → Fin (n + 1) → A₁}
    {P₂ : Equiv.Perm (Fin (k + 1)) →* A₂} {Ω₂ : Fin (k + 1) → Fin (k + 1) → A₂}
    {R : Equiv.Perm (Fin (L + 1)) →* B} {Θ : Fin (L + 1) → Fin (L + 1) → B}
    (hΩ₁ : FourT Ω₁) (hP₁ : Equivariant P₁ Ω₁) (hΩ₂ : FourT Ω₂) (hP₂ : Equivariant P₂ Ω₂)
    (hΘ : FourT Θ) (hR : Equivariant R Θ) (f₁ : A₁ →A[ℂ] B) (f₂ : A₂ →A[ℂ] B)
    (hΩf₁ : ∀ a b, f₁ (Ω₁ a b) = Θ (a.castLE (by omega)) (b.castLE (by omega)))
    (hPf₁ : ∀ j : Fin n, f₁ (P₁ (adjSwap j)) = R (adjSwap (j.castLE hnL)))
    (hΩf₂ : ∀ a b, f₂ (Ω₂ a b) = Θ (a.castLE (by omega)) (b.castLE (by omega)))
    (hPf₂ : ∀ j : Fin k, f₂ (P₂ (adjSwap j)) = R (adjSwap (j.castLE hkL)))
    (κ : ℂ) (h₁ : NonResonant (κ • clusterSum (fun x : Fin (L + 1) => (x : ℕ) / (n + 1)) Θ))
    (h₂ : NonResonant (κ • clusterSum (fun x : Fin (L + 1) => (x : ℕ) / (k + 1)) Θ)) :
    ∃ D : Bˣ, ∀ j : Fin k, f₁ (kzBraidRepOf hΩ₁ κ hP₁ (σ (j.castLE hk)) : A₁) =
      D * f₂ (kzBraidRepOf hΩ₂ κ hP₂ (σ j) : A₂) * (D⁻¹ : Bˣ) := by
  obtain ⟨C₁, h1⟩ := exists_conj_first (m := k) (hL.trans (by unfold len; ring)) hnL hΩ₁ hP₁ hΘ hR
    f₁ hΩf₁ hPf₁ κ h₁
  obtain ⟨C₂, h2⟩ := exists_conj_first hL hkL hΩ₂ hP₂ hΘ hR f₂ hΩf₂ hPf₂ κ h₂
  refine ⟨C₁⁻¹ * C₂, fun j => ?_⟩
  have h3 := (h1 (j.castLE hk)).symm.trans (h2 j)
  rw [mul_inv_rev, inv_inv, Units.val_mul, Units.val_mul]
  calc _ = (C₁⁻¹ : Bˣ) * (C₁ * f₁ (kzBraidRepOf hΩ₁ κ hP₁ (σ (j.castLE hk)) : A₁) *
        (C₁⁻¹ : Bˣ)) * C₁ := by simp only [mul_assoc, Units.inv_mul_cancel_left, Units.inv_mul,
          mul_one]
    _ = _ := by rw [h3]; simp only [mul_assoc]

end KZHolonomy.Cabling
