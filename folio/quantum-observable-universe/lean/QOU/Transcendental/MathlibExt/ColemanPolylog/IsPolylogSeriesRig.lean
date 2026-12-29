/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvPoly

/-!
# The polylogarithm series are rigid

Archimedean step: T3 `IsPolylogSeries.rig`

This is its definition together with the convergence of the coefficients.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

variable (p) in
include hp in
/-- The function `S n` is rigid on the open unit disc. -/
theorem IsPolylogSeries.rig {S : ℕ → K → K} (hS₀ : IsPolylogSeries S) (n : ℕ) : Rig 1 (S n) :=
  ⟨_, conv_poly p n, fun z hz => hS₀ n z hz⟩

end MathlibExt.ColemanPolylog
