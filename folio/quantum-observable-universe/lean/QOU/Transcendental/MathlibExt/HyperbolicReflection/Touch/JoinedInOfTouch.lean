import QOU.Transcendental.MathlibExt.HyperbolicReflection.TrianglePoint.ExistsJoinedIn
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleCrossing.FalseOfTouch

/-!
# Connected sets in a triangle that touch all three sides

Archimedean step: T3 `IsTriangle.joinedIn_of_touch`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane CoxeterChamber

/-- If every path component of a subset `S` of a triangle touches all three sides, then `S` has
only one path component. -/
theorem IsTriangle.joinedIn_of_touch {n : Fin 3 → Form} {P : Fin 3 → ℍ} (h : IsTriangle n P)
    {S : Set ℍ} (hS : S ⊆ chamber fun i => wall (n i))
    (ht : ∀ x ∈ S, ∀ i, ∃ t, JoinedIn S x t ∧ wall (n i) t = 0) {x y : ℍ} (hx : x ∈ S)
    (hy : y ∈ S) : JoinedIn S x y := by
  by_contra hxy
  set T := chamber fun i => wall (n i) with hT
  have hsum : ∀ z : T, 0 < wall (n 0) z.1 + wall (n 1) z.1 + wall (n 2) z.1 :=
    fun z => h.sum_pos z.2
  let ℓ : Fin 3 → T → ℝ := fun i z =>
    wall (n i) z.1 / (wall (n 0) z.1 + wall (n 1) z.1 + wall (n 2) z.1)
  have hc : ∀ i, Continuous fun z : T => wall (n i) z.1 := fun i =>
    (continuous_wall (n i)).comp continuous_subtype_val
  have hℓ : ∀ i, Continuous (ℓ i) := fun i =>
    (hc i).div (((hc 0).add (hc 1)).add (hc 2)) fun z => (hsum z).ne'
  have hsub : ∀ x : ℍ, pathComponentIn S x ⊆ T := fun x => pathComponentIn_subset.trans hS
  have hpc : ∀ x ∈ S, IsPathConnected ((↑) ⁻¹' pathComponentIn S x : Set T) := fun x hx =>
    (isPathConnected_pathComponentIn hx).preimage_coe (hsub x)
  have htouch : ∀ x ∈ S, ∀ i, ∃ u ∈ ((↑) ⁻¹' pathComponentIn S x : Set T), ℓ i u = 0 := by
    intro x hx i
    obtain ⟨t, h1, h2⟩ := ht x hx i
    exact ⟨⟨t, hS h1.target_mem⟩, h1, by simp only [ℓ, h2, zero_div]⟩
  refine Crossing.false_of_touch (ℓ := ℓ) ?_ (hpc x hx) (hpc y hy) hℓ ?_ ?_ ?_ (htouch x hx)
    (htouch y hy)
  · rw [Set.disjoint_left]
    intro z h1 h2
    exact hxy (JoinedIn.trans h1 (JoinedIn.symm h2))
  · intro i z _
    exact div_nonneg (z.2 i) (hsum z).le
  · intro z _
    simp only [ℓ]
    rw [← add_div, ← add_div, div_self (hsum z).ne']
  · intro z _ z' _ h1
    refine Subtype.ext (h.eq_of_wall_eq (div_pos (hsum z) (hsum z')) fun i => ?_)
    have h2 := h1 i
    simp only [ℓ] at h2
    rw [div_eq_div_iff (hsum z).ne' (hsum z').ne'] at h2
    rw [div_mul_eq_mul_div, eq_div_iff (hsum z').ne', h2, mul_comm]

end MathlibExt.UpperHalfPlaneWall
