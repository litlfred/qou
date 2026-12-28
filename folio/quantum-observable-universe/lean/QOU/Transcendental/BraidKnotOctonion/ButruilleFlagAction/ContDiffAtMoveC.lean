import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.ToCLApply

/-!
# The action of `SU(3)` on the flag manifold, step 13 of 15: `contDiffAt_moveC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiffAt_moveC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiffAt_moveC (g : SU 3) (u : E6) (h0 : den0 g u ≠ 0) (h2 : den2 g u ≠ 0) :
    ContDiffAt ℝ ∞ (moveC g) u := by
  have i0 : ContDiffAt ℝ ∞ (fun u => (den0 g u)⁻¹) u := (contDiff_linP g 0).contDiffAt.inv h0
  have i2 : ContDiffAt ℝ ∞ (fun u => (den2 g u)⁻¹) u := (contDiff_linQ g 2).contDiffAt.inv h2
  refine contDiffAt_pi.mpr fun i => ?_
  fin_cases i
  · exact i0.mul (contDiff_linP g 1).contDiffAt
  · exact i0.mul (contDiff_linP g 2).contDiffAt
  · exact (i2.mul (contDiff_linQ g 1).contDiffAt).neg

end QOU.Eightfold.ButruilleNK.Flag
