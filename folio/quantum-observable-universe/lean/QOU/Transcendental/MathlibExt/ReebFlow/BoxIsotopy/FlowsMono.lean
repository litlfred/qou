import MathlibExt.BoxIsotopy

/-!
# Moving disjoint boxes by Hamiltonian flows

Two finite families of pairwise disjoint closed boxes in the plane, with the same areas, are carried to
each other by a composition of time-one flows of smooth Hamiltonians with compact support, and the map is
affine on each box (`connected_of_area_eq`).

One box is moved at a time, by a Hamiltonian that is linear (translation) or a product of the coordinates
(squeezing) near the box and zero near all the others. The box with the largest left end can leave the
family to the right. So all boxes can be parked far away, squeezed there to the wanted shape, and brought
back in the opposite order.

Step 1 of 16 of `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy`: one archimedean step per module.

Archimedean step: T3 Flows.mono
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

/-- The time-one flow of `h` carries `p` to `q`, inside the ball of radius `M`. -/
def Flows (M : ℝ) (h : ℝ × ℝ → ℝ) (p q : ℝ × ℝ) : Prop :=
  ∃ γ : ℝ → ℝ × ℝ, γ 0 = p ∧ γ 1 = q ∧
    ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt γ (field h (γ t)) t ∧ ‖γ t‖ ≤ M

/-- The flows of the Hamiltonians in the list, one after the other, carry `p` to `q`, inside the ball
of radius `M`. -/
def Path (M : ℝ) : List (ℝ × ℝ → ℝ) → ℝ × ℝ → ℝ × ℝ → Prop
  | [], p, q => p = q
  | h :: L, p, q => ∃ r, Flows M h p r ∧ Path M L r q

theorem Flows.mono {M M' : ℝ} (hM : M ≤ M') {h : ℝ × ℝ → ℝ} {p q : ℝ × ℝ} (H : Flows M h p q) :
    Flows M' h p q := by
  obtain ⟨γ, h0, h1, h2⟩ := H
  exact ⟨γ, h0, h1, fun t ht => ⟨(h2 t ht).1, (h2 t ht).2.trans hM⟩⟩

end MathlibExt.BoxIsotopy

end
