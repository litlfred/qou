import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Algebra.Polynomial

/-!
# `CosResummationNoGo`, step 1 of 7: `alpha`

Split from `QOU.Transcendental.Nuclear.CosResummationNoGo` so that each module carries one archimedean step
(per-theorem strangler, bean qou-pdix). The overview is in the root file, which holds
step 7 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 alpha
-/

namespace QOU.Transcendental.CosResummationNoGo

open Polynomial Real

/-- The half eigenphase `α(q) = (z − 1) h / 2`, `z = q³/(q² + 1)`, `h = q − q⁻¹`. -/
noncomputable def alpha (q : ℝ) : ℝ := (q ^ 3 / (q ^ 2 + 1) - 1) * (q - q⁻¹) / 2

end QOU.Transcendental.CosResummationNoGo
