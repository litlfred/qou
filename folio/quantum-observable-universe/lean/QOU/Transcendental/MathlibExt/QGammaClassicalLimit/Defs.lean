import Mathlib.Analysis.MeanInequalities
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import QOU.Transcendental.MathlibExt.QEulerSeries

/-!
# `QGammaClassicalLimit`: definitions

The overview is in `QGammaClassicalLimit.lean`.
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

/-- The real `q`-Gamma function `Γ_q(x) = (1 − q)^{1−x} (q;q)_∞ / (q^x;q)_∞`. -/
noncomputable def qGammaReal (q x : ℝ) : ℝ :=
  (1 - q) ^ (1 - x) * (pochInf q q / pochInf q (q ^ x))

/-- `[x]_q = (1 − q^x)/(1 − q)`. -/
noncomputable def qBracket (q x : ℝ) : ℝ := (1 - q ^ x) / (1 - q)

/-- The `n`-th stage `∏_{i<n} [i+1]_q / ∏_{i≤n} [x+i]_q`. -/
noncomputable def stage (q x : ℝ) (n : ℕ) : ℝ :=
  (∏ i ∈ range n, qBracket q (1 + i)) / ∏ i ∈ range (n + 1), qBracket q (x + i)

/-- The classical stage `n!/∏_{i≤n} (x+i)`. -/
noncomputable def stageOne (x : ℝ) (n : ℕ) : ℝ :=
  (∏ i ∈ range n, (1 + i : ℝ)) / ∏ i ∈ range (n + 1), (x + i)

end MathlibExt.QGammaClassicalLimit
