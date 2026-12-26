import QOU.Transcendental.MathlibExt.ConeTransitive.ImageMulMemNhds

/-!
# The identity component of the unit group acts transitively on the cone

Let `A` be a real Banach algebra with a continuous involution.  The orbits of an open normal subgroup
of `Aˣ` on the cone of the elements `g g*` are open.  So such a subgroup, for instance the connected
component of `1`, acts transitively if the cone is connected.

* `HermitianSquares.image_mul_mem_nhds`: the orbits are open.
* `HermitianSquares.exists_square_eq`: transitivity.

Archimedean step: T3 `HermitianSquares.exists_square_eq`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {G : Subgroup Aˣ}

/-- **An open normal subgroup acts transitively on a connected cone.** -/
theorem exists_square_eq [G.Normal] (hG : IsOpen (G : Set Aˣ))
    (hc : IsPreconnected (cone A : Set (Herm A))) {x : Herm A} (hx : x ∈ cone A) :
    ∃ g ∈ G, square g = x := by
  let S : Set (Herm A) := square '' (G : Set Aˣ)
  let S' : Set (Herm A) := {x | x ∈ cone A ∧ x ∉ S}
  have hsq (g : Aˣ) : square g ∈ cone A := ⟨g, sandwich_one (g : A)⟩
  have hsq' {x : Herm A} (hx : x ∈ cone A) : ∃ g : Aˣ, square g = x := by
    obtain ⟨g, hg⟩ := hx
    exact ⟨g, Subtype.ext ((sandwich_one (g : A)).trans hg.symm)⟩
  have hS : IsOpen S := isOpen_iff_mem_nhds.2 fun x ⟨g, hg, hx⟩ => by
    rw [← hx]
    refine Filter.mem_of_superset (image_mul_mem_nhds hG g) ?_
    rintro _ ⟨h, hh, rfl⟩
    exact ⟨h * g, G.mul_mem hh hg, rfl⟩
  have hS' : IsOpen S' := isOpen_iff_mem_nhds.2 fun x ⟨hx, hx'⟩ => by
    obtain ⟨g, rfl⟩ := hsq' hx
    refine Filter.mem_of_superset (image_mul_mem_nhds hG g) ?_
    rintro _ ⟨h, hh, rfl⟩
    refine ⟨hsq _, fun ⟨k, hk, hk'⟩ => hx' ⟨h⁻¹ * k, G.mul_mem (G.inv_mem hh) hk, ?_⟩⟩
    change square k = square (h * g) at hk'
    rw [square_mul, hk', square_mul h g]
    exact sandwich_inv_sandwich h (square g)
  have h := hc.subset_left_of_subset_union hS hS' (disjoint_left.2 fun x hx hx' => hx'.2 hx)
    (fun x hx => (em (x ∈ S)).imp id fun h => ⟨hx, h⟩)
    ⟨square 1, hsq 1, 1, G.one_mem, rfl⟩ hx
  exact h

end MathlibExt.HermitianSquares
