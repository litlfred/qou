import MathlibExt.CopiesChains
import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected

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

/-- The inclusion of the covering of `BP` is an isomorphism on homology if `A` is acyclic. -/
theorem quasiIso_incl (hA : Group.IsAcyclic A) : QuasiIso ((TopCat.chains k).map (incl a h)) :=
  doubleCylinder.quasiIso_incl _ _ k
    (quasiIso_toTop _ (copies.quasiIso_map Q _ (classifyingSpace.quasiIso_toPoint hA)))

variable (k) in
/-- The comparison of the chains of the kernel of `π` with the singular chains of the covering. -/
noncomputable def compare :
    groupHomology.inhomogeneousChains (Rep.trivial k π.ker k) ⟶ (TopCat.chains k).obj (coneCover a h) :=
  classifyingSpace.compare k π.ker ≫ (TopCat.chains k).map (toTop.map (nerveCover.ofKer π)) ≫
    (TopCat.chains k).map (incl a h)

theorem quasiIso_compare (hπ : Function.Surjective π) (hA : Group.IsAcyclic A) :
    QuasiIso (compare k a h) := by
  have := quasiIso_toTop (k := k) _ (nerveCover.quasiIso_ofKer hπ)
  have := quasiIso_incl (k := k) a h hA
  rw [compare]; infer_instance

/-- On the homology of the covering, the projection is induced by the inclusion of the kernel. -/
theorem compare_proj : compare k a h ≫ (TopCat.chains k).map (proj a h) =
    groupHomology.chainsMap π.ker.subtype (groupHomology.trivialMap k π.ker.subtype) ≫
      classifyingSpace.compare k P ≫
        (TopCat.chains k).map (mappingCone.incl (classifyingSpace.map a)) := by
  have e₁ : incl a h ≫ proj a h =
      toTop.map (nerveCover.proj π) ≫ mappingCone.incl (classifyingSpace.map a) :=
    doubleCylinder.incl_map ..
  have e₂ : toTop.map (nerveCover.ofKer π) ≫ toTop.map (nerveCover.proj π) =
      classifyingSpace.map π.ker.subtype := (toTop.map_comp _ _).symm
  rw [reassoc_of% classifyingSpace.compare_naturality (k := k) π.ker.subtype, compare]
  simp only [Category.assoc, ← Functor.map_comp]
  rw [e₁, reassoc_of% e₂]

variable (k) in
/-- **The homology of the covering is the homology of the kernel of `π`.** -/
noncomputable def homologyIso (hπ : Function.Surjective π) (hA : Group.IsAcyclic A) (n : ℕ) :
    groupHomology (Rep.trivial k π.ker k) n ≅ ((TopCat.chains k).obj (coneCover a h)).homology n :=
  have := quasiIso_compare (k := k) a h hπ hA
  isoOfQuasiIsoAt (compare k a h) n

end TopCat.coneCover
