import QOU.Core.Cech.TriSurface
import QOU.Core.Cech.Genus4GaussBonnet

/-!
# The 19-vertex genus-4 triangulation as a `TriSurface`

The tables of `MathlibExt.CechGenus4Nerve` and `QOU.Core.Cech.Genus4GaussBonnet` (19 vertices,
75 edges, 50 oriented faces, `χ = −6`) packed as a `CentralExtension.Cech.TriSurface`. Every
condition of `TriSurface.Valid` is the kernel-checked fact of the same name already proved
there, so this file adds no new check.

No `sorry`, no axiom, no empirical input.

-- Ref: [leitner2026] lifting-and-descent, route R3, surface steps S1–S2 (bean qou-mlo7)
-/

set_option autoImplicit false

namespace CentralExtension.Cech.Genus4

/-- The genus-4 model surface. -/
def genus4 : TriSurface 19 75 50 :=
  ⟨fA, fB, fC, eA, eB, paths, vertDeg, linkRank, oppPos, isAdj, faceChernInt, 90⟩

instance genus4_valid : genus4.Valid :=
  ⟨by decide, cert, colD, edge_ne, side_sq, face_distinct, face0_unique, isAdj_ne, isAdj_symm,
    edgeBase90_self, edgeBase90_antisymm, face_opp_props, face_unique_of_subset,
    face_gauss_bonnet_90⟩

end CentralExtension.Cech.Genus4
