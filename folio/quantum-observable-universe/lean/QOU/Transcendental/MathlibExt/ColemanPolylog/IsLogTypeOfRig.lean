/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasSumIntOfNat

/-!
# Polynomials in the logarithm with rigid coefficients

Archimedean step: T3 `isLogType_of_rig`

A power series is a Laurent series.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K]

/-- A polynomial in `log x` whose coefficients are rigid on the open unit disc is of log type. -/
theorem isLogType_of_rig {log f : K → K} (d : ℕ) {φ : ℕ → K → K} (hφ : ∀ i, Rig 1 (φ i))
    (h : ∀ x, x ≠ 0 → ‖x‖ < 1 → f x = ∑ i ∈ range d, φ i x * log x ^ i) : IsLogType log f := by
  choose a ha ha' using hφ
  exact ⟨d, fun i m => match m with | Int.ofNat k => a i k | Int.negSucc _ => 0, fun x h0 hx =>
    ⟨fun i => φ i x, fun i => hasSum_int_of_nat (ha' i x hx), h x h0 hx⟩⟩

end MathlibExt.ColemanPolylog
