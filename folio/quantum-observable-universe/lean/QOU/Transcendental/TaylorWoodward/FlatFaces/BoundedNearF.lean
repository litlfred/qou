/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatFaces.ContDiffAtGgF

set_option autoImplicit false

/-!
# The recurrence where the faces are positive: `bounded_nearF`
-/

set_option linter.unusedVariables false

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace} {y : EdgeSpace}

/-- a function that is continuous on the domain is bounded near a compact set -/
theorem bounded_nearF (hK : IsCompact K) (hKU : K ⊆ faceDom) {f : EdgeSpace → ℝ} (hf : ∀ y ∈ faceDom, ContinuousAt f y) :
    ∃ M ≥ 0, ∀ᶠ y in 𝓝ˢ K, |f y| ≤ M := by
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn (f := f) fun y hy => (hf y (hKU hy)).continuousWithinAt
  refine ⟨max M 0 + 1, by positivity, eventually_nhdsSet_iff_forall.2 fun y hy => ?_⟩
  have h1 : |f y| < max M 0 + 1 := lt_of_le_of_lt ((hM y hy).trans (le_max_left _ _)) (by linarith)
  exact ((hf y (hKU hy)).abs.eventually_lt_const h1).mono fun _ h => h.le

end EdgeSpace

end

end QOU.TaylorWoodward
