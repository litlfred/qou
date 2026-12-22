/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.SurfaceKummer

/-!
# `SurfaceKummer`, step 2 of 4: `cechMuEquiv_tangent`

One archimedean step per module. The overview is in the root file, which holds step 1.

Archimedean step: T3 cechMuEquiv_tangent
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

namespace TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

/-- **The Kummer obstruction of the tangent circle bundle is `χ mod n`**, `χ` the face sum. -/
theorem cechMuEquiv_tangent (n : ℕ) [NeZero n] :
    S.cechMuEquiv n ((kummerExtension n S.Surf).cechObstruction S.cover S.cover_isOpenCover
        S.tangentCocycle (localRoot n S.tangentRealLift)
        (localRoot_lift n S.tangentCocycle S.tangentRealLift S.isRealLift_tangent)) =
      ((∑ f, S.faceChernInt f : ℤ) : ZMod n) := by
  rw [cechKummer_eq_map_chern n S.cover S.cover_isOpenCover S.tangentCocycle S.tangentRealLift
    S.isRealLift_tangent, cechMuEquiv_map]
  exact congrArg _ (S.deg_chern_tangentCocycle n)

end TriSurface

end CentralExtension.Cech
