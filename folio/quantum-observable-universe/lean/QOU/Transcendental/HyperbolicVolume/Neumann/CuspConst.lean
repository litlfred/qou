import QOU.Transcendental.HyperbolicVolume.Neumann.CompactCusps
import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian

/-!
# A map that is constant in the cusps is locally constant outside a compact part

Let `u` be invariant under `Γ` up to sign, and constant in a horoball at each cusp. Then `u` takes finitely many values up to sign outside the
translates of a compact set.

Archimedean step: T3 exists_compact_const
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The compact part.** -/
theorem exists_compact_const {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {Ω : Set (Fin 3 → ℝ)} (hΩ : IsOpen Ω)
    (hΩU : Ω ⊆ upperHalfSpace) {u : (Fin 3 → ℝ) → SL2C} (hinv : ∀ γ ∈ Γ, ∀ p ∈ Ω, SameFrame (u (γ • p)) (u p))
    (hcusp : ∀ g : SL2C, (∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, γ = g * slMk 1 b 0 1 (by simp) * g⁻¹) → ∃ (T : ℝ) (e : SL2C),
      ∀ x y t : ℝ, 0 < t → T < t → SameFrame (u (g • ![x, y, t])) e) :
    ∃ K : Set (Fin 3 → ℝ), IsCompact K ∧ K ⊆ upperHalfSpace ∧ ∃ E : Set SL2C, E.Finite ∧
      ∀ p ∈ Ω, (∀ γ : Γ, γ • p ∉ K) → ∃ a ∈ E, ∀ᶠ q in 𝓝 p, SameFrame (u q) a := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have hcusp' : ∀ g : SL2C, ∃ (T : ℝ) (e : SL2C), (∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, γ = g * slMk 1 b 0 1 (by simp) * g⁻¹) →
      ∀ x y t : ℝ, 0 < t → T < t → SameFrame (u (g • ![x, y, t])) e := fun g => by
    by_cases hg : ∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, γ = g * slMk 1 b 0 1 (by simp) * g⁻¹
    · obtain ⟨T, e, hT⟩ := hcusp g hg
      exact ⟨T, e, fun _ => hT⟩
    · exact ⟨0, 1, fun h1 => (hg h1).elim⟩
  choose T e hTe using hcusp'
  obtain ⟨K, hK, hKU, C, hC, hC1, hcase⟩ := exists_compact_cusps h hvol hfree T
  have hsmulc : ∀ (γ : SL2C), ∀ p ∈ upperHalfSpace, ContinuousAt (fun q => γ • q) p := fun γ p hp => by
    obtain ⟨M, hM, -⟩ := hasFDerivAt_poincareExt γ p hp
    refine hM.continuousAt.congr ?_
    filter_upwards [hopen.mem_nhds hp] with r hr using (mobiusSMul_of_mem hr).symm
  refine ⟨K, hK, hKU, e '' C, hC.image e, fun p hpΩ hp' => ?_⟩
  have hp := hΩU hpΩ
  rcases hcase p hp with ⟨γ, hγ⟩ | ⟨g, hg, γ, x, y, t, h0, ht, hx⟩
  · exact (hp' γ hγ).elim
  · refine ⟨_, mem_image_of_mem _ hg, ?_⟩
    have h1 : (g⁻¹ * γ : SL2C) • p = ![x, y, t] := by
      rw [mul_smul, inv_smul_eq_iff]; exact hx
    have h2 : ContinuousAt (fun q => ((g⁻¹ * γ : SL2C) • q) 2) p := (continuous_apply 2).continuousAt.comp (hsmulc _ p hp)
    have h3 : T g < ((g⁻¹ * γ : SL2C) • p) 2 := by rw [h1]; exact ht
    filter_upwards [hΩ.mem_nhds hpΩ, continuousAt_const.eventually_lt h2 h3] with q hq h4
    have h5 : (g⁻¹ * γ : SL2C) • q ∈ upperHalfSpace := (mobiusSMul_mem_iff _ q).2 (hΩU hq)
    have h6 := hTe g (hC1 g hg) (((g⁻¹ * γ : SL2C) • q) 0) (((g⁻¹ * γ : SL2C) • q) 1) (((g⁻¹ * γ : SL2C) • q) 2) h5 h4
    have h7 : (![((g⁻¹ * γ : SL2C) • q) 0, ((g⁻¹ * γ : SL2C) • q) 1, ((g⁻¹ * γ : SL2C) • q) 2] : Fin 3 → ℝ) = (g⁻¹ * γ : SL2C) • q := by
      funext i; fin_cases i <;> rfl
    rw [h7, mul_smul, smul_inv_smul] at h6
    exact (hinv γ γ.2 q hq).symm.trans h6

end QOU.HyperbolicVolume.Neumann
