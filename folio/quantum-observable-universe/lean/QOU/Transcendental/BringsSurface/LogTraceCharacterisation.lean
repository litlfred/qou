import QOU.BringsSurface.ChainTraceProduct
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Instances.RealVectorSpace
import Mathlib.LinearAlgebra.Basis.VectorSpace

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The logarithm is the only regular way to turn chain traces into sums

Row 9b of the accuracy map; owner's plan of 2026-11-29, rank 1. Pure algebra and analysis;
no physical reading. The reading of `c · ln τ` as an energy is a separate premise.

On a chain word the trace is a product over its pieces
(`QOU.Brings.ChainTrace.chain_trace_prod`). Here:

* `log_chain_trace` (here): if every piece trace is positive, `ln τ(chain) = ∑ ln τ(a i)`.
* `eq_mul_log_of_continuousOn` (`LogUniquenessContinuous`): a function `f` on `(0, ∞)` with `f (x y) = f x + f y`
  that is continuous on `(0, ∞)` is `c · ln`, with `c = f e`.
* `eq_mul_log_of_monotoneOn` (`LogUniquenessMonotone`): the same with "monotone on `(0, ∞)`" in place of continuity.
* `exists_mul_add_not_mul_log` (`LogUniquenessNeedsRegularity`): the regularity hypothesis cannot be dropped. There is an
  additive `g : ℝ → ℝ` (a `ℚ`-linear coordinate in a Hamel basis, so it uses choice) that is
  not `t ↦ c t` for any `c`; then `x ↦ g (ln x)` turns products into sums and is not `c · ln`.

So "the energy of a chain word is a function of its trace and is additive over pieces" forces
`E = c · ln τ` exactly when `E` is also continuous (or monotone) in the trace.

Archimedean step: T3 log_chain_trace
-/

namespace QOU.Brings.LogTrace

open Real Finset

/-- **Log of a chain trace is the sum of the piece logs**, for positive piece traces. -/
theorem log_chain_trace {A : Type*} [Ring A] [Algebra ℝ A] (τ : A →ₗ[ℝ] ℝ) (hone : τ 1 = 1)
    (a : ℕ → A) (H : QOU.Brings.ChainTrace.Cuts τ a) (n : ℕ) (hpos : ∀ i, 0 < τ (a i)) :
    Real.log (τ (QOU.Brings.ChainTrace.chain a n)) = ∑ i ∈ range n, Real.log (τ (a i)) := by
  rw [QOU.Brings.ChainTrace.chain_trace_prod τ hone a H n]
  exact Real.log_prod (fun i _ => (hpos i).ne')

end QOU.Brings.LogTrace
