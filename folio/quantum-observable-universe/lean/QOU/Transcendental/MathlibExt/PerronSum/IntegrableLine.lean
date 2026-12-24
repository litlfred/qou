import QOU.Transcendental.MathlibExt.PerronSum.IntegrableRpow
import Mathlib.Analysis.Complex.Basic

/-!
# Integrability on a vertical line

Step of `QOU.Transcendental.MathlibExt.PerronSum`; bean qou-pddf.

Archimedean step: T2 integrable_line
-/

set_option autoImplicit false

namespace PerronSum

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- A function of decay `(1 + |Im s|)^{-p}`, `p > 1`, is integrable on a vertical line. -/
theorem integrable_line {a p C : ℝ} {H : ℂ → ℂ} (hp : 1 < p)
    (hc : Continuous fun t : ℝ => H (a + t * I))
    (hH : ∀ s : ℂ, s.re = a → ‖H s‖ ≤ C * (1 + |s.im|) ^ (-p)) :
    Integrable fun t : ℝ => H (a + t * I) :=
  ((integrable_rpow hp).const_mul C).mono' hc.aestronglyMeasurable
    (Eventually.of_forall fun t => by simpa using hH (a + t * I) (by simp))

end PerronSum
