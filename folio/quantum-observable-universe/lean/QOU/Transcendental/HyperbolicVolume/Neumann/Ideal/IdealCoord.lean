import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.AxisStabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.SmulCoordPt

/-!
# Coordinates at an ideal point

Archimedean step: T1 exists_ideal_coord
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.SlTwoEntries QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- The ideal point `H⁻¹ ∞` is the end of the axis of a loxodromic element of `Γ`, and `H` moves the axis to the geodesic from `0` to `∞`. -/
structure IsAxisCoord (Γ : Subgroup SL2C) (H : SL2C) : Prop where
  lox : ∃ γ ∈ Γ, (H * γ * H⁻¹) 1 0 = 0 ∧ (H * γ * H⁻¹) 0 1 = 0 ∧ 1 < Complex.normSq ((H * γ * H⁻¹) 0 0)
  diag : ∀ δ ∈ Γ, (H * δ * H⁻¹) 1 0 = 0 → (H * δ * H⁻¹) 0 1 = 0

/-- The ideal point `H⁻¹ ∞` is a cusp of `Γ`. -/
structure IsCuspCoord (Γ : Subgroup SL2C) (H : SL2C) : Prop where
  par : ∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, SameFrame γ (H⁻¹ * slMk 1 b 0 1 (by simp) * H)
  norm : ∀ δ ∈ Γ, (H * δ * H⁻¹) 1 0 = 0 → Complex.normSq ((H * δ * H⁻¹) 0 0) = 1

/-- **The two kinds of ideal points** with a nontrivial stabilizer. -/
theorem exists_ideal_coord {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {H₀ : SL2C} (hH : ∃ γ ∈ Γ, γ ≠ 1 ∧ (H₀ * γ * H₀⁻¹) 1 0 = 0) :
    ∃ H : SL2, (∀ i, (toSL2C H)⁻¹ i 0 = H₀⁻¹ i 0) ∧ (IsAxisCoord Γ (toSL2C H) ∨ IsCuspCoord Γ (toSL2C H)) := by
  by_cases hL : ∃ n : SL2C, n 1 0 = 0 ∧ n 0 0 = 1 ∧ ∃ γ' ∈ Γ, (n * H₀ * γ' * (n * H₀)⁻¹) 1 0 = 0 ∧ (n * H₀ * γ' * (n * H₀)⁻¹) 0 1 = 0 ∧
        1 < Complex.normSq ((n * H₀ * γ' * (n * H₀)⁻¹) 0 0)
  · obtain ⟨n, n1, n0, γ, hγ, a, b, c⟩ := hL
    obtain ⟨H, hH'⟩ := exists_toSL2C (n * H₀)
    refine ⟨H, fun i => ?_, .inl ?_⟩
    · have n2 : n 1 1 = 1 := by have := sl_det n; rwa [n1, n0, mul_zero, sub_zero, one_mul] at this
      obtain ⟨i0, -, i2, -⟩ := inv_entries n
      rw [hH', mul_inv_rev, mul_entry, i0, i2, n1, n2]; ring
    · rw [hH']
      exact ⟨⟨γ, hγ, a, b, c⟩, fun δ hδ hd => diag_of_upper h hγ hδ a b c hd⟩
  · obtain ⟨H, hH'⟩ := exists_toSL2C H₀
    have key : ∀ γ ∈ Γ, γ ≠ 1 → (H₀ * γ * H₀⁻¹) 1 0 = 0 → ∃ b : ℂ, b ≠ 0 ∧ SameFrame γ (H₀⁻¹ * slMk 1 b 0 1 (by simp) * H₀) := fun γ hγ h1 h2 =>
      (ideal_normal_form hfree hγ h1 h2).resolve_right hL
    refine ⟨H, fun i => by rw [hH'], .inr ?_⟩
    rw [hH']
    refine ⟨?_, fun δ hδ hd => ?_⟩
    · obtain ⟨γ, hγ, h1, h2⟩ := hH
      obtain ⟨b, hb, e⟩ := key γ hγ h1 h2
      exact ⟨b, hb, γ, hγ, e⟩
    · by_cases h1 : δ = 1
      · rw [h1, mul_one, mul_inv_cancel]; exact Complex.normSq_one
      obtain ⟨b, hb, e⟩ := key δ hδ h1 hd
      have h3 : slMk 1 b 0 1 (by simp) 0 0 = (1 : ℂ) := (slMk_entries _ _ _ _ _).1
      rcases e with e | e
      · have : H₀ * δ * H₀⁻¹ = slMk 1 b 0 1 (by simp) := by rw [e]; group
        rw [this, h3, map_one]
      · have : H₀ * δ * H₀⁻¹ = -slMk 1 b 0 1 (by simp) := by
          rw [e, mul_neg, neg_mul]; congr 1; group
        rw [this, show (-slMk 1 b 0 1 (by simp) : SL2C) 0 0 = -(slMk 1 b 0 1 (by simp) : SL2C) 0 0 from rfl, h3, Complex.normSq_neg, map_one]

end QOU.HyperbolicVolume.Neumann
