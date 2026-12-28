import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.LineMoveC

/-!
# The chart of the twistor space and the action of `Sp(2)`

The twistor space `Sp(2)/U(1)Sp(1)` has the topology of the space of the projections to the complex
lines of `ℂ⁴` (`sepM`). `chartM` is the chart of the affine cell, with values in `ℂ³ = ℝ⁶`. Each
element of `Sp(2)` acts by fractional linear maps, which are smooth, and the translates of the
affine cell cover the space (`charted`). The space is connected.

`toC_fderiv_move` gives the differential of the action of `Sp(2)`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.toC_fderiv_move`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

variable (g : Sp2) {u : E6}

/-- **The differential of the action.** -/
theorem toC_fderiv_move (h0 : denZ g u ≠ 0) (v : E6) :
    toC (fderiv ℝ (charted.move g) u v) =
      dactZ (lin4 g) (denZ g u)⁻¹ (toC u) (toC v) := by
  have e : u + (0 : ℝ) • v = u := by rw [zero_smul, add_zero]
  have h1 : HasFDerivAt (moveC g) (fderiv ℝ (moveC g) u) (u + (0 : ℝ) • v) := by
    rw [e]
    exact ((contDiffAt_moveC g u h0).differentiableAt (by simp)).hasFDerivAt
  have h : HasDerivAt (fun t : ℝ => u + t • v) v 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add u
  have h6 : HasDerivAt (fun t : ℝ => moveC g (u + t • v)) (fderiv ℝ (moveC g) u v) 0 :=
    HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => u + t • v) (0 : ℝ) h1 h
  have h3 := h6.unique (hasDerivAt_pi.mpr (line_moveC g h0 v))
  have h4 : charted.move g = fun u => ofCL (moveC g u) := funext (move_eq g)
  have h5 := (ofCL.hasFDerivAt.comp u (e ▸ h1)).fderiv
  rw [h4]
  refine (congrArg (fun L : E6 →L[ℝ] E6 => toC (L v)) h5).trans ?_
  change toC (ofC (fderiv ℝ (moveC g) u v)) = _
  rw [toC_ofC, h3]

end QOU.Eightfold.ButruilleNK.Twistor
