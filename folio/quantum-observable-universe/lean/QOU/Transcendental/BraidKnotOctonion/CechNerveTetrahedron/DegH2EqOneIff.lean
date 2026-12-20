import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron
import QOU.Transcendental.BraidKnotOctonion.CechCofinalCover
import QOU.Core.Cech.TetrahedronNerve

/-!
# `CechNerveTetrahedron`, step 5 of 9: `degH2_eq_one_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 degH2_eq_one_iff
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]
variable {U : Fin 4 → Opens X} (hU : TetCover U)

/-- The degree on `H²` of the cover. -/
noncomputable def degH2 : H2 U (contPresheaf X G) → G :=
  Quot.lift (fun c => deg hU c.toTwoCochain) (fun _ _ h => (deg_rel hU h).symm)

/-- **The degree detects the class.** On a `TetCover`, a class in `H²` is
trivial exactly when its degree is `1`. -/
theorem degH2_eq_one_iff (x : H2 U (contPresheaf X G)) : degH2 hU x = 1 ↔ x = 1 := by
  induction x using Quot.ind with
  | mk c =>
    change deg hU c.toTwoCochain = 1 ↔ c.class = 1
    rw [TwoCocycle.class_eq_one_iff (contPresheaf_comm (X := X))]
    constructor
    · exact exists_coboundary_of_deg_eq_one hU c
    · rintro ⟨α, hα⟩
      have hr : TwoCocycle.Rel (TwoCocycle.one : TwoCocycle U (contPresheaf X G)) c :=
        ⟨α, fun i j k T a b d => by rw [hα]; exact (one_mul _).symm⟩
      rw [deg_rel hU hr, deg_one]
end CentralExtension.Cech
