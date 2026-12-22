import QOU.Transcendental.BraidKnotOctonion.CechCofinalCover
import QOU.Core.Cech.TetrahedronNerve

/-!
# `CechNerveTetrahedron`, step 1 of 9: `val_one`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 val_one
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]

/-- Hypotheses on a four-set open family: all intersections of at most three
members are nonempty and preconnected. -/
structure TetCover (U : Fin 4 → Opens X) : Prop where
  ne3 : ∀ i j k, ((U i ⊓ U j ⊓ U k : Opens X) : Set X).Nonempty
  pre3 : ∀ i j k, IsPreconnected ((U i ⊓ U j ⊓ U k : Opens X) : Set X)
  pre2 : ∀ i j, IsPreconnected ((U i ⊓ U j : Opens X) : Set X)

variable {U : Fin 4 → Opens X} (hU : TetCover U)

/-- the chosen point of a triple intersection -/
noncomputable def tpt (i j k : Fin 4) : (U i ⊓ U j ⊓ U k : Opens X) :=
  ⟨(hU.ne3 i j k).some, (hU.ne3 i j k).some_mem⟩

/-- Value of a 2-cochain on the triple `(i,j,k)`. -/
noncomputable def val (c : TwoCochain U (contPresheaf X G)) (i j k : Fin 4) : G :=
  sec (c.ev i j k (homOfLE (inf_le_left.trans inf_le_left) : (U i ⊓ U j ⊓ U k : Opens X) ⟶ U i)
    (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right)) (tpt hU i j k)

/-- Value of a 1-cochain on the pair `(i,j)`. -/
noncomputable def val1 (α : PresheafOfGroups.OneCochain (contPresheaf X G) U) (i j : Fin 4) : G :=
  sec (α.ev i j (homOfLE inf_le_left : (U i ⊓ U j : Opens X) ⟶ U i) (homOfLE inf_le_right))
    ⟨(tpt hU i j j).1, (tpt hU i j j).2.1⟩

/-- **The degree** of a 2-cochain: the alternating product of its values on the
four faces of the tetrahedron, `c(1,2,3) c(0,2,3)⁻¹ c(0,1,3) c(0,1,2)⁻¹`. -/
noncomputable def deg (c : TwoCochain U (contPresheaf X G)) : G :=
  val hU c 1 2 3 * (val hU c 0 2 3)⁻¹ * val hU c 0 1 3 * (val hU c 0 1 2)⁻¹

theorem val_one (i j k : Fin 4) :
    val hU (TwoCocycle.one : TwoCocycle U (contPresheaf X G)).toTwoCochain i j k = 1 := rfl
end CentralExtension.Cech
