/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvBound

/-!
# The terms tend to zero

Archimedean step: T3 `Conv.tendsto`

Compare with a radius `t` strictly between `s` and `r`: the quotient `(s/t)^j` tends to `0`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- For `s < r` the terms `‖c j‖ s^j` tend to `0`. -/
theorem Conv.tendsto {r : ℝ} {c : ℕ → K} (h : Conv r c) {s : ℝ} (h0 : 0 ≤ s) (hs : s < r) :
    Tendsto (fun j => ‖c j‖ * s ^ j) atTop (𝓝 0) := by
  obtain ⟨t, h1, h2⟩ := exists_between hs
  have ht : 0 < t := h0.trans_lt h1
  obtain ⟨C, -, hC⟩ := h.bound ht h2
  have h3 : Tendsto (fun j => C * (s / t) ^ j) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (div_nonneg h0 ht.le)
      ((div_lt_one ht).2 h1)).const_mul C
  refine squeeze_zero (fun j => by positivity) (fun j => ?_) h3
  calc ‖c j‖ * s ^ j = ‖c j‖ * t ^ j * (s / t) ^ j := by
        rw [div_pow]; field_simp
    _ ≤ _ := by gcongr; exact hC j

end MathlibExt.ColemanPolylog
