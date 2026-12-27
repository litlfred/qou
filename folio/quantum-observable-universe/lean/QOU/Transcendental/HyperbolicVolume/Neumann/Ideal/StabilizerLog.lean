import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealTube
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.NbhdSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.IntConst
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.SheetSmul

/-!
# The change of the logarithm of an ideal point under its stabilizer

Archimedean step: T1 exists_stabilizer_log
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Core.SlTwoEntries QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **The logarithm of an ideal point.** On the neighbourhood of the ideal point, the logarithm of its linear form changes under an element of the
stabilizer by a constant. The constant is additive, and it is a logarithm of the scale of the linear form, up to sign. -/
theorem exists_stabilizer_log {Γ : Subgroup SL2C} {u : (Fin 3 → ℝ) → SL2C} {H : SL2} {κ s : ℝ} (hκ : 0 ≤ κ) (hs : 0 ≤ s)
    (hH : IsAxisCoord Γ (toSL2C H) ∧ s = 0 ∨ IsCuspCoord Γ (toSL2C H) ∧ κ = 0) {x : Fin 2 → ℂ}
    (hx : x 0 * (toSL2C H)⁻¹ 0 0 + x 1 * (toSL2C H)⁻¹ 1 0 = 0) {β : (Fin 3 → ℝ) → SL2C} {l : (Fin 3 → ℝ) → ℂ} {K : ℝ}
    (h : IsIdealChart u x (idealNbhd H (horoTube κ s)) β l K)
    (hu : ∀ γ : Γ, ∀ p ∈ idealNbhd H (horoTube κ s), γ • p ∈ idealNbhd H (horoTube κ s) → SameFrame (u (γ • p)) (γ * u p)) :
    ∃ m : Γ → ℂ, (∀ δ δ' : Γ, (toSL2C H * δ * (toSL2C H)⁻¹) 1 0 = 0 → (toSL2C H * δ' * (toSL2C H)⁻¹) 1 0 = 0 → m (δ * δ') = m δ + m δ') ∧
      ∀ δ : Γ, (toSL2C H * δ * (toSL2C H)⁻¹) 1 0 = 0 →
        (∃ e : ℂ, e ≠ 0 ∧ Complex.exp (2 * m δ) = e ^ 2 ∧ ∀ j, x 0 * (δ : SL2C) 0 j + x 1 * (δ : SL2C) 1 j = e * x j) ∧
        ∀ p ∈ idealNbhd H (horoTube κ s), δ • p ∈ idealNbhd H (horoTube κ s) ∧ l (δ • p) = l p + m δ := by
  set M := idealNbhd H (horoTube κ s) with hM
  obtain ⟨hm, hMo, hMc⟩ := idealNbhd_space hκ hs H
  have hMu : M ⊆ upperHalfSpace := fun p hp => hp.1
  have hMcon : IsPreconnected M := isPreconnected_iff_preconnectedSpace.2 inferInstance
  obtain ⟨p₀, hp₀⟩ : M.Nonempty := nonempty_coe_sort.1 inferInstance
  have hinv : ∀ δ : Γ, (toSL2C H * δ * (toSL2C H)⁻¹) 1 0 = 0 → ∀ p ∈ M, δ • p ∈ M := fun δ h0 p hp => smul_mem_idealNbhd hκ hs hH δ.2 h0 hp
  -- the square of the form
  have hsq : ∀ δ : Γ, (toSL2C H * δ * (toSL2C H)⁻¹) 1 0 = 0 → ∀ e : ℂ, (∀ j, x 0 * (δ : SL2C) 0 j + x 1 * (δ : SL2C) 1 j = e * x j) → ∀ p ∈ M,
      Complex.exp (2 * l (δ • p)) = e ^ 2 * Complex.exp (2 * l p) := fun δ h0 e he p hp => by
    have hq := hinv δ h0 p hp
    have c1 : ∀ {g g' : SL2C}, SameFrame g g' → (x 0 * g 0 1 + x 1 * g 1 1) ^ 2 = (x 0 * g' 0 1 + x 1 * g' 1 1) ^ 2 := fun {g g'} hg => by
      rcases hg with rfl | rfl
      · rfl
      · have hn : ∀ i, (-g') i 1 = -g' i 1 := fun i => rfl
        rw [hn, hn]; ring
    have a1 : columnForm x β (δ • p) ^ 2 = columnForm x u (δ • p) ^ 2 := (c1 (h.sheet.same _ hq)).symm
    have a2 : columnForm x β p ^ 2 = columnForm x u p ^ 2 := (c1 (h.sheet.same _ hp)).symm
    have a3 : columnForm x u (δ • p) ^ 2 = e ^ 2 * columnForm x u p ^ 2 := by
      refine (c1 (hu δ p hp hq)).trans ?_
      rw [mul_entry, mul_entry]
      have e0 := he 0
      have e1 := he 1
      unfold columnForm
      rw [← mul_pow]; congr 1
      linear_combination u p 0 1 * e0 + u p 1 1 * e1
    rw [two_mul, two_mul, Complex.exp_add, Complex.exp_add, ← h.exp _ hq, ← h.exp _ hp, ← sq, ← sq, a1, a2, a3]
  have hconst : ∀ δ : Γ, (toSL2C H * δ * (toSL2C H)⁻¹) 1 0 = 0 → ∀ p ∈ M, l (δ • p) - l p = l (δ • p₀) - l p₀ := fun δ h0 p hp => by
    obtain ⟨e, he⟩ := diag_zpow_and_row.2 hx h0
    have hc : ContinuousOn (fun p => l (δ • p) - l p - (l (δ • p₀) - l p₀)) M :=
      ((h.smooth.continuousOn.comp (fun p hp => (contDiffAt_smul δ (hMu hp)).continuousAt.continuousWithinAt) (hinv δ h0)).sub h.smooth.continuousOn).sub continuousOn_const
    obtain ⟨n, hn⟩ := exists_int_const hMcon hc fun q hq => by
      have hne : ∀ z, Complex.exp z ≠ 0 := Complex.exp_ne_zero
      have a1 := hsq δ h0 e he q hq
      have a2 := hsq δ h0 e he p₀ hp₀
      have he0 : e ^ 2 ≠ 0 := fun h => by rw [h, zero_mul] at a1; exact hne _ a1
      rw [show 2 * (l (δ • q) - l q - (l (δ • p₀) - l p₀)) = 2 * l (δ • q) - 2 * l q - (2 * l (δ • p₀) - 2 * l p₀) by ring, Complex.exp_sub, Complex.exp_sub,
        Complex.exp_sub, a1, a2, mul_div_cancel_right₀ _ (hne _), mul_div_cancel_right₀ _ (hne _), div_self he0]
    have h1 := hn p₀ hp₀
    simp only [sub_self] at h1
    have h2 := hn p hp
    simp only at h2
    rw [← h1] at h2
    exact sub_eq_zero.1 h2
  refine ⟨fun δ => l (δ • p₀) - l p₀, fun δ δ' h0 h0' => ?_, fun δ h0 => ⟨?_, fun p hp => ⟨hinv δ h0 p hp, ?_⟩⟩⟩
  · show l ((δ * δ') • p₀) - l p₀ = _
    have := hconst δ h0 (δ' • p₀) (hinv δ' h0' p₀ hp₀)
    rw [mul_smul]
    linear_combination this
  · obtain ⟨e, he⟩ := diag_zpow_and_row.2 hx h0
    have a2 := hsq δ h0 e he p₀ hp₀
    refine ⟨e, fun h => ?_, ?_, he⟩
    · rw [h, zero_pow two_ne_zero, zero_mul] at a2; exact Complex.exp_ne_zero _ a2
    · rw [show 2 * (l (δ • p₀) - l p₀) = 2 * l (δ • p₀) - 2 * l p₀ by ring, Complex.exp_sub, a2, mul_div_assoc, div_self (Complex.exp_ne_zero _), mul_one]
  · have := hconst δ h0 p hp
    linear_combination this

end QOU.HyperbolicVolume.Neumann
