/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvBound

/-!
# Linear growth of the coefficients

Archimedean step: T3 `Conv.of_le_mul`

A slightly larger radius absorbs the factor `j + 1`. This covers derivatives and primitives.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- If `‖d j‖ ≤ (j + 1) ‖c j‖` and `c` converges below `r`, then so does `d`. -/
theorem Conv.of_le_mul {r : ℝ} {c d : ℕ → K} (h : Conv r c)
    (hd : ∀ j, ‖d j‖ ≤ (j + 1) * ‖c j‖) : Conv r d := by
  intro s h0 hs
  obtain ⟨t, h1, h2⟩ := exists_between hs
  have ht : 0 < t := h0.trans h1
  obtain ⟨C, hC0, hC⟩ := h.bound ht h2
  have h4 : ‖s / t‖ < 1 := by
    rw [Real.norm_of_nonneg (by positivity)]; exact (div_lt_one ht).2 h1
  have h5 : Tendsto (fun j : ℕ => ((j : ℝ) + 1) * (s / t) ^ j) atTop (𝓝 0) := by
    have := (tendsto_self_mul_const_pow_of_abs_lt_one h4).add
      (tendsto_pow_atTop_nhds_zero_of_abs_lt_one h4)
    simpa [add_mul] using this
  obtain ⟨D, hD⟩ := h5.bddAbove_range
  refine ⟨C * D, fun j => ?_⟩
  calc ‖d j‖ * s ^ j ≤ (j + 1) * ‖c j‖ * s ^ j := by gcongr; exact hd j
    _ = ‖c j‖ * t ^ j * (((j : ℝ) + 1) * (s / t) ^ j) := by rw [div_pow]; field_simp
    _ ≤ C * D := by gcongr; exacts [hC j, hD ⟨j, rfl⟩]

end MathlibExt.ColemanPolylog
