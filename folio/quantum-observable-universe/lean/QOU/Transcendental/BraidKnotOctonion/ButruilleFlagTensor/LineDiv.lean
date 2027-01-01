import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.LineLinQ

/-!
# The invariant tensors of the flag manifold, step 29 of 31: `line_div`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_div`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

variable (g : SU 3) {u : E6}

theorem line_div {f h : ℝ → ℂ} {f' h' : ℂ} (hf : HasDerivAt f f' 0) (hh : HasDerivAt h h' 0)
    (h0 : h 0 ≠ 0) : HasDerivAt (fun t => (h t)⁻¹ * f t)
      ((h 0)⁻¹ * (f' - (h 0)⁻¹ * f 0 * h')) 0 := by
  refine (((hasDerivAt_inv h0).scomp (0 : ℝ) hh).mul hf).congr_deriv ?_
  change h' * -(h 0 ^ 2)⁻¹ * f 0 + (h 0)⁻¹ * f' = _
  ring

end QOU.Eightfold.ButruilleNK.Flag
