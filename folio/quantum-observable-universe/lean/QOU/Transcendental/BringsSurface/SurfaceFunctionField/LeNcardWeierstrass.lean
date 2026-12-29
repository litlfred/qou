/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.WeierstrassSetEq
import QOU.MathlibExt.RiemannHurwitz.SimpleWeights

set_option autoImplicit false

/-!
# Weierstrass points on a compact Riemann surface: `le_ncard_weierstrass`

Archimedean step: T3 `le_ncard_weierstrass`
-/

open Filter Topology RiemannRoch
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
open scoped Manifold ContDiff

namespace RiemannSurfaceField

/-- **A compact Riemann surface of genus `g ≥ 2` has at least `2 g + 2` Weierstrass points.** -/
theorem le_ncard_weierstrass (X : CompactRiemannSurface) (hg : 2 ≤ genus X) :
    2 * genus X + 2 ≤ {p : X.X | IsWeierstrass (genus X) p}.ncard := by
  haveI : IsManifold 𝓘(ℂ) 1 X.X := X.manifold.of_le (by exact_mod_cast le_top)
  obtain ⟨_, _, _, _, _, _, _⟩ := CompactSurface.exists_functionField X.X
  have hG := CompactSurface.genus_eq (X := X)
  have h := le_ncard_weierstrassSet (k := ℂ) (F := CompactSurface.Mero X.X) (by rw [← hG]; exact hg)
  rwa [← hG, weierstrassSet_eq, Set.ncard_image_of_injective _ CompactSurface.ord_injective] at h

end RiemannSurfaceField
