import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Comp

/-!
# A bar-invariant rate has no first-order term (N64, #14178, T11)

If a kinetic rate is invariant under the bar reflection `z ↦ z⁻¹`, its first derivative at the
vacuum `z = 1` vanishes. This is the reflection route to the second-order error. It is
sufficient, but positivity alone already gives the same conclusion
(`QOU.Units.HeckeKineticPositivity.sq_dvd_of_localMin`).

No measured value enters. Preregistration:
`computations/probes/n64_long_wavelength/PREREGISTRATION-3.md`.
-/

namespace QOU.Units.HeckeKineticPositivity

/-- **T11.** A rate invariant under `z ↦ z⁻¹` near the vacuum has zero first derivative there. -/
theorem deriv_eq_zero_of_bar_invariant (f : ℝ → ℝ) (f' : ℝ) (hf : HasDerivAt f f' 1)
    (hbar : (fun z => f z⁻¹) =ᶠ[nhds 1] f) : f' = 0 := by
  have hinv : HasDerivAt (fun z : ℝ => z⁻¹) (-1) 1 := by
    simpa using hasDerivAt_inv (one_ne_zero : (1 : ℝ) ≠ 0)
  have hf' : HasDerivAt f f' ((fun z : ℝ => z⁻¹) 1) := by simpa using hf
  have hcomp : HasDerivAt (fun z => f z⁻¹) (f' * -1) 1 := hf'.comp 1 hinv
  have := (hcomp.congr_of_eventuallyEq hbar.symm).unique hf
  linarith

end QOU.Units.HeckeKineticPositivity
