import QOU.BraidsAndKnots.NeumannFrames.Transl
import QOU.Transcendental.HyperbolicVolume.Neumann.CompactCusps

/-!
# Two horoballs meet only at the same cusp

Let `g T_b g⁻¹` and `g' T_{b'} g'⁻¹` be elements of `Γ`, where `T_b` is the translation by `b`. By the lemma of Shimizu, the horoballs
`g {t > |b|}` and `g' {t > |b'|}` meet a common orbit only if `g ∞` and `g' ∞` are equivalent.

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 upper_of_level
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume QOU.Core.SlTwoEntries
open Mat2 SLtwo

attribute [local instance] mobiusAction

/-- **The group acts on the model `H3`** by a free and discrete action. -/
theorem exists_kleinian {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) :
    ∃ φ : Γ →* SL2, (∀ γ, toSL2C (φ γ) = γ) ∧ Kleinian φ ∧ (∀ (g : SL2) y, toSL2C g • coordPt y = coordPt (smulH g y)) ∧
      ∀ (γ : Γ) y, γ • coordPt y = coordPt (smulH (φ γ) y) := by
  obtain ⟨φ, hφ⟩ := exists_hom_toSL2C Γ
  have hact : ∀ (g : SL2) y, toSL2C g • coordPt y = coordPt (smulH g y) := fun g y =>
    (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH g y)
  have hactΓ : ∀ (γ : Γ) y, γ • coordPt y = coordPt (smulH (φ γ) y) := fun γ y => by
    rw [← hact, hφ]; rfl
  refine ⟨φ, hφ, ⟨fun γ y e => hfree γ _ (coordPt_mem y) (by rw [hactΓ, e]), fun R => ?_⟩, hact, hactΓ⟩
  refine (finite_smul_mem h ((isCompact_closedBall basePt (max R 0)).image continuous_coordPt) (by
    rintro _ ⟨y, -, rfl⟩; exact coordPt_mem y)).subset fun γ hγ => ?_
  exact ⟨coordPt basePt, mem_image_of_mem _ (mem_closedBall_self (le_max_right _ _)), _, by
    rw [mem_closedBall, dist_comm]; exact le_max_of_le_left hγ, (hactΓ γ _).symm⟩

/-- The deviation of a parabolic element at a point of height `t` is `|b|² / t²`. -/
theorem dev_transl (k : SL2) (b : ℂ) (y : H3) : dev (k * Tm b * k⁻¹) (smulH k y) = ‖b‖ ^ 2 / y.t ^ 2 := by
  rw [dev_smulH, dev_eq]; simp [Tm, ent_mkSL]

/-- **Two horoballs meet a common orbit only at the same cusp.** -/
theorem upper_of_level {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {g g' : SL2C} {b b' : ℂ} (hb : b ≠ 0) (hb' : b' ≠ 0)
    (hg : g * transl b * g⁻¹ ∈ Γ) (hg' : g' * transl b' * g'⁻¹ ∈ Γ) {γ : SL2C} (hγ : γ ∈ Γ) {p p' : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace)
    (hp' : p' ∈ upperHalfSpace) (hl : ‖b‖ < p 2) (hl' : ‖b'‖ < p' 2) (e : γ • g • p = g' • p') : (g'⁻¹ * γ * g) 1 0 = 0 := by
  obtain ⟨φ, hφ, hK, hact, hactΓ⟩ := exists_kleinian h hfree
  obtain ⟨k, rfl⟩ := exists_toSL2C g
  obtain ⟨k', rfl⟩ := exists_toSL2C g'
  obtain ⟨y, rfl⟩ := exists_coordPt hp
  obtain ⟨y', rfl⟩ := exists_coordPt hp'
  let γ₁ : Γ := ⟨_, hg⟩
  let γ₀ : Γ := ⟨γ, hγ⟩
  let γ₂ : Γ := γ₀⁻¹ * ⟨_, hg'⟩ * γ₀
  have h1 : φ γ₁ = k * Tm b * k⁻¹ := toSL2C_injective (by rw [hφ, toSL2C_mul, toSL2C_mul, toSL2C_inv]; rfl)
  have h2 : φ γ₂ = (φ γ₀)⁻¹ * (k' * Tm b' * k'⁻¹) * φ γ₀ := by
    rw [map_mul, map_mul, map_inv]
    congr 2
    exact toSL2C_injective (by rw [hφ, toSL2C_mul, toSL2C_mul, toSL2C_inv]; rfl)
  have h3 : smulH (φ γ₀) (smulH k y) = smulH k' y' := by
    refine vecHomeo.injective (Subtype.ext ?_)
    show coordPt _ = coordPt _
    rw [← hactΓ, ← hact, ← hact]; exact e
  have d1 : dev (φ γ₁) (smulH k y) < 1 := by
    rw [h1, dev_transl, div_lt_one (pow_pos y.pos 2)]
    exact pow_lt_pow_left₀ hl (norm_nonneg _) two_ne_zero
  have d2 : dev (φ γ₂) (smulH k y) < 1 := by
    have := dev_smulH (φ γ₀) (φ γ₂) (smulH k y)
    rw [h2, show φ γ₀ * ((φ γ₀)⁻¹ * (k' * Tm b' * k'⁻¹) * φ γ₀) * (φ γ₀)⁻¹ = k' * Tm b' * k'⁻¹ by group, h3, dev_transl] at this
    rw [h2, ← this, div_lt_one (pow_pos y'.pos 2)]
    exact pow_lt_pow_left₀ hl' (norm_nonneg _) two_ne_zero
  have h4 : e10 (ent (k⁻¹ * φ γ₂ * k)) = 0 := by
    by_contra hc
    have h5 := hK.one_le_dev_mul hb (γ := γ₁) (k := k) (by rw [h1]; group) hc (smulH k y)
    have h6 : 0 ≤ dev (φ γ₂) (smulH k y) := by rw [dev_eq]; positivity
    have h7 : 0 ≤ dev (φ γ₁) (smulH k y) := by rw [dev_eq]; positivity
    nlinarith
  let M : SL2 := k'⁻¹ * φ γ₀ * k
  have h5 : k⁻¹ * φ γ₂ * k = M⁻¹ * Tm b' * M := by rw [h2]; simp only [M]; group
  have h6 : (toSL2C k')⁻¹ * γ * toSL2C k = toSL2C M := by rw [toSL2C_mul, toSL2C_mul, toSL2C_inv, hφ]
  rw [h6]
  show e10 (ent M) = 0
  rw [h5] at h4
  rw [e10_conj_Tm] at h4
  exact pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 h4).resolve_left (neg_ne_zero.2 hb'))

end QOU.HyperbolicVolume.Neumann
