import QOU.Transcendental.BraidsAndKnots.AssociatorKZ.IsUnitTpow

/-!
# `AssociatorKZ`, step 10 of 13: `kz_associator`

Split from `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.AssociatorKZ`. Names and namespaces are unchanged.

Archimedean step: `kz_associator`
-/

set_option autoImplicit false

namespace QOU.KZ.AssociatorKZ
open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- **The KZ associator.** For residues `A, B` and the normalised formal solutions `H₀` (at `0`,
coefficients `kzM0 A B`) and `H₁` (at `1`, coefficients `kzM0 B A`), there is a unique `Φ` with
`G₀(t) = G₁(t) Φ` on `(0, 1)`, and it is a unit. -/
theorem kz_associator (A B : R) (H₀ H₁ : ℕ → R) (h₀ : H₀ 0 = 1)
    (hH₀ : IsFormalGauge (kzM0 A B) H₀) (h₁ : H₁ 0 = 1) (hH₁ : IsFormalGauge (kzM0 B A) H₁) :
    ∃! Φ : R, IsUnit Φ ∧ ∀ t ∈ Ioo (0 : ℝ) 1, G₀ A H₀ t = G₁ B H₁ t * Φ := by
  have hS₀ := isKZSol_G₀ A B H₀ h₀ hH₀
  have hS₁ := isKZSol_G₁ A B H₁ h₁ hH₁
  obtain ⟨δ₀, hδ₀, hδ₀1, hu₀⟩ := exists_isUnit_series (boundedOn_kz_solution A B H₀ h₀ hH₀) h₀
  obtain ⟨δ₁, hδ₁, hδ₁1, hu₁⟩ := exists_isUnit_series (boundedOn_kz_solution B A H₁ h₁ hH₁) h₁
  -- the two base points
  set s := δ₀ / 2
  set t := 1 - δ₁ / 2
  have hs : s ∈ Ioo (0 : ℝ) 1 := ⟨by positivity, by simp only [s]; linarith⟩
  have ht : t ∈ Ioo (0 : ℝ) 1 := ⟨by simp only [t]; linarith, by simp only [t]; linarith⟩
  have hU₀ : IsUnit (G₀ A H₀ s) :=
    (hu₀ s ⟨hs.1, by simp only [s]; linarith⟩).mul (isUnit_tpow A s)
  have hU₁ : IsUnit (G₁ B H₁ t) :=
    (hu₁ (1 - t) ⟨by simp only [t]; linarith, by simp only [t]; linarith⟩).mul
      (isUnit_tpow B (1 - t))
  set Φ := Ring.inverse (G₁ B H₁ t) * G₀ A H₀ t
  set Ψ := Ring.inverse (G₀ A H₀ s) * G₁ B H₁ s
  have hΦ : EqOn (G₀ A H₀) (fun u => G₁ B H₁ u * Φ) (Ioo 0 1) := eqOn_mul_of_isUnit hS₁ hS₀ ht hU₁
  have hΨ : EqOn (G₁ B H₁) (fun u => G₀ A H₀ u * Ψ) (Ioo 0 1) := eqOn_mul_of_isUnit hS₀ hS₁ hs hU₀
  have hΨΦ : Ψ * Φ = 1 := by
    have e1 : G₀ A H₀ s = G₁ B H₁ s * Φ := hΦ hs
    have e2 : G₁ B H₁ s = G₀ A H₀ s * Ψ := hΨ hs
    have e : G₀ A H₀ s * 1 = G₀ A H₀ s * (Ψ * Φ) := by
      rw [mul_one, ← mul_assoc, ← e2, ← e1]
    exact (hU₀.mul_left_cancel e).symm
  have hΦΨ : Φ * Ψ = 1 := by
    have e1 : G₀ A H₀ t = G₁ B H₁ t * Φ := hΦ ht
    have e2 : G₁ B H₁ t = G₀ A H₀ t * Ψ := hΨ ht
    have e : G₁ B H₁ t * 1 = G₁ B H₁ t * (Φ * Ψ) := by
      rw [mul_one, ← mul_assoc, ← e1, ← e2]
    exact (hU₁.mul_left_cancel e).symm
  refine ⟨Φ, ⟨⟨⟨Φ, Ψ, hΦΨ, hΨΦ⟩, rfl⟩, fun u hu => hΦ hu⟩, fun Φ' ⟨_, hΦ'⟩ => ?_⟩
  exact hU₁.mul_left_cancel ((hΦ' t ht).symm.trans (hΦ ht))

/-- `Φ_KZ`, the associator of `kz_associator`. -/
noncomputable def phiKZ (A B : R) (H₀ H₁ : ℕ → R) (h₀ : H₀ 0 = 1)
    (hH₀ : IsFormalGauge (kzM0 A B) H₀) (h₁ : H₁ 0 = 1) (hH₁ : IsFormalGauge (kzM0 B A) H₁) : R :=
  (kz_associator A B H₀ H₁ h₀ hH₀ h₁ hH₁).exists.choose

end QOU.KZ.AssociatorKZ
