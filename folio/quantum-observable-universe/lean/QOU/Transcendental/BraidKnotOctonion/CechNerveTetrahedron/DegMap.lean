import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.ValOne
import QOU.Transcendental.BraidKnotOctonion.CechCofinalCover
import QOU.Core.Cech.TetrahedronNerve

/-!
# `CechNerveTetrahedron`, step 2 of 9: `deg_map`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 deg_map
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]
variable {U : Fin 4 → Opens X} (hU : TetCover U)

/-- The constant 1-cochain with values `w i j`. -/
def constOneCochain (w : Fin 4 → Fin 4 → G) : PresheafOfGroups.OneCochain (contPresheaf X G) U where
  ev i j T _ _ := (ContinuousMap.const T (w i j) : C(T, G))
  ev_precomp _ _ _ _ _ _ _ := rfl

variable {H : Type} [TopologicalSpace H] [CommGroup H] [IsTopologicalGroup H] [DiscreteTopology H]

/-- The degree is natural in the coefficients. -/
theorem deg_map (φ : G →* H) (hφ : Continuous φ) (c : TwoCocycle U (contPresheaf X G)) :
    deg hU (c.map (postcomp X φ hφ)).toTwoCochain = φ (deg hU c.toTwoCochain) := by
  simp only [deg, map_mul, map_inv]; rfl
end CentralExtension.Cech
