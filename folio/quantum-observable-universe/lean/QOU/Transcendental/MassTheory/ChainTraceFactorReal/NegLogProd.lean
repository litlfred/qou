import QOU.MassTheory.ChainTraceFactor
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import QOU.Core.ChainTraceFactorRealAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `ChainTraceFactorReal`, step 1 of 2: `neg_log_prod`

Split from `QOU.Transcendental.MassTheory.ChainTraceFactorReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ChainTraceFactorReal.lean`.

Archimedean step: T3 neg_log_prod
-/

set_option autoImplicit false

namespace QOU.Mass.ChainTraceFactor

open Finset

/-- `-log` of a product of positive factors is the sum of the `-log`s: given the
factorisation of the trace over the chain, the canonical `L` is a sum over interfaces. -/
theorem neg_log_prod {ι : Type*} (s : Finset ι) (f : ι → ℝ) (hf : ∀ i ∈ s, 0 < f i) :
    -Real.log (∏ i ∈ s, f i) = ∑ i ∈ s, -Real.log (f i) := by
  rw [Real.log_prod (fun i hi => (hf i hi).ne'), Finset.sum_neg_distrib]

end QOU.Mass.ChainTraceFactor
