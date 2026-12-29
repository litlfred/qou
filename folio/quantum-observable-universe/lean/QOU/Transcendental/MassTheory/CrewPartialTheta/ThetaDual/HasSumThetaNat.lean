import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual.HasSumThetaSq

/-!
# Resurgence of partial theta series: decay of the theta series on rays: `hasSum_theta_nat`

A step of `ThetaDual`.

Archimedean step: T2 hasSum_theta_nat
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem hasSum_theta_nat (hq : QCoeff (sq g)) {t : ℂ} (ht : 0 < t.im) :
    HasSum (fun n : ℕ => g n * exp (2 * π * I * n ^ 2 * t)) (theta g t) :=
  (hasSum_sq.1 (hasSum_theta_sq hq ht)).congr_fun fun n => by push_cast; ring_nf

end MathlibExt.PartialTheta
