import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.NegLogOneSubHasSum
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.NumberTheory.ZetaValues
import Mathlib.Tactic

/-!
# `DilogarithmArchimedeanLimit`, step 3 of 7: `liTwo_summand_summable`

Split from `QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 liTwo_summand_summable
-/

namespace QPochhammer

/-! ## Dilogarithm functional equations

The **duplication (Landen) identity** `Li₂(x) + Li₂(-x) = ½ Li₂(x²)` is a pure
power-series identity — provable, like `LiTwo_neg_one` (its `x = 1` special case),
by the even/odd `Function.Injective.hasSum_iff` reindex.  The **Euler reflection**
`Li₂(x) + Li₂(1-x) = π²/6 - ln x·ln(1-x)` is a *different kind* of identity: it
mixes the series with logarithms, so its proof needs the derivative
`d/dx Li₂(x) = -ln(1-x)/x` (a `HasDerivAt` of the `LiTwo` tsum) + FTC — machinery
Mathlib lacks a `Real.dilog` for.  It is stated below as a **queued formalization**
(honest `sorry`, not discharged). -/

/-- Absolute summability of the `LiTwo` summand on the open unit disc: dominated,
    term by term, by the geometric series `Σ |y|^{k+1}` (each `(k+1)⁻² ≤ 1`). -/
theorem liTwo_summand_summable {y : ℝ} (hy : |y| < 1) :
    Summable (fun k : ℕ => y ^ (k + 1) / ((k : ℝ) + 1) ^ 2) := by
  have hgeom : Summable (fun k : ℕ => |y| ^ (k + 1)) := by
    simpa [pow_succ] using (summable_geometric_of_lt_one (abs_nonneg y) hy).mul_right |y|
  apply Summable.of_norm_bounded hgeom
  intro k
  rw [Real.norm_eq_abs, abs_div, abs_pow,
      abs_of_pos (by positivity : (0 : ℝ) < ((k : ℝ) + 1) ^ 2)]
  exact div_le_self (pow_nonneg (abs_nonneg y) _)
    (by nlinarith [Nat.cast_nonneg (α := ℝ) k])
end QPochhammer
