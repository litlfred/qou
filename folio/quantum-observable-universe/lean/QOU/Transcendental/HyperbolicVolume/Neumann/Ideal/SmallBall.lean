import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.Labelling
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.WeightedInt
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SmallBall.ExistsSmallBall

/-!
# Small balls on which the local formulas hold

Archimedean step: T1 Labelling.exists_small_ball
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set

open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets

open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X]

/-- **The small balls are invariant.** -/
theorem Labelling.IsSmall.smul {Q : Labelling F X} {κ : (Fin 3 → ℝ) → ℂ} {Λ : (Fin 3 → X) → CModPiSq} {R : Set H3} (hI : ∀ (γ : Γ) w, Q.cochain κ (γ • w) = Q.cochain κ w)
    (hΛ : ∀ (γ : Γ) w, Λ (γ • w) = Λ w) (hR : ∀ (γ : Γ), ∀ y ∈ R, smulH (Q.ψ γ) y ∈ R) {y : H3} {r : ℝ} (h : Q.IsSmall κ Λ R y r) (γ : Γ) :
    Q.IsSmall κ Λ R (smulH (Q.ψ γ) y) r := by
  have hd : ∀ {n : ℕ} (w : Fin n → X), (∀ j, dist (Q.e (w j)) (smulH (Q.ψ γ) y) < r) → ∀ j, dist (Q.e ((γ⁻¹ • w) j)) y < r := fun w hw j => by
    have e : Q.e (w j) = smulH (Q.ψ γ) (Q.e (γ⁻¹ • w j)) := by rw [← Q.smul, smul_inv_smul]
    have := hw j
    rw [e, dist_smulH] at this
    exact this
  refine ⟨fun w hw hj => ?_, fun ⟨z, h1, h2⟩ w hw => ?_⟩
  · have h3 := h.1 (γ⁻¹ • w) (fun i j hij => hw (smul_left_cancel _ hij)) (hd w hj)
    rw [hI] at h3
    rw [h3]
    exact Finset.sum_congr rfl fun j _ => congrArg _ (hΛ γ⁻¹ (w ∘ j.succAbove))
  · have hz : smulH (Q.ψ γ⁻¹) z ∈ Metric.ball y r := by
      have e : z = smulH (Q.ψ γ) (smulH (Q.ψ γ⁻¹) z) := by rw [← smulH_mul, ← map_mul, mul_inv_cancel, map_one, smulH_one]
      have h3 : dist z (smulH (Q.ψ γ) y) < r := h1
      rw [e, dist_smulH] at h3
      exact h3
    obtain ⟨U, β, hg⟩ := h.2 ⟨_, hz, hR γ⁻¹ z h2⟩ (γ⁻¹ • w) (hd w hw)
    obtain ⟨U', β', hg'⟩ := hg.exists_smul Q.ψ (fun g p hp => by
      rw [Q.hψ]
      exact ⟨⟨(mobiusSMul_mem_iff (g : SL2C) p).2 hp.1, fun hl => hp.2 ((S.smul_mem_link g p).1 hl)⟩, S.equivariant g g.2 p hp⟩)
      (by rw [Q.pair.pos_eq]; exact Q.pair.smul_pos) (fun g a p hp => (Q.pair.smul_l' g a p hp).1) γ
    rw [smul_inv_smul] at hg'
    exact ⟨U', β', hg'⟩

end QOU.HyperbolicVolume.Neumann
