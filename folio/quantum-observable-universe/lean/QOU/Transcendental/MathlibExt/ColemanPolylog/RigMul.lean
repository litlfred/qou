/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvBound
import QOU.Transcendental.MathlibExt.ColemanPolylog.GaussMul
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasSumMulSeries

/-!
# Products of rigid functions

Archimedean step: T3 `Rig.mul`

The product series, with its Gauss bound.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- The product of two rigid functions is rigid. -/
theorem Rig.mul {r : ℝ} {f g : K → K} (h : Rig r f) (h' : Rig r g) :
    Rig r (fun x => f x * g x) := by
  obtain ⟨c, hc, h⟩ := h
  obtain ⟨d, hd, h'⟩ := h'
  refine ⟨fun j => PowerSeries.coeff j (PowerSeries.mk c * PowerSeries.mk d), fun s h0 hs => ?_,
      fun x hx => ?_⟩
  · obtain ⟨C, hC0, hC⟩ := hc.bound h0 hs
    obtain ⟨D, hD0, hD⟩ := hd.bound h0 hs
    exact ⟨C * D, gauss_mul h0 hC0.le hD0.le (by simpa using hC) (by simpa using hD)⟩
  · exact hasSum_mul_series (by simpa using h x hx) (by simpa using h' x hx)

end MathlibExt.ColemanPolylog
