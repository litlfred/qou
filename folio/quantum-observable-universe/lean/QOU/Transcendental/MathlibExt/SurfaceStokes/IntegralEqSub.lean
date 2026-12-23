import QOU.Transcendental.MathlibExt.SurfaceStokes.Transport
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The fundamental theorem of calculus within the unit interval

The derivative is taken within `[0, 1]`, so nothing is asked outside it.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 integral_eq_sub
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

/-- Fundamental theorem of calculus on `[0, s]` with derivatives within `[0, 1]`. -/
theorem integral_eq_sub [CompleteSpace A] {f f' : ℝ → A} (hf : ∀ s ∈ I, HasDerivWithinAt f (f' s) I s)
    (hf' : ContinuousOn f' I) {s : ℝ} (hs : s ∈ I) : ∫ r in (0 : ℝ)..s, f' r = f s - f 0 := by
  have hsub : Icc 0 s ⊆ I := Icc_subset_Icc_right hs.2
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hs.1
    (fun r hr => ((hf r (hsub hr)).continuousWithinAt).mono hsub) (fun r hr => ?_)
    ((hf'.mono (by rwa [uIcc_of_le hs.1])).intervalIntegrable)
  exact (hf r (hsub (Ioo_subset_Icc_self hr))).hasDerivAt
    (Icc_mem_nhds hr.1 (hr.2.trans_le hs.2))

end SurfaceStokes
