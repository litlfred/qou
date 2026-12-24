import QOU.Transcendental.MassTheory.HyperbolicGeodesic
import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis

/-!
# The vertical segment is a constant-speed minimiser

The segment `vseg a b` runs up the z-axis from height `a` to height `b` at
constant hyperbolic speed `|log b - log a|`. Its length is therefore
`|log b - log a|`, which is the hyperbolic distance between its ends (`dH_zpt`),
so it is a minimiser. This is the model case of geodesic existence in `H³`.

Archimedean step: T3 vseg_isHypMinimizer

  -- Ref: [ratcliffe] §4.6 (geodesics of the upper half-space model)
  -- Ref: [leitner2026] bean qou-r111 (existence half)
-/

namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric

/-- **The vertical segment is a minimiser.** For `a, b > 0` the path `vseg a b`
is a constant-speed length-minimiser between the z-axis points at heights `a`
and `b`. -/
theorem vseg_isHypMinimizer {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    IsHypMinimizer (vseg a b) (zpt a) (zpt b) where
  admissible := admissiblePath_vseg ha hb
  minimal := by
    rw [pathLenH_vseg, dH_zpt ha hb, Real.log_div hb.ne' ha.ne']
  constSpeed := fun s _ t _ => by
    simp only [hypSpeed, hypSpeed_vseg_eq]

end QOU.Archimedean
