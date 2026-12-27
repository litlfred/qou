import QOU.Transcendental.MassTheory.CrewPartialTheta.CosineTransform.HasSumNatOfInt

/-!
# `hasSum_nat_iff_int`

A step of `CosineTransform`.

Archimedean step: T2 hasSum_nat_iff_int
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem hasSum_nat_iff_int {F : ℤ → ℂ} (he : ∀ n, F (-n) = F n) (h0 : F 0 = 0) (hs : Summable F) :
    HasSum (fun n : ℕ => F n) ((∑' n, F n) / 2) := hasSum_nat_of_int he h0 hs.hasSum

end MathlibExt.PartialTheta
