import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import QOU.Transcendental.MathlibExt.QEulerSeries

/-!
# `QGamma`: definitions

The overview is in `QGamma.lean`.
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

/-- The complex `q`-Gamma function `Γ_q(s) = (1 − q)^{1−s} (q;q)_∞ / (q^s;q)_∞`, `0 < q < 1`. -/
noncomputable def qGamma (q : ℝ) (s : ℂ) : ℂ :=
  ((1 - q : ℝ) : ℂ) ^ (1 - s) * (pochInf (q : ℂ) q / pochInf (q : ℂ) ((q : ℂ) ^ s))

/-- `1/Γ_q`, an entire function: `(1 − q)^{s−1} (q^s;q)_∞ / (q;q)_∞`. -/
noncomputable def qGammaInv (q : ℝ) (s : ℂ) : ℂ :=
  ((1 - q : ℝ) : ℂ) ^ (s - 1) * pochInf (q : ℂ) ((q : ℂ) ^ s) / pochInf (q : ℂ) q

end MathlibExt.QGamma
