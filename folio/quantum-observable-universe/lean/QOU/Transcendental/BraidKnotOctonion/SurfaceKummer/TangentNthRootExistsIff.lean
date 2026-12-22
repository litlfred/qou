/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.SurfaceKummer

/-!
# `SurfaceKummer`, step 4 of 4: `tangent_nthRoot_exists_iff`

One archimedean step per module. The overview is in the root file, which holds step 1.

Archimedean step: T3 tangent_nthRoot_exists_iff
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

namespace OrientedTriangulation

variable {nV nF : ℕ} [NeZero nF] (T : OrientedTriangulation nV nF)

/-- **Kummer persistence.** The tangent circle bundle has an `n`-th root on some refinement of
the star cover exactly when `n` divides `χ = V − E + F`. -/
theorem tangent_nthRoot_exists_iff (n : ℕ) [NeZero n] :
    (∃ (𝒲 : Cover.{0} (⊤ : Opens T.toTriSurface.Surf)) (_ : SupForm.IsOpenCover 𝒲)
        (ρ : 𝒲.Refines T.toTriSurface.cover)
        (η : PresheafOfGroups.OneCocycle (contPresheaf T.toTriSurface.Surf Circle) 𝒲.obj),
        ∀ (j j' : 𝒲.ι) ⦃V : Opens T.toTriSurface.Surf⦄ (a : V ⟶ 𝒲.obj j) (b : V ⟶ 𝒲.obj j'),
          η.ev j j' a b ^ n = (pullOneCocycle T.toTriSurface.cover.obj ρ.r ρ.f
            T.toTriSurface.tangentCocycle).ev j j' a b) ↔
      (n : ℤ) ∣ (nV : ℤ) - T.nE + nF :=
  exists_nthRoot_on_refinement_iff (D := T.toTriSurface.kummerSurfaceData n) n
    T.toTriSurface.cover T.toTriSurface.cover_isOpenCover T.toTriSurface.tangentCocycle
    T.toTriSurface.tangentRealLift T.toTriSurface.isRealLift_tangent isCoverDirected_isOpenCover _
    ((T.toTriSurface.deg_chern_tangentCocycle n).trans T.sum_faceChernInt)

end OrientedTriangulation

end CentralExtension.Cech
