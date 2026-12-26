import QOU.Transcendental.BraidKnotOctonion.CechNerveValues
import QOU.Transcendental.BraidKnotOctonion.CechNerveValues.RelIffNval
import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron
import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.DegH2Injective
import QOU.Core.Cech.SplitCore
import QOU.Core.CutLimit

/-!
# `CechNerveValues`, step 4 of 6: `class_eq_one_iff_nval`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveValues` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 class_eq_one_iff_nval
-/


open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]
variable {ι : Type} {U : ι → Opens X}


/-- The class of a cocycle on a `ConnFamily` is trivial exactly when its values
are a coboundary of a function on pairs. -/
theorem class_eq_one_iff_nval (hU : ConnFamily U) (c : TwoCocycle U (contPresheaf X G)) :
    c.class = 1 ↔ ∃ w : ι → ι → G, ∀ i j k,
      ((U i ⊓ U j ⊓ U k : Opens X) : Set X).Nonempty →
      nval c.toTwoCochain i j k = w i j * w j k * (w i k)⁻¹ := by
  have e : c.class = 1 ↔ TwoCocycle.Rel TwoCocycle.one c :=
    TwoCocycle.class_eq_iff (contPresheaf_comm (X := X)) _ _ |>.trans
      ⟨(TwoCocycle.equivalence_rel (contPresheaf_comm (X := X))).symm,
        (TwoCocycle.equivalence_rel (contPresheaf_comm (X := X))).symm⟩
  rw [e, rel_iff_nval hU]
  refine exists_congr fun w => forall_congr' fun i => forall_congr' fun j =>
    forall_congr' fun k => imp_congr_right fun hne => ?_
  have h1 : nval (TwoCocycle.one : TwoCocycle U (contPresheaf X G)).toTwoCochain i j k = 1 := by
    unfold nval; split_ifs; rfl
  rw [h1, one_mul]

/-- The cocycle with constant components `V i j k`, from a function on triples
satisfying the cocycle identity on every nonempty quadruple. -/
def ofNval (V : ι → ι → ι → G)
    (hV : ∀ i j k l, ((U i ⊓ U j ⊓ U k ⊓ U l : Opens X) : Set X).Nonempty →
      V i j k * V i k l = V j k l * V i j l) :
    TwoCocycle U (contPresheaf X G) where
  ev i j k T _ _ _ := (ContinuousMap.const T (V i j k) : C(T, G))
  ev_precomp _ _ _ _ _ _ _ _ _ := rfl
  cocycle i j k l T a b c d := ContinuousMap.ext fun x => by
    have hT : T ≤ U i ⊓ U j ⊓ U k ⊓ U l :=
      le_inf (le_inf (le_inf (leOfHom a) (leOfHom b)) (leOfHom c)) (leOfHom d)
    exact hV i j k l ⟨x.1, hT x.2⟩


end CentralExtension.Cech
