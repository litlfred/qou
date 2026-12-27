import QOU.Transcendental.HyperbolicVolume.Neumann.Discrete
import QOU.Transcendental.HyperbolicVolume.ThickThin.ThickHoro
import QOU.Transcendental.MassTheory.IdealGluingQuotient.VolPreimageVecHomeo
import QOU.Core.SlTwoEntries

/-!
# Outside finitely many cusps `ℍ³/Γ` is compact

Let `Γ` act freely on `ℍ³` with a fundamental domain of finite volume. Choose a height `T(g)` for every `g`. Then there are finitely many
`g`, such that `g ∞` is the fixed point of a parabolic element of `Γ`, and every point of `ℍ³` lies in a translate of a horoball
`g {t > T(g)}` or in a translate of one compact set.

Archimedean step: T3 exists_compact_cusps
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter
open scoped Pointwise
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume QOU.Core.SlTwoEntries
open Mat2 SLtwo

attribute [local instance] mobiusAction

/-- **Finitely many cusps.** -/
theorem exists_compact_cusps {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (T : SL2C → ℝ) :
    ∃ K : Set (Fin 3 → ℝ), IsCompact K ∧ K ⊆ upperHalfSpace ∧ ∃ C : Set SL2C, C.Finite ∧
      (∀ g ∈ C, ∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, γ = g * slMk 1 b 0 1 (by simp) * g⁻¹) ∧
      ∀ p ∈ upperHalfSpace, (∃ γ : Γ, γ • p ∈ K) ∨ ∃ g ∈ C, ∃ γ : Γ, ∃ x y t : ℝ, 0 < t ∧ T g < t ∧ γ • p = g • ![x, y, t] := by
  -- `Γ` in the other model
  have hinj : Function.Injective toSL2C := fun g g' e => by
    have e' := fun i j => congrFun (congrFun (congrArg Subtype.val e) i) j
    exact Subtype.ext (Mat2.ext (e' 0 0) (e' 0 1) (e' 1 0) (e' 1 1))
  have hsurj : ∀ g : SL2C, ∃ g' : SL2, toSL2C g' = g := exists_toSL2C
  choose r hr using hsurj
  let φ : Γ →* SL2 := MonoidHom.mk' (fun γ => r γ) fun γ γ' => hinj (by rw [toSL2C_mul, hr, hr, hr]; rfl)
  have hφ : ∀ γ : Γ, toSL2C (φ γ) = γ := fun γ => hr γ
  have hact : ∀ (g : SL2) y, toSL2C g • coordPt y = coordPt (smulH g y) := fun g y =>
    (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH g y)
  have hactΓ : ∀ (γ : Γ) y, γ • coordPt y = coordPt (smulH (φ γ) y) := fun γ y => by
    rw [← hact, hφ]; rfl
  have hcinj : Function.Injective coordPt := fun y y' e => vecHomeo.injective (Subtype.ext e)
  have hK : Kleinian φ := by
    refine ⟨fun γ y e => hfree γ _ (coordPt_mem y) (by rw [hactΓ, e]), fun R => ?_⟩
    refine (finite_smul_mem h ((isCompact_closedBall basePt (max R 0)).image continuous_coordPt) (by
      rintro _ ⟨y, -, rfl⟩; exact coordPt_mem y)).subset fun γ hγ => ?_
    exact ⟨coordPt basePt, mem_image_of_mem _ (mem_closedBall_self (le_max_right _ _)), _, by
      rw [mem_closedBall, dist_comm]; exact le_max_of_le_left hγ, (hactΓ γ _).symm⟩
  -- a measurable set of finite volume that covers
  obtain ⟨D', hDD', hD'm, hD'v⟩ : ∃ D', D ⊆ D' ∧ MeasurableSet D' ∧ hypVolume D' = hypVolume D :=
    ⟨_, subset_toMeasurable _ _, measurableSet_toMeasurable _ _, measure_toMeasurable _⟩
  let N : Set (Fin 3 → ℝ) := (⋃ γ : Γ, γ • D')ᶜ
  have hNm : MeasurableSet N := (MeasurableSet.iUnion fun γ => hD'm.const_smul γ).compl
  have hN0 : hypVolume N = 0 := by
    refine measure_mono_null ?_ (ae_iff.1 h.ae_covers)
    intro p hp ⟨γ, hγ⟩
    exact hp (mem_iUnion.2 ⟨γ⁻¹, mem_smul_set.2 ⟨_, hDD' hγ, inv_smul_smul γ p⟩⟩)
  let F : Set H3 := coordPt ⁻¹' (D' ∪ N)
  have hF : MeasurableSet F := continuous_coordPt.measurable (hD'm.union hNm)
  have hFt : H3.vol F ≠ ⊤ := by
    refine ne_top_of_le_ne_top hvol ((vol_preimage_vecHomeo (hD'm.union hNm)).trans ((measure_union_le _ _).trans ?_))
    rw [hN0, add_zero, hD'v]
  have hcov : ∀ y, ∃ γ, smulH (φ γ) y ∈ F := fun y => by
    by_cases hy : coordPt y ∈ N
    · exact ⟨1, by rw [map_one, smulH_one]; exact Or.inr hy⟩
    · obtain ⟨γ, hγ⟩ := mem_iUnion.1 (not_not.1 hy)
      refine ⟨γ⁻¹, Or.inl ?_⟩
      rw [← hactΓ]
      exact mem_smul_set_iff_inv_smul_mem.1 hγ
  -- the horoballs
  have hne1 : ∀ {γ}, γ ≠ 1 → φ γ ≠ 1 := fun {γ} h1 h2 => h1 (hK.free γ basePt (by rw [h2, smulH_one]))
  have hconj : ∀ γ : Γ, ∃ (g : SL2) (β : ℂ), trE (ent (φ γ)) = 2 → γ ≠ 1 → β ≠ 0 ∧ g⁻¹ * φ γ * g = Tm β := fun γ => by
    by_cases hc : trE (ent (φ γ)) = 2 ∧ γ ≠ 1
    · obtain ⟨g, β, h1, h2⟩ := exists_conj_Tm hc.1 (hne1 hc.2)
      exact ⟨g, β, fun _ _ => ⟨h1, h2⟩⟩
    · exact ⟨1, 0, fun h1 h2 => (hc ⟨h1, h2⟩).elim⟩
  choose g β hgβ using hconj
  let τ : Γ → ℝ := fun γ => max (T (toSL2C (g γ))) 1
  have hτ : ∀ γ, 0 < τ γ := fun γ => lt_max_of_lt_right one_pos
  obtain ⟨A, hA, P, hP, hP1, hcase⟩ := hK.exists_isCompact_finite hF hFt hcov (ε₀ := fun γ => ‖β γ‖ ^ 2 / τ γ ^ 2) fun γ h1 h2 =>
    div_pos (pow_pos (norm_pos_iff.2 (hgβ γ h1 h2).1) 2) (pow_pos (hτ γ) 2)
  refine ⟨coordPt '' A, hA.image continuous_coordPt, by rintro _ ⟨y, -, rfl⟩; exact coordPt_mem y, (fun γ => toSL2C (g γ)) '' P,
    hP.image _, ?_, fun p hp => ?_⟩
  · rintro _ ⟨γ, hγ, rfl⟩
    obtain ⟨h1, h2⟩ := hgβ γ (hP1 γ hγ).1 (hP1 γ hγ).2
    refine ⟨β γ, h1, γ, γ.2, ?_⟩
    have h3 : φ γ = g γ * Tm (β γ) * (g γ)⁻¹ := by rw [← h2]; group
    have h4 : (γ : SL2C) * toSL2C (g γ) = toSL2C (g γ) * toSL2C (Tm (β γ)) := by
      rw [← hφ γ, ← toSL2C_mul, ← toSL2C_mul, h3, inv_mul_cancel_right]
    rw [eq_mul_inv_iff_mul_eq, h4]
    rfl
  · obtain ⟨y, rfl⟩ := exists_coordPt hp
    rcases hcase y with ⟨γ, hγ⟩ | ⟨γ, hγ, k, hk⟩
    · exact Or.inl ⟨γ, by rw [hactΓ]; exact mem_image_of_mem _ hγ⟩
    · refine Or.inr ⟨_, mem_image_of_mem _ hγ, k, ?_⟩
      obtain ⟨h1, h2⟩ := hgβ γ (hP1 γ hγ).1 (hP1 γ hγ).2
      let x : H3 := smulH (g γ)⁻¹ (smulH (φ k) y)
      have hx : smulH (g γ) x = smulH (φ k) y := by rw [← smulH_mul, mul_inv_cancel, smulH_one]
      have h3 : dev (φ γ) (smulH (g γ) x) = ‖β γ‖ ^ 2 / x.t ^ 2 := by
        have h4 := dev_smulH (g γ) (Tm (β γ)) x
        rw [← h2, show g γ * ((g γ)⁻¹ * φ γ * g γ) * (g γ)⁻¹ = φ γ by group, h2] at h4
        rw [h4, dev_eq]; simp [Tm, ent_mkSL]
      rw [← hx, h3] at hk
      have h5 : 0 < ‖β γ‖ ^ 2 := pow_pos (norm_pos_iff.2 h1) 2
      have h6 : τ γ < x.t := lt_of_pow_lt_pow_left₀ 2 x.pos.le ((div_lt_div_iff_of_pos_left h5 (pow_pos x.pos 2) (pow_pos (hτ γ) 2)).1 hk)
      exact ⟨x.z.re, x.z.im, x.t, x.pos, (le_max_left _ _).trans_lt h6, by rw [hactΓ, ← hx, ← hact]; rfl⟩

end QOU.HyperbolicVolume.Neumann
