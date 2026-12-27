/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Geometry.Manifold.IsManifold.Basic
import QOU.Transcendental.MathlibExt.RiemannSphere.Charts

/-!
# The Riemann sphere is a Riemann surface

The two coordinates are `z` away from `∞` and `1/z` away from `0`. They change by `z ↦ 1/z`, which is
holomorphic off `0` (`isManifold`).

Archimedean step: T1 isManifold
-/

set_option autoImplicit false

namespace MathlibExt.RiemannSphere

open Set Topology Filter OnePoint
open scoped Manifold

instance isManifold : IsManifold 𝓘(ℂ) ⊤ Sphere := by
  have hinv : ContDiffOn ℂ ⊤ (fun w : ℂ => w⁻¹) {0}ᶜ := fun w hw =>
    (contDiffAt_inv ℂ hw).contDiffWithinAt
  refine isManifold_of_contDiffOn _ _ _ fun e e' he he' => ?_
  rcases he with rfl | rfl <;> rcases he' with rfl | rfl
  · refine (contDiffOn_id (𝕜 := ℂ)).congr fun w hw => ?_
    exact charts.2.1 w
  · refine (hinv.mono fun w hw => ?_).congr fun w hw => ?_
    · rintro rfl
      exact ((charts.2.2.1 _).1 hw.1.2) inversion_zero
    · have h0 : w ≠ 0 := by
        rintro rfl
        exact ((charts.2.2.1 _).1 hw.1.2) inversion_zero
      change chartZero (inversion (w : OnePoint ℂ)) = _
      rw [inversion_coe h0]
      exact charts.2.1 _
  · refine (hinv.mono fun w hw => ?_).congr fun w hw => ?_
    · rintro rfl
      have := hw.1.2
      rw [mem_preimage, charts.1] at this
      exact this inversion_zero
    · have h0 : w ≠ 0 := by
        rintro rfl
        have := hw.1.2
        rw [mem_preimage, charts.1] at this
        exact this inversion_zero
      change chartZero (inversion (w : OnePoint ℂ)) = _
      rw [inversion_coe h0]
      exact charts.2.1 _
  · refine (contDiffOn_id (𝕜 := ℂ)).congr fun w hw => ?_
    change chartZero (inversion (inversion (w : OnePoint ℂ))) = w
    rw [inversion_involutive]
    exact charts.2.1 w

end MathlibExt.RiemannSphere
