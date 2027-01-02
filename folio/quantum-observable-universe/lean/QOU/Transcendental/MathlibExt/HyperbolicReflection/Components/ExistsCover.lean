import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleCrossing.FalseOfTouch
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Tactic.Group
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Components.InvMulMem

/-!
# Components of an open set that is invariant under a reflection group

Archimedean step: T3 `exists_cover`
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem Metric Set

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} {cs : CoxeterSystem M W}
variable {X : Type*} [MetricSpace X] [MulAction W X] {l : B → X → ℝ} {c : B → B → ℝ}

namespace IsReflectionAction

/-- If the components of `Ω` form at most two orbits under `L`, then `W` is covered by two double
cosets `L w H`. -/
theorem exists_cover (h : IsReflectionAction cs l c)
    [Finite B] [ProperSpace X] {o : X}
    (ho : ∀ i, 0 < l i o) {Ω : Set X} (hΩ : IsOpen Ω)
    (hinv : ∀ (w : W) (x : X), w • x ∈ Ω ↔ x ∈ Ω)
    (hloc : ∀ t ∈ Ω ∩ chamber l, ∃ δ > 0, ∀ t' ∈ chamber l, dist t t' < δ →
      JoinedIn (Ω ∩ chamber l) t t')
    {H L : Subgroup W} {x₀ : X} (hx₀ : x₀ ∈ Ω ∩ chamber l)
    (hH : ∀ i t, JoinedIn (Ω ∩ chamber l) x₀ t → l i t = 0 → cs.simple i ∈ H) {a b : X}
    (hab : ∀ x ∈ Ω, ∃ g ∈ L, connectedComponentIn Ω (g • x) = connectedComponentIn Ω a ∨
      connectedComponentIn Ω (g • x) = connectedComponentIn Ω b) :
    ∃ w₁ w₂ : W, ∀ w : W, ∃ g ∈ L, ∃ u ∈ H, w = g * (w₁ * u) ∨ w = g * (w₂ * u) := by
  have key : ∀ a : X, ∃ w₁ : W, ∀ w : W, ∀ g ∈ L,
      connectedComponentIn Ω (g • w • x₀) = connectedComponentIn Ω a →
        ∃ g ∈ L, ∃ u ∈ H, w = g * (w₁ * u) := by
    intro a
    by_cases h1 : ∃ w₁ : W, ∃ g ∈ L,
        connectedComponentIn Ω (g • w₁ • x₀) = connectedComponentIn Ω a
    · obtain ⟨w₁, g₁, hg₁, h2⟩ := h1
      refine ⟨w₁, fun w g hg h3 => ⟨g⁻¹ * g₁, mul_mem (inv_mem hg) hg₁, _,
        h.inv_mul_mem ho hΩ hinv hloc hx₀ hH (w := g₁ * w₁) (w' := g * w) ?_, ?_⟩⟩
      · rw [mul_smul, mul_smul, h2, h3]
      · group
    · exact ⟨1, fun w g hg h3 => absurd ⟨w, g, hg, h3⟩ h1⟩
  obtain ⟨w₁, h1⟩ := key a
  obtain ⟨w₂, h2⟩ := key b
  refine ⟨w₁, w₂, fun w => ?_⟩
  obtain ⟨g, hg, h3 | h3⟩ := hab (w • x₀) ((hinv _ _).2 hx₀.1)
  · obtain ⟨g, hg, u, hu, h4⟩ := h1 w g hg h3
    exact ⟨g, hg, u, hu, Or.inl h4⟩
  · obtain ⟨g, hg, u, hu, h4⟩ := h2 w g hg h3
    exact ⟨g, hg, u, hu, Or.inr h4⟩

end IsReflectionAction

end MathlibExt.CoxeterChamber
