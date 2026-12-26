/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.SlowOscillation.ContinuousAtDx

set_option autoImplicit false

/-!
# Recurrences with slowly varying coefficients: the oscillating solution and its error: `bounded_near`
-/

namespace MathlibExt.SlowOscillation

open Topology Filter Set MathlibExt

noncomputable section

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] {U K : Set (ℝ × P)} {c Φ g : ℝ × P → ℝ} {y : ℝ × P}

/-- a function that is continuous on the open set is bounded near a compact set -/
theorem bounded_near (hK : IsCompact K) (hKU : K ⊆ U) {f : ℝ × P → ℝ} (hf : ∀ y ∈ U, ContinuousAt f y) :
    ∃ M ≥ 0, ∀ᶠ y in 𝓝ˢ K, |f y| ≤ M := by
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn (f := f) fun y hy => (hf y (hKU hy)).continuousWithinAt
  refine ⟨max M 0 + 1, by positivity, eventually_nhdsSet_iff_forall.2 fun y hy => ?_⟩
  have h1 : |f y| < max M 0 + 1 := lt_of_le_of_lt ((hM y hy).trans (le_max_left _ _)) (by linarith)
  exact ((hf y (hKU hy)).abs.eventually_lt_const h1).mono fun _ h => h.le

end

end MathlibExt.SlowOscillation
