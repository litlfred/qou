import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleCrossing.FalseOfTouch
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Tactic.Group
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Components.ImageComponent

/-!
# Components of an open set that is invariant under a reflection group

Archimedean step: T3 `inv_mul_mem`
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem Metric Set

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} {cs : CoxeterSystem M W}
variable {X : Type*} [MetricSpace X] [MulAction W X] {l : B → X → ℝ} {c : B → B → ℝ}

namespace IsReflectionAction

/-- If two images of `x₀` lie in one component, they differ by an element of `H`. -/
theorem inv_mul_mem (h : IsReflectionAction cs l c)
    [Finite B] [ProperSpace X] {o : X}
    (ho : ∀ i, 0 < l i o) {Ω : Set X} (hΩ : IsOpen Ω)
    (hinv : ∀ (w : W) (x : X), w • x ∈ Ω ↔ x ∈ Ω)
    (hloc : ∀ t ∈ Ω ∩ chamber l, ∃ δ > 0, ∀ t' ∈ chamber l, dist t t' < δ →
      JoinedIn (Ω ∩ chamber l) t t')
    {H : Subgroup W} {x₀ : X} (hx₀ : x₀ ∈ Ω ∩ chamber l)
    (hH : ∀ i t, JoinedIn (Ω ∩ chamber l) x₀ t → l i t = 0 → cs.simple i ∈ H) {w w' : W}
    (hw : connectedComponentIn Ω (w • x₀) = connectedComponentIn Ω (w' • x₀)) : w⁻¹ * w' ∈ H := by
  have h1 : w' • x₀ ∈ connectedComponentIn Ω (w • x₀) := by
    rw [hw]; exact mem_connectedComponentIn ((hinv _ _).2 hx₀.1)
  rw [h.image_component hinv] at h1
  obtain ⟨y, hy, h2⟩ := h1
  obtain ⟨u, hu, t, ht, rfl⟩ := h.exists_of_mem_component ho hΩ hinv hloc hx₀ hH hy
  have h3 : (u⁻¹ * (w⁻¹ * w')) • x₀ = t := by
    simp only [mul_smul]
    rw [← h2]
    simp
  have h4 := h.eq_of_smul_eq hx₀.2 ht.target_mem.2 h3
  have h5 := (h.smul_eq hx₀.2 (w := u⁻¹ * (w⁻¹ * w')) (by rw [h3]; exact ht.target_mem.2)).2
  have h6 : Subgroup.closure (cs.simple '' {i | l i x₀ = 0}) ≤ H := by
    rw [Subgroup.closure_le]
    rintro _ ⟨i, hi, rfl⟩
    exact hH i x₀ (JoinedIn.refl hx₀) hi
  simpa using mul_mem hu (h6 h5)

end IsReflectionAction

end MathlibExt.CoxeterChamber
