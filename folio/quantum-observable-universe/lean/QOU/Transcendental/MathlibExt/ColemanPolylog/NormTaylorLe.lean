/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Normed.Ring.Ultra
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The Taylor remainder of a monomial

Archimedean step: T3 `norm_taylor_le`

Induction on `m`, with the ultrametric inequality.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- For `‖x‖, ‖h‖ ≤ s` one has `‖(x + h)^{m+1} - x^{m+1} - (m + 1) h x^m‖ s ≤ ‖h‖^2 s^m`. -/
theorem norm_taylor_le {x h : K} {s : ℝ} (h0 : 0 < s) (hx : ‖x‖ ≤ s) (hh : ‖h‖ ≤ s) (m : ℕ) :
    ‖(x + h) ^ (m + 1) - x ^ (m + 1) - h * (((m + 1 : ℕ) : K) * x ^ m)‖ * s ≤ ‖h‖ ^ 2 * s ^ m := by
  induction m with
  | zero => simp
  | succ m ih =>
    have e : (x + h) ^ (m + 1 + 1) - x ^ (m + 1 + 1) - h * (((m + 1 + 1 : ℕ) : K) * x ^ (m + 1)) =
        (x + h) * ((x + h) ^ (m + 1) - x ^ (m + 1) - h * (((m + 1 : ℕ) : K) * x ^ m)) +
          ((m + 1 : ℕ) : K) * h ^ 2 * x ^ m := by push_cast; ring
    rw [e, ← le_div_iff₀ h0]
    refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le ?_ ?_)
    · rw [norm_mul, le_div_iff₀ h0, mul_assoc]
      have h1 : ‖x + h‖ ≤ s := (IsUltrametricDist.norm_add_le_max _ _).trans (max_le hx hh)
      calc _ ≤ s * (‖h‖ ^ 2 * s ^ m) := by gcongr
        _ = _ := by ring
    · rw [norm_mul, norm_mul, norm_pow, norm_pow, le_div_iff₀ h0]
      have h1 : ‖((m + 1 : ℕ) : K)‖ ≤ 1 := IsUltrametricDist.norm_natCast_le_one K _
      calc _ ≤ 1 * ‖h‖ ^ 2 * s ^ m * s := by gcongr
        _ = _ := by ring

end MathlibExt.ColemanPolylog
