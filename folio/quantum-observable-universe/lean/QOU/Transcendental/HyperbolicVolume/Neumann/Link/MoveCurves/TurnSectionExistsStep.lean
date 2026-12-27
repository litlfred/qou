import QOU.Transcendental.HyperbolicVolume.Neumann.GeneralPosition
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.Motion
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MoveSection
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SeparatedBall
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MoveCurves.TurnSectionExistsCurves

/-!
# `TurnSection.exists_step`

One small motion. After it, no point of the curves in the translates of the smaller ball is in `Z`, and no new point in `Z` arises.

Archimedean step: T1 TurnSection.exists_step
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C}

/-- **One small motion.** After it, no point of the curves in the translates of the smaller ball is in `Z`, and no new point in `Z` arises. -/
theorem exists_step [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) (S : TurnSection Γ) {κ : Type*} [Countable κ]
    {d : κ → ℝ → Fin 3 → ℝ} (hd : ∀ k, ContDiff ℝ 1 (d k)) {Z : Set (Fin 3 → ℝ)} (hZ : ∀ p, p ∈ Z ↔ ∃ k y, p = d k y)
    (hZΓ : ∀ γ : Γ, ∀ p ∈ Z, γ • p ∈ Z) {q : Fin 3 → ℝ} {r : ℝ} (hr : 0 < r) (hB : ball q r ⊆ upperHalfSpace)
    (hdis : ∀ γ : Γ, ∀ p ∈ ball q r, γ • p ∈ ball q r → γ = 1) :
    ∃ S₁ : TurnSection Γ, (∀ p ∈ S₁.link, p ∈ Z → p ∈ S.link ∧ ∀ γ : Γ, γ • p ∉ ball q (r / 2)) ∧
      ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ closedBall q (3 * r / 4)) → S₁.s p = S.s p := by
  let b : ContDiffBump q := ⟨r / 2, 3 * r / 4, half_pos hr, by linarith⟩
  have hsupp : ∀ x, b x ≠ 0 → x ∈ closedBall q (3 * r / 4) := fun x hx => by
    have : x ∈ Function.support b := hx
    rw [b.support_eq] at this
    exact ball_subset_closedBall this
  obtain ⟨ε, hε, H⟩ := exists_motion h hB hdis (show 3 * r / 4 < r by linarith) (b := b) b.contDiff hsupp
  obtain ⟨c, hc, hcS⟩ := S.exists_curves
  obtain ⟨v, hv, hgen⟩ := exists_general_position (b := b) b.contDiff hc hd hε
  obtain ⟨A, Φ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ := H v hv
  obtain ⟨S₁, hl, hs⟩ := S.exists_move h1 h2 h3 h4 h5 h6 h7
  refine ⟨S₁, fun p hp hpZ => ?_, fun p hp hpK => ?_⟩
  · rw [hl] at hp
    obtain ⟨p', hp', rfl⟩ := hp
    have hU := S.link_subset hp'
    have hb0 : ∀ γ : Γ, γ • p' ∈ ball q r → b (γ • p') = 0 := fun γ hγ => by
      by_contra h0
      obtain ⟨i, x, e⟩ := (hcS _).1 ((S.smul_mem_link γ p').2 hp')
      obtain ⟨k, y, e'⟩ := (hZ _).1 (hZΓ γ _ hpZ)
      refine hgen i k x y (e ▸ h0) ?_
      rw [← e, ← h10 _ hγ, h9 γ p' hU, e']
    have hfix : Φ p' = p' := by
      by_cases h0 : ∃ γ : Γ, γ • p' ∈ closedBall q (3 * r / 4)
      · obtain ⟨γ, hγ⟩ := h0
        have hγ' : γ • p' ∈ ball q r := closedBall_subset_ball (by linarith) hγ
        have e := h10 _ hγ'
        rw [hb0 γ hγ', zero_smul, add_zero, h9 γ p' hU] at e
        exact smul_left_cancel γ e
      · push_neg at h0
        exact (h8 p' h0).2
    rw [hfix]
    refine ⟨hp', fun γ hγ => ?_⟩
    have e := hb0 γ (ball_subset_ball (by linarith) hγ)
    rw [b.one_of_mem_closedBall (ball_subset_closedBall hγ)] at e
    exact one_ne_zero e
  · obtain ⟨e1, e2⟩ := h8 p hpK
    have e3 := hs p hp
    rwa [e1, e2, one_mul] at e3

end TurnSection

end QOU.HyperbolicVolume.Neumann
