/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.CechCircleClassesH2.CechH1RealEqOne
import QOU.Transcendental.MathlibExt.CechCircleClassesH2.ExistsIsChernClass

/-!
# `CechCircleClassesH2`, step 4 of 4: `existsUnique_isChernClass`

One archimedean step per module. The overview is in the root file, which holds step 1.

Archimedean step: T3 existsUnique_isChernClass
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

variable (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]

/-- **`c₁ : Ȟ¹(X; U(1)) → Ȟ²(X; ℤ)` is a bijection** on a paracompact Hausdorff space: every
integer class is the Chern class of exactly one class of circle bundles. -/
theorem existsUnique_isChernClass
    (c : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)) :
    ∃! z, IsChernClass X z c := by
  obtain ⟨hex, h1, hmul⟩ := isChernClass_hom X
  obtain ⟨z, hz⟩ := exists_isChernClass X c
  refine ⟨z, hz, fun y hy => ?_⟩
  obtain ⟨d, hd, -⟩ := hex z⁻¹
  have h2 : c * d = 1 := by
    have h3 := hmul z z⁻¹ c d hz hd
    rw [mul_inv_cancel] at h3
    exact (hex 1).unique h3 h1
  have h4 := hmul y z⁻¹ c d hy hd
  rw [h2, isChernClass_one_iff] at h4
  obtain ⟨w, hw⟩ := h4
  rw [cechH1_real_eq_one X w] at hw
  have h5 : CechH1.map (expExtension X).π
      (1 : CechH1 (contPresheaf X (Multiplicative ℝ)) (IsOpenCover X)) = 1 := by
    exact congrArg (cechH1Class (Cov := IsOpenCover X) (topOpenCover X)
      (isOpenCover_topOpenCover X)) (oneCocycle_ext' (PresheafOfGroups.OneCochain.ext
        (by funext i j T a b; exact map_one _)))
  rw [h5] at hw
  exact (mul_inv_eq_one.1 hw.symm)

end CentralExtension.Cech
