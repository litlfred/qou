import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.NumberTheory.ZetaValues
import Mathlib.Tactic

/-!
# `DilogarithmArchimedeanLimit`, step 5 of 7: `partialProduct_log_eq`

Split from `QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 partialProduct_log_eq
-/

namespace QPochhammer

/-- **First Part-A reduction:** the log of the partial product is the finite sum
    of the per-factor logs, `log Φ_n(x; q) = Σ_{k<n} -log(1 - x qᵏ)`, whenever
    every factor is positive (guaranteed for `x ∈ [0,1)`, `q ∈ [0,1]`). -/
theorem partialProduct_log_eq (q x : ℝ) (n : ℕ)
    (hpos : ∀ k ∈ Finset.range n, (0 : ℝ) < 1 - x * q ^ k) :
    Real.log (partialProductLocal q x n)
      = ∑ k ∈ Finset.range n, -Real.log (1 - x * q ^ k) := by
  unfold partialProductLocal
  rw [Real.log_inv, denomPolyLocal_eq_prod,
      Real.log_prod _ _ (fun k hk => (hpos k hk).ne')]
  simp
end QPochhammer
