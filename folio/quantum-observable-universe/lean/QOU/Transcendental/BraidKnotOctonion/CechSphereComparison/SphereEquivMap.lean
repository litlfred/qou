import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivEqOneIff
import QOU.Transcendental.BraidKnotOctonion.CechSphereHemispheres
import MathlibExt.CechGoodRefinement

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `CechSphereComparison`, step 7 of 7: `sphereEquiv_map`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereComparison` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sphereEquiv_map
-/


namespace CentralExtension.Cech

open CategoryTheory TopologicalSpace CechGerbe
variable {X : Type} [TopologicalSpace X]

section Conditional

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]


variable {H : Type} [TopologicalSpace H] [CommGroup H] [IsTopologicalGroup H] [DiscreteTopology H]

theorem sphereEquiv_map [HemiComputesCech G] [HemiComputesCech H] (φ : G →* H)
    (hφ : Continuous φ) (x : CechH2 (contPresheaf S2 G) (SupForm.IsOpenCover (X := S2))) :
    sphereEquiv (CechH2.map (postcomp S2 φ hφ) x) = φ (sphereEquiv x) := by
  obtain ⟨z, rfl⟩ := (HemiComputesCech.bijective (G := G)).2 x
  induction z using Quot.ind with
  | mk c =>
    change sphereEquiv (CechH2.map (postcomp S2 φ hφ)
      (cechClass (Cov := SupForm.IsOpenCover (X := S2)) (tetCover hemi) hemi_isOpenCover c)) =
      φ (sphereEquiv (cechClass (Cov := SupForm.IsOpenCover (X := S2)) (tetCover hemi)
        hemi_isOpenCover c))
    rw [CechH2.map_cechClass]
    erw [sphereEquiv_cechClass, sphereEquiv_cechClass]
    rw [deg_map]

end Conditional

/-- **C3.** Given C2 for `ℤ` and `μₙ` coefficients (proved in `CechSphereGood`),
the 2-sphere carries `KummerSurfaceData` over **all** open covers. -/
noncomputable def kummerSurfaceData_sphere (n : ℕ) [NeZero n]
    [HemiComputesCech (Multiplicative ℤ)] [HemiComputesCech (rootsOfUnityCircle n)] :
    KummerSurfaceData S2 n (SupForm.IsOpenCover (X := S2)) where
  deg x := Multiplicative.toAdd (sphereEquiv x)
  degN x := ((Multiplicative.toAdd (kappaSection n (sphereEquiv x)) : ℤ) : ZMod n)
  degN_eq_zero_iff 𝒰 h𝒰 x := by
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd, ← kappa_eq_one_iff, kappa_kappaSection,
      sphereEquiv_eq_one_iff]
  degN_map x := by
    rw [sphereEquiv_map (kappa n) (continuous_kappa n)]
    set d := sphereEquiv x
    rw [ZMod.intCast_eq_intCast_iff_dvd_sub]
    have h1 : kappa n (d * (kappaSection n (kappa n d))⁻¹) = 1 := by
      rw [map_mul, map_inv, kappa_kappaSection, mul_inv_cancel]
    rw [kappa_eq_one_iff] at h1
    simpa [toAdd_mul, toAdd_inv, sub_eq_add_neg] using h1


end CentralExtension.Cech
