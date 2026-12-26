/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.GaussMul

/-!
# Gauss norm of a power

Archimedean step: T3 `gauss_pow`

Induction on `k`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- If the coefficients of `f` have the Gauss bound `C` in radius `s`, those of `f^k` have the bound
`C^k`. -/
theorem gauss_pow {f : PowerSeries K} {s C : ℝ} (h0 : 0 < s) (hC : 0 ≤ C)
    (hf : ∀ j, ‖PowerSeries.coeff j f‖ * s ^ j ≤ C) (k j : ℕ) : ‖PowerSeries.coeff j (f ^ k)‖ * s ^
        j ≤ C ^ k := by
  induction k generalizing j with
  | zero => by_cases h : j = 0 <;> simp [h, PowerSeries.coeff_one]
  | succ k ih => rw [pow_succ, pow_succ]; exact gauss_mul h0 (by positivity) hC ih hf j

end MathlibExt.ColemanPolylog
