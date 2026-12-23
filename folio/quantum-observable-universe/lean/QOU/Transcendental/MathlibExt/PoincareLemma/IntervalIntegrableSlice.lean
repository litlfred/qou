import QOU.Transcendental.MathlibExt.PoincareLemma.ContDiffOnExtDeriv

/-!
# The Poincaré lemma on an open star-shaped set, step 14 of 18: `intervalIntegrable_slice`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.intervalIntegrable_slice`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

variable {U : Set E} {p : E}

omit [NormedSpace ℝ E] in
theorem intervalIntegrable_slice {V : Type*} [NormedAddCommGroup V] {W : Set (E × ℝ)}
    {g : E × ℝ → V} (hg : ContinuousOn g W) {x : E} (hx : ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) :
    IntervalIntegrable (fun t => g (x, t)) volume 0 1 := by
  refine ContinuousOn.intervalIntegrable ?_
  rw [uIcc_of_le zero_le_one]
  exact continuousOn_slice hg hx

end MathlibExt.Poincare
