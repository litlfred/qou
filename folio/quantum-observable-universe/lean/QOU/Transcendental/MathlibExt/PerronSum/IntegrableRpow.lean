import Mathlib.Analysis.SpecialFunctions.JapaneseBracket

/-!
# An integrable power

Step of `QOU.Transcendental.MathlibExt.PerronSum`; bean qou-pddf.

Archimedean step: T2 integrable_rpow
-/

set_option autoImplicit false

namespace PerronSum

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- `(1 + |t|)^{-p}` is integrable for `p > 1`. -/
theorem integrable_rpow {p : ℝ} (hp : 1 < p) : Integrable fun t : ℝ => (1 + |t|) ^ (-p) := by
  simpa using integrable_one_add_norm (E := ℝ) (μ := volume) (r := p) (by simpa)

end PerronSum
