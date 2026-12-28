import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.TubeDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.DeepHoroball
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealHoroball
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.WeightedInt
import QOU.Transcendental.HyperbolicVolume.Neumann.CompactCusps
import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousCoordPt

/-!
# The corrected density is bounded in the hyperbolic metric

Archimedean step: T3 TurnSection.TubeFrame.Form.exists_density_bound
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **The density is bounded.** It is invariant, continuous on a compact set, and in the cusps it is the density of the linear frame. -/
theorem TurnSection.TubeFrame.Form.exists_density_bound {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {S₀ : FrameField Γ} {S : TurnSection Γ} {F : S.TubeFrame} (E : F.Form)
    {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace) (hS : ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ K) → S.s p = S₀.s p)
    {κ : (Fin 3 → ℝ) → ℂ} (hκ : ∀ p ∈ upperHalfSpace \ S.link, ∀ β, IsLift S.s p β → κ p = density β p - div E.W p) (hc : ContinuousOn κ upperHalfSpace)
    (hi : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, κ (γ • p) * ((γ • p) 2 : ℂ) ^ 3 = κ p * (p 2 : ℂ) ^ 3) :
    Continuous (relDensity κ) ∧ ∃ B : ℝ, ∀ y, ‖relDensity κ y‖ ≤ B := by
  have hsu : ∀ g : SL2C, ∀ p ∈ upperHalfSpace, g • p ∈ upperHalfSpace := fun g p hp => (mobiusSMul_mem_iff g p).2 hp
  have hcr : Continuous (relDensity κ) := by
    refine (hc.comp_continuous continuous_coordPt fun y => coordPt_mem y).mul ?_
    exact (Complex.continuous_ofReal.comp ((continuous_apply 2).comp continuous_coordPt)).pow 3
  refine ⟨hcr, ?_⟩
  -- the bound in one cusp
  have hcusp : ∀ g : SL2C, ∃ T B : ℝ, (∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, γ = g * slMk 1 b 0 1 (by simp) * g⁻¹) →
      ∀ x y t : ℝ, 0 < t → T < t → ‖κ (g • ![x, y, t])‖ * (g • ![x, y, t]) 2 ^ 3 ≤ B := fun g => by
    by_cases hg : ∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, γ = g * slMk 1 b 0 1 (by simp) * g⁻¹
    swap
    · exact ⟨0, 0, fun h => absurd h hg⟩
    obtain ⟨b, hb, γ, hγ, e⟩ := hg
    obtain ⟨H, hH⟩ := exists_toSL2C g⁻¹
    have hHi : (toSL2C H)⁻¹ = g := by rw [hH, inv_inv]
    obtain ⟨T', hT', hT''⟩ := exists_deep_horoball h (hK.union E.K_compact) (union_subset hKU E.K_subset) (H := H) ⟨b, hb, γ, hγ, Or.inl (by rw [hHi, hH]; exact e)⟩
    obtain ⟨T₀, u, hu⟩ := S₀.cusp g ⟨b, hb, γ, hγ, Or.inl e⟩
    set T := max T' T₀ with hTd
    have hT0 : 0 < T := lt_max_of_lt_left hT'
    have ht : ∀ {t : ℝ}, 0 < t → T ^ 2 < t ^ 2 → T < t := fun h0 h => lt_of_pow_lt_pow_left₀ 2 h0.le h
    have hpt : ∀ x y t : ℝ, 0 < t → T < t → g • ![x, y, t] ∈ upperHalfSpace ∧ ∀ γ : Γ, γ • g • ![x, y, t] ∉ K ∪ E.K := fun x y t h0 h1 => by
      have hm : (![x, y, t] : Fin 3 → ℝ) ∈ upperHalfSpace := h0
      refine ⟨hsu _ _ hm, hT'' _ (hsu _ _ hm) ?_⟩
      rw [hH, inv_smul_smul]
      exact (le_max_left _ _).trans_lt h1
    have hne : (![-g 1 0, g 0 0] : Fin 2 → ℂ) ≠ 0 := fun h0 => by
      have e0 : -g 1 0 = 0 := congrFun h0 0
      have e1 : g 0 0 = 0 := congrFun h0 1
      have := sl_det g
      rw [e1, neg_eq_zero.1 e0] at this
      simp at this
    obtain ⟨β, l, B, hch⟩ := exists_ideal_horoball (u := S.s) (h := H) (sq_nonneg T) (ρ := u) (fun x y t h0 h1 => by
      obtain ⟨a1, a2⟩ := hpt x y t h0 (ht h0 h1)
      rw [hHi, hS _ a1 fun γ hγ => a2 γ (Or.inl hγ)]
      exact (hu x y t h0 ((le_max_right _ _).trans_lt (ht h0 h1))).2) hne (by
        rw [hHi]; show -g 1 0 * g 0 0 + g 0 0 * g 1 0 = 0; ring)
    refine ⟨T, B, fun _ x y t h0 h1 => ?_⟩
    obtain ⟨a1, a2⟩ := hpt x y t h0 h1
    have hl : g • ![x, y, t] ∉ S.link := fun hl => by
      obtain ⟨δ, hδ⟩ := (S.mem_link_iff _).1 hl
      exact a2 δ (Or.inr (E.arcs_subset hδ))
    have hin : g • ![x, y, t] ∈ idealNbhd H (horoTube 0 (T ^ 2)) := by
      refine ((idealNbhd_space le_rfl (sq_nonneg T) H).1 _).2 ⟨a1, ?_⟩
      rw [hH, inv_smul_smul, zero_mul, zero_add]
      exact pow_lt_pow_left₀ h1 hT0.le two_ne_zero
    have hW : ∀ᶠ q in 𝓝 (g • ![x, y, t]), E.W q = 0 := by
      filter_upwards [eventually_smul_notMem h E.K_compact E.K_subset a1 fun γ hγ => a2 γ (Or.inr hγ), isOpen_upperHalfSpace.mem_nhds a1] with q h2 h3
      by_contra hne
      have h4 : q ∉ S.link := fun hl => by
        obtain ⟨δ, hδ⟩ := (S.mem_link_iff _).1 hl
        exact h2 δ (E.arcs_subset hδ)
      obtain ⟨δ, hδ⟩ := E.W_supp q ⟨h3, h4⟩ hne
      exact h2 δ hδ
    have hd : div E.W (g • ![x, y, t]) = 0 := Finset.sum_eq_zero fun i _ => by
      have : (fun q => E.W q i) =ᶠ[𝓝 (g • ![x, y, t])] fun _ => 0 := hW.mono fun q hq => by simp only [hq]; rfl
      rw [this.fderiv_eq, fderiv_const_apply]; rfl
    rw [hκ _ ⟨a1, hl⟩ β (hch.sheet.isLift hin), hd, sub_zero]
    exact hch.density_le _ hin
  choose T B hB using hcusp
  obtain ⟨K₂, hK₂, hK₂U, C, hC, hC1, hcase⟩ := exists_compact_cusps h hvol hfree T
  have hcn : ContinuousOn (fun p => ‖κ p‖ * p 2 ^ 3) K₂ := (hc.mono hK₂U).norm.mul ((continuous_apply 2).pow 3).continuousOn
  obtain ⟨B₀, hB₀⟩ := hK₂.bddAbove_image hcn
  obtain ⟨B₁, hB₁⟩ := (hC.image B).bddAbove
  have hn : ∀ p ∈ upperHalfSpace, ‖κ p * (p 2 : ℂ) ^ 3‖ = ‖κ p‖ * p 2 ^ 3 := fun p hp => by
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg (le_of_lt hp)]
  refine ⟨max B₀ B₁, fun y => ?_⟩
  have hy := coordPt_mem y
  show ‖κ (coordPt y) * (coordPt y 2 : ℂ) ^ 3‖ ≤ _
  rcases hcase _ hy with ⟨γ, hγ⟩ | ⟨g, hg, γ, a, b, t, h0, ht, e⟩
  · rw [← hi γ _ hy, hn (γ • coordPt y) (hsu (γ : SL2C) _ hy)]
    exact (hB₀ (mem_image_of_mem _ hγ)).trans (le_max_left _ _)
  · rw [← hi γ _ hy, hn (γ • coordPt y) (hsu (γ : SL2C) _ hy), e]
    exact ((hB g (hC1 g hg) a b t h0 ht).trans (hB₁ (mem_image_of_mem B hg))).trans (le_max_right _ _)

end QOU.HyperbolicVolume.Neumann
