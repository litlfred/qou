import QOU.Transcendental.MathlibExt.ConeCoverHomology.CompareProj

/-!
# The homology of the covering of a mapping cone of classifying spaces

`TopCat.coneCover.homologyIso`: if `A` is acyclic over `k` and `π : P →* Q` is surjective, the covering
of the mapping cone of `BA ⟶ BP` has the homology of the kernel of `π`.
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology ChainComplex

universe u

namespace TopCat.coneCover

open SSet

variable {k : Type u} [CommRing k] {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

variable (k) in
/-- **The homology of the covering is the homology of the kernel of `π`.** -/
noncomputable def homologyIso (hπ : Function.Surjective π) (hA : Group.IsAcyclic A) (n : ℕ) :
    groupHomology (Rep.trivial k π.ker k) n ≅ ((TopCat.chains k).obj (coneCover a h)).homology n :=
  have := quasiIso_compare (k := k) a h hπ hA
  isoOfQuasiIsoAt (compare k a h) n

end TopCat.coneCover
