/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.Cech.OrientedTriangulation
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.Genus4TangentNthRootExistsIff

/-!
# Euler number and Kummer classes of the tangent circle bundle, for every closed surface

For every valid triangulated surface `S`:

* `cechMuEquiv`, `cechMuEquiv_map`: `Ȟ²(S; μₙ) ≃ ℤ/n`, and `ℤ → μₙ` induces reduction mod `n`;
* `cechMuEquiv_tangent`: the obstruction to an `n`-th root of the tangent circle bundle is the
  face sum mod `n`.

For every closed connected oriented triangulated surface `T`:

* `OrientedTriangulation.euler_number_tangent`: the Euler number is `V − E + F`;
* `OrientedTriangulation.tangent_nthRoot_exists_iff`: an `n`-th root exists iff `n ∣ V − E + F`.

What stays cited: that every closed smooth surface has a triangulation, and that the tangent
cocycle of the triangulation is the unit tangent bundle of the smooth surface.

The statements are one per module, here and in `SurfaceKummer/`.

Archimedean step: T3 cechMuEquiv_map

No `sorry`, no axiom, no empirical input.

-- Ref: [milnor-stasheff1974] Cor. 11.12, surface case (beans qou-n0wz, qou-tx5g)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

/-- `μₙ ≃ ℤ/n`, inverse to `k ↦ exp(2πik/n)`. -/
noncomputable def rootsEquivZMod (n : ℕ) [NeZero n] : rootsOfUnityCircle n ≃ ZMod n :=
  Equiv.ofBijective (fun z => ((Multiplicative.toAdd (kappaSection n z) : ℤ) : ZMod n)) <| by
    have key : ∀ d : Multiplicative ℤ,
        ((Multiplicative.toAdd (kappaSection n (kappa n d)) : ℤ) : ZMod n) =
          (Multiplicative.toAdd d : ℤ) := by
      intro d
      rw [ZMod.intCast_eq_intCast_iff_dvd_sub]
      have h1 : kappa n (d * (kappaSection n (kappa n d))⁻¹) = 1 := by
        rw [map_mul, map_inv, kappa_kappaSection, mul_inv_cancel]
      rw [kappa_eq_one_iff] at h1
      simpa [toAdd_mul, toAdd_inv, sub_eq_add_neg] using h1
    refine ⟨fun z w h => ?_, fun k => ⟨kappa n (Multiplicative.ofAdd (k.val : ℤ)), ?_⟩⟩
    · have h' := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ n).1 h
      have h1 : kappa n (kappaSection n w * (kappaSection n z)⁻¹) = 1 := by
        rw [kappa_eq_one_iff]
        simpa [toAdd_mul, toAdd_inv, sub_eq_add_neg] using h'
      rw [map_mul, map_inv, kappa_kappaSection, kappa_kappaSection, mul_inv_eq_one] at h1
      exact h1.symm
    · refine (key _).trans ?_
      simp

namespace TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

/-- **`Ȟ²(S; μₙ) ≃ ℤ/n`** for a valid triangulated surface. -/
noncomputable def cechMuEquiv (n : ℕ) [NeZero n] :
    CechH2 (contPresheaf S.Surf (rootsOfUnityCircle n)) (SupForm.IsOpenCover (X := S.Surf)) ≃
      ZMod n :=
  S.cechEquiv.trans (rootsEquivZMod n)

/-- Under `Ȟ²(S; ℤ) ≃ ℤ` and `Ȟ²(S; μₙ) ≃ ℤ/n`, the map induced by `ℤ → μₙ` is reduction mod `n`,
so `Ȟ²(S; μₙ)` is the cokernel of multiplication by `n`. -/
theorem cechMuEquiv_map (n : ℕ) [NeZero n]
    (x : CechH2 (contPresheaf S.Surf (Multiplicative ℤ)) (SupForm.IsOpenCover (X := S.Surf))) :
    S.cechMuEquiv n (CechH2.map (kappaMap n) x) = (Multiplicative.toAdd (S.cechEquiv x) : ℤ) :=
  (S.kummerSurfaceData n).degN_map x

end TriSurface

end CentralExtension.Cech
