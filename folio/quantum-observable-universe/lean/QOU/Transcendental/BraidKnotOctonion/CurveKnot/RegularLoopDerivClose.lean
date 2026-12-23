/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoop
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# The derivative of a regular closed curve is uniformly continuous

`IsRegularLoop.exists_deriv_close`: `γ'` is uniformly continuous on `[-1, 2]` (Heine–Cantor), and
by periodicity any two times at most `1` apart move into that interval together.

Archimedean step: T3 IsRegularLoop.exists_deriv_close

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set Function

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace IsRegularLoop

variable {γ : ℝ → E}

/-- **The derivative of a regular closed curve is uniformly continuous.** -/
theorem exists_deriv_close (hγ : IsRegularLoop γ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ, 0 < δ ∧ δ ≤ 1 ∧ ∀ s t, |t - s| ≤ δ → ‖deriv γ t - deriv γ s‖ < ε := by
  obtain ⟨δ₀, hδ₀, hδ⟩ := Metric.uniformContinuousOn_iff.mp
    ((isCompact_Icc (a := (-1 : ℝ)) (b := 2)).uniformContinuousOn_of_continuous
      hγ.continuous_deriv.continuousOn) ε hε
  refine ⟨min (δ₀ / 2) 1, by positivity, min_le_right _ _, fun s t hst => ?_⟩
  have hδ' := min_le_left (δ₀ / 2) 1
  have h1 := min_le_right (δ₀ / 2) 1
  set k : ℤ := ⌊s⌋
  have hs : deriv γ s = deriv γ (s - k * 1) := (hγ.periodic_deriv.sub_int_mul_eq k).symm
  have ht : deriv γ t = deriv γ (t - k * 1) := (hγ.periodic_deriv.sub_int_mul_eq k).symm
  rw [hs, ht, mul_one, ← dist_eq_norm]
  have hk1 := Int.floor_le s; have hk2 := Int.lt_floor_add_one s
  have := abs_le.mp (hst.trans h1)
  refine hδ _ ⟨by linarith, by linarith⟩ _ ⟨by linarith, by linarith⟩ ?_
  rw [Real.dist_eq, show t - k - (s - k) = t - s by ring]
  linarith

end IsRegularLoop

end QOU.MathlibExt.PL
