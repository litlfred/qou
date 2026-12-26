import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.SeparatedBalls

/-!
# Small balls are disjoint from their translates

Archimedean step: T1 eventually_ball_separated
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **Small balls are disjoint from their translates.** -/
theorem eventually_ball_separated {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {q : Fin 3 → ℝ} (hq : q ∈ upperHalfSpace) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ball q r ⊆ upperHalfSpace ∧ ∀ γ : Γ, ∀ x ∈ ball q r, γ • x ∈ ball q r → γ = 1 := by
  obtain ⟨R, hR, hRe, hs⟩ := exists_separated h hfree (finite_singleton q) (singleton_subset_iff.2 hq)
  have hqR : q ∈ R := by
    obtain ⟨γ, hγ⟩ := hRe q rfl
    rwa [show γ • q = q from hR hγ] at hγ
  obtain ⟨ε, h0, hε⟩ := Metric.isOpen_iff.1 isOpen_upperHalfSpace q hq
  filter_upwards [hs, Ioo_mem_nhdsGT h0] with r h1 h2
  exact ⟨(ball_subset_ball h2.2.le).trans hε, fun γ x hx hx' => (h1 q hqR q hqR γ x hx hx').2⟩

end QOU.HyperbolicVolume.Neumann
