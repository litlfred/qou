/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.SurfaceKummer

/-!
# `SurfaceKummer`, step 3 of 4: `euler_number_tangent`

One archimedean step per module. The overview is in the root file, which holds step 1.

Archimedean step: T3 euler_number_tangent
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

namespace OrientedTriangulation

variable {nV nF : ℕ} [NeZero nF] (T : OrientedTriangulation nV nF)

/-- **Euler number of the tangent circle bundle.** For every closed connected oriented
triangulated surface, the Čech first Chern class of the tangent cocycle has degree
`χ = V − E + F`. -/
theorem euler_number_tangent :
    Multiplicative.toAdd (T.toTriSurface.cechEquiv
      (cechClass (Cov := SupForm.IsOpenCover (X := T.toTriSurface.Surf)) T.toTriSurface.cover
        T.toTriSurface.cover_isOpenCover (chernTwoCocycle T.toTriSurface.tangentCocycle
          T.toTriSurface.tangentRealLift T.toTriSurface.isRealLift_tangent))) =
      (nV : ℤ) - T.nE + nF :=
  (T.toTriSurface.deg_chern_tangentCocycle 1).trans T.sum_faceChernInt

end OrientedTriangulation

end CentralExtension.Cech
