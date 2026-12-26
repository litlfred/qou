/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.KuribayashiKomiyaSurfaceExists.IsConnectedKk
import QOU.Transcendental.BringsSurface.SmoothProjectiveCurve

set_option autoImplicit false

/-!
# The Riemann surfaces of the Kuribayashi–Komiya quartics exist

In `QOU/BringsSurface/ReyesCaroccaWeierstrass.lean` their existence is the hypothesis `WeierstrassTheory.kk_exists`. Here it is proved, with
the definitions of `QOU/Transcendental/BringsSurface/ReyesCaroccaCorrected.lean`.

Archimedean step: T3 `exists_kk_surface`
-/

open MvPolynomial Topology ContDiff

namespace KuribayashiKomiya

open ProjectiveZeros QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

/-- **The Riemann surfaces of the Kuribayashi–Komiya quartics exist.** For `t ∉ {-1, 2, -2}` there is a compact connected Riemann surface
with a holomorphic embedding in `ℙ²` whose image is the curve `x⁴ + y⁴ + z⁴ + t (x²y² + y²z² + z²x²) = 0`. -/
theorem exists_kk_surface {t : ℂ} (ht : KKAdmissible t) : ∃ X : CompactRiemannSurface, IsCurve X {kkQuartic t} := by
  have h := exists_surface (m := 1) (kkFamily_homogeneous t) (fun _ => finrank_tangent_kk ht) (isConnected_kk ht)
  rwa [range_kkFamily] at h

end KuribayashiKomiya
