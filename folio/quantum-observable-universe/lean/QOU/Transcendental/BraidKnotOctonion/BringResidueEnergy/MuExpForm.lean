import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy.ChiralSignCanonical
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy.MirrorEqBar

/-!
# `BringResidueEnergy`, step 5 of 10: `mu_exp_form`

Split from `QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 mu_exp_form
-/

namespace QOU.MassTheory.BringResidueEnergy
open Real

/-! ## The relative minimum (owner's principle): a preferred twist direction

Owner (2026-10-12): the collision takes the twist that makes the rotational energy a relative minimum.
The ambient residue supplies flow time `2ℓ`; the collision adds `s`, total `t = s + 2ℓ`; minimising
`E = −log μ` maximises `μ`.

* `hasDerivAt_mu_zero`: `μ'(0) = ln q · (w_S − w_A)`.
* `mu_increasing_at_zero_conventionD`: under convention D, `w_S − w_A = (q⁴+1)/(q²+1)² > 0`, so for
  `q > 1` `μ` is increasing at `t = 0`. The relative minimum of `E` therefore sits at a positive flow
  time `t* > 0`: a PREFERRED twist direction (the `σ` side in the canonical orientation), and it
  vanishes at `q = 1` (`mu_deriv_zero_classical`). The location `t* ∈ (0, 1/2)` and its value are
  computed in `bring_residue_energy_probe.py`.
* Through `ConvolutionFlowFibre` (a flow time `s` turns the relative direction by `π s`), the
  collision's turning angle is `π (t* − 2ℓ)`. That reading is the modelling identification of that
  file, restated, not new. -/

/-- `μ` in exponential form, `q > 0`. -/
theorem mu_exp_form (q wS wA t : ℝ) (hq : 0 < q) :
    mu q wS wA t = exp (log q * t) * wS + exp (-(log q * t)) * cos (π * t) * wA := by
  unfold mu
  rw [Real.rpow_def_of_pos hq, Real.rpow_def_of_pos hq]
  ring_nf
end QOU.MassTheory.BringResidueEnergy
