import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.LineMoveC

/-!
# The invariant tensors of the flag manifold

The flag manifold is connected: it is the union of the translates of the big cell, and each of them
meets the big cell.

At each point `u` of the chart, the tangent space `ℂ³` is the orthogonal sum of three complex lines,
with the coordinates `saL u`, `beL u`, `tcL u`. For parameters `T`, `metE T` is the metric with the
weights `x`, `y`, `z` on the three lines, and `cpxE T` is the endomorphism with the factors `p`,
`q`, `r`. `toC_fderiv_move` gives the differential of the action of `SU(3)`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.toC_fderiv_move`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

variable (g : SU 3) {u : E6}

/-- **The differential of the action.** -/
theorem toC_fderiv_move (h0 : den0 g u ≠ 0) (h2 : den2 g u ≠ 0) (v : E6) :
    toC (fderiv ℝ (charted.move g) u v) =
      dact (lin g) (lin' g) (den0 g u)⁻¹ (den2 g u)⁻¹ (toC u) (toC v) := by
  have e : u + (0 : ℝ) • v = u := by rw [zero_smul, add_zero]
  have h1 : HasFDerivAt (moveC g) (fderiv ℝ (moveC g) u) (u + (0 : ℝ) • v) := by
    rw [e]
    exact ((contDiffAt_moveC g u h0 h2).differentiableAt (by simp)).hasFDerivAt
  have h : HasDerivAt (fun t : ℝ => u + t • v) v 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add u
  have h6 : HasDerivAt (fun t : ℝ => moveC g (u + t • v)) (fderiv ℝ (moveC g) u v) 0 :=
    HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => u + t • v) (0 : ℝ) h1 h
  have h3 := h6.unique (hasDerivAt_pi.mpr (line_moveC g h0 h2 v))
  have h4 : charted.move g = fun u => ofCL (moveC g u) := funext (move_eq g)
  have h5 := (ofCL.hasFDerivAt.comp u (e ▸ h1)).fderiv
  rw [h4]
  refine (congrArg (fun L : E6 →L[ℝ] E6 => toC (L v)) h5).trans ?_
  change toC (ofC (fderiv ℝ (moveC g) u v)) = _
  rw [toC_ofC, h3]

end QOU.Eightfold.ButruilleNK.Flag
