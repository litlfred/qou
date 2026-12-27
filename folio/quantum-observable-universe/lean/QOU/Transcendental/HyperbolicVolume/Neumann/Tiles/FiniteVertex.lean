import QOU.Core.VectorAction
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealCoord
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SmulUpper
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.FiniteVertex.EqOneOfUpper

/-!
# An ideal vertex that can be moved away from infinity

Archimedean step: T3 exists_moved_vertex
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set

open QOU.Core.SlTwoEntries QOU.Core.VectorAction

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets

open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **A vertex can be moved away from infinity.** Let `u`, `v`, `w` be three ideal points, with nontrivial stabilizers for `v` and `w`. Then an element of
the group moves `u` to a finite point. -/
theorem exists_moved_vertex [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {u v w : Fin 2 → ℂ} (huv : br u v ≠ 0) (huw : br u w ≠ 0)
    (hvw : br v w ≠ 0) (hv : ∃ δ : Γ, δ ≠ 1 ∧ ∃ c : ℂ, act (δ : SL2C) v = c • v) (hw : ∃ δ : Γ, δ ≠ 1 ∧ ∃ c : ℂ, act (δ : SL2C) w = c • w) :
    ∃ γ : Γ, act (γ : SL2C) u 1 ≠ 0 := by
  by_contra hcon
  push_neg at hcon
  have u1 : u 1 = 0 := by have := hcon 1; rwa [Subgroup.coe_one, act_one] at this
  have u0 : u 0 ≠ 0 := fun e => huv (by simp [br, e, u1])
  have h10 : ∀ γ : Γ, (γ : SL2C) 1 0 = 0 := fun γ => by
    have := hcon γ
    simp only [act, u1, mul_zero, add_zero] at this
    exact (mul_eq_zero.1 this).resolve_right u0
  obtain ⟨δ, hδ, c, hc⟩ := hv
  obtain ⟨δ', hδ', c', hc'⟩ := hw
  obtain ⟨H, hH, hk⟩ := exists_ideal_coord h hfree (H₀ := 1) ⟨δ, δ.2, fun e => hδ (Subtype.ext e), by rw [one_mul, inv_one, mul_one]; exact h10 δ⟩
  have i0 : (toSL2C H)⁻¹ 0 0 = 1 := by rw [hH, inv_one]; rfl
  have i1 : (toSL2C H)⁻¹ 1 0 = 0 := by rw [hH, inv_one]; rfl
  obtain ⟨j00, j01, j10, j11⟩ := inv_entries (toSL2C H)
  have k11 : toSL2C H 1 1 = 1 := by rw [← j00, i0]
  have k10 : toSL2C H 1 0 = 0 := by rw [i1] at j10; linear_combination j10
  have k00 : toSL2C H 0 0 = 1 := by have := sl_det (toSL2C H); rw [k11, k10] at this; linear_combination this
  set x := toSL2C H 0 1 with hx
  -- a fixed point different from infinity
  have key : ∀ (δ : Γ) (v : Fin 2 → ℂ) (c : ℂ), δ ≠ 1 → br u v ≠ 0 → act (δ : SL2C) v = c • v → v 0 + x * v 1 = 0 := fun δ v c hδ hv hc => by
    have v1 : v 1 ≠ 0 := fun e => hv (by simp [br, e, u1])
    have d := sl_det (δ : SL2C)
    have c0 := congrFun hc 0
    have c1 := congrFun hc 1
    simp only [act, Pi.smul_apply, smul_eq_mul, h10 δ] at c0 c1
    rw [h10 δ, mul_zero, sub_zero] at d
    have hc : c = (δ : SL2C) 1 1 := mul_right_cancel₀ v1 (by linear_combination -c1)
    have hfix : (δ : SL2C) 0 0 * ((δ : SL2C) 0 0 * (v 0 / v 1) + (δ : SL2C) 0 1) = v 0 / v 1 := by
      field_simp
      rw [hc] at c0
      linear_combination (δ : SL2C) 0 0 * c0 + v 0 * d
    have hn : Complex.normSq ((δ : SL2C) 0 0) ≠ 1 := fun e => hδ (eq_one_of_upper hfree δ (h10 δ) e hfix)
    have ent : (toSL2C H * δ * (toSL2C H)⁻¹) 1 0 = 0 ∧ (toSL2C H * δ * (toSL2C H)⁻¹) 0 0 = (δ : SL2C) 0 0 ∧
        (toSL2C H * δ * (toSL2C H)⁻¹) 0 1 = -x * (δ : SL2C) 0 0 + (δ : SL2C) 0 1 + x * (δ : SL2C) 1 1 := by
      refine ⟨?_, ?_, ?_⟩ <;> simp only [mul_entry, i0, i1, j01, j11, k00, k10, k11, h10 δ, ← hx] <;> ring
    rcases hk with hk | hk
    · have e01 := hk.diag δ δ.2 ent.1
      rw [ent.2.2] at e01
      have hne : (δ : SL2C) 1 1 - (δ : SL2C) 0 0 ≠ 0 := fun e => hn (by
        have e' : (δ : SL2C) 0 0 * (δ : SL2C) 0 0 = 1 := by linear_combination d - (δ : SL2C) 0 0 * e
        have : Complex.normSq ((δ : SL2C) 0 0) * Complex.normSq ((δ : SL2C) 0 0) = 1 := by rw [← map_mul, e', map_one]
        nlinarith [Complex.normSq_nonneg ((δ : SL2C) 0 0)])
      refine (mul_eq_zero.1 (show ((δ : SL2C) 1 1 - (δ : SL2C) 0 0) * (v 0 + x * v 1) = 0 from ?_)).resolve_left hne
      rw [hc] at c0
      linear_combination v 1 * e01 - c0
    · exact absurd (by have := hk.norm δ δ.2 ent.1; rwa [ent.2.1] at this) hn
  have e1 := key δ v c hδ huv hc
  have e2 := key δ' w c' hδ' huw hc'
  exact hvw (by unfold br; linear_combination w 1 * e1 - v 1 * e2)

end QOU.HyperbolicVolume.Neumann
