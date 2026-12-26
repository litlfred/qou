/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Normed.Ring.Ultra
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvOfLeMul
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvShift

/-!
# Coefficients of the derivative

Archimedean step: T3 `Conv.deriv`

Integers have norm at most `1`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- The coefficients `(j + 1) c (j + 1)` converge below `r` if `c` does. -/
theorem Conv.deriv {r : ℝ} {c : ℕ → K} (hc : Conv r c) :
    Conv r fun j => ((j + 1 : ℕ) : K) * c (j + 1) := by
  refine hc.shift.of_le_mul fun j => ?_
  rw [norm_mul]
  gcongr
  exact (IsUltrametricDist.norm_natCast_le_one K _).trans
      (by linarith [(Nat.cast_nonneg j : (0:ℝ) ≤ j)])

end MathlibExt.ColemanPolylog
