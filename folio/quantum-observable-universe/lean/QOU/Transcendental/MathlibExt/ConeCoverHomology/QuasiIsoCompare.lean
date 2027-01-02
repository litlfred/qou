import QOU.Transcendental.MathlibExt.ConeCoverHomology.QuasiIsoIncl

/-!
# ConeCoverHomology: `quasiIso_compare`

* `compare`: the comparison of the chains of the kernel of `π` with the singular chains of the
  covering.
* `quasiIso_compare`

Archimedean step: T3 `quasiIso_compare`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology ChainComplex

universe u

namespace TopCat.coneCover

open SSet

variable {k : Type u} [CommRing k] {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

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
  have h := quasiIso_comp (hφ := ‹QuasiIso ((chains k).map (toTop.map (nerveCover.ofKer π)))›)
    (hφ' := ‹QuasiIso ((chains k).map (incl a h))›)
  exact quasiIso_comp (hφ := inferInstance) (hφ' := h)

end TopCat.coneCover
