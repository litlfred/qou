import QOU.MathlibExt.ConeCoverSimplyConnected.RightSurjective

/-!
# The covering of a mapping cone of classifying spaces is simply connected

Let `a : A →* P` and `π : P →* Q` be homomorphisms, with `π` surjective and the range of `a` equal to
the kernel of `π`. Then the covering `TopCat.coneCover a h` of the mapping cone of `BA ⟶ BP` is simply
connected (`TopCat.coneCover.simplyConnectedSpace`).

Archimedean step: T3 `simplyConnectedSpace`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.coneCover

open SSet nerveCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

/-- **The covering of the mapping cone is simply connected** if `π` is surjective with kernel the range
of `a`. -/
theorem simplyConnectedSpace (hπ : Function.Surjective π) (ha : π.ker = a.range) :
    SimplyConnectedSpace (coneCover a h) := by
  obtain ⟨b, W, hW⟩ := exists_paths a h hπ ha
  exact doubleCylinder.simplyConnectedSpace_of_fibers W hW right_surjective right_fiber
    fun _ _ => path_const

end TopCat.coneCover
