import QOU.Transcendental.MassTheory.SchwingerMeasureShape
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `SchwingerMeasureShape`, step 2 of 3: `efold_jacobian_two`

Split from `QOU.Transcendental.MassTheory.SchwingerMeasureShape` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 efold_jacobian_two
-/


namespace QOU.Archimedean.SchwingerMeasureShape


/-- **The rival's arithmetic, pinned.** Under the Schwinger dimension
`s = E⁻²` (the `E = m·c_q²` bridge), one energy e-fold is two proper-time
e-folds: the log-measure Jacobian is exactly 2. This states the rival
reading of the ½ precisely (adjudication vs the ρ-split reading: OPEN). -/
theorem efold_jacobian_two (E lam : ℝ) (hE : 0 < E) (hlam : 0 < lam) :
    Real.log ((lam * E)⁻¹ ^ 2) - Real.log (E⁻¹ ^ 2) = -(2 * Real.log lam) := by
  rw [Real.log_pow, Real.log_pow, Real.log_inv, Real.log_inv,
    Real.log_mul (ne_of_gt hlam) (ne_of_gt hE)]
  push_cast
  ring


end QOU.Archimedean.SchwingerMeasureShape
