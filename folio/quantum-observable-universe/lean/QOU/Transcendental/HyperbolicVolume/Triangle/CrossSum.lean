import QOU.Transcendental.HyperbolicVolume.Triangle.Barycentric

set_option autoImplicit false

/-!
# The volume over a triangle: `cross_sum`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Triangle`.

Archimedean step: T3 `cross_sum`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

theorem cross_sum (v1 v2 v3 w : ℂ) :
    cross (v2 - v1) (w - v1) + cross (v3 - v2) (w - v2) + cross (v1 - v3) (w - v3)
      = cross (v2 - v1) (v3 - v1) := by
  simp only [cross_eq, sub_re, sub_im]; ring

end QOU.HyperbolicVolume
