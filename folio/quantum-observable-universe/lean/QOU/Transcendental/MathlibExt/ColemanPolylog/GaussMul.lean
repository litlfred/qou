/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.RingTheory.PowerSeries.Basic
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsIsColemanPolylog

/-!
# Gauss norms are submultiplicative

Archimedean step: T3 `gauss_mul`

A coefficient of the product is a finite sum of products, and the norm is ultrametric.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- If the coefficients of `f` and `g` have Gauss bounds `C` and `D` in radius `s`, those of `f g`
have the bound `C D`. -/
theorem gauss_mul {f g : PowerSeries K} {s C D : ℝ} (h0 : 0 < s) (hC : 0 ≤ C) (hD : 0 ≤ D)
    (hf : ∀ j, ‖PowerSeries.coeff j f‖ * s ^ j ≤ C) (hg : ∀ j, ‖PowerSeries.coeff j g‖ * s ^ j ≤ D)
        (j : ℕ) :
    ‖PowerSeries.coeff j (f * g)‖ * s ^ j ≤ C * D := by
  rw [← le_div_iff₀ (by positivity), PowerSeries.coeff_mul]
  refine IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg (by positivity) fun i hi => ?_
  rw [le_div_iff₀ (by positivity), norm_mul, ← mem_antidiagonal.1 hi, pow_add]
  calc ‖PowerSeries.coeff i.1 f‖ * ‖PowerSeries.coeff i.2 g‖ * (s ^ i.1 * s ^ i.2)
      = (‖PowerSeries.coeff i.1 f‖ * s ^ i.1) * (‖PowerSeries.coeff i.2 g‖ * s ^ i.2) := by ring
    _ ≤ C * D := by gcongr; exacts [hf _, hg _]

end MathlibExt.ColemanPolylog
