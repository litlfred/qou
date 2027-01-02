import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.ContDiffMet

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 13 of 36: `contDiff_cpx`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.contDiff_cpx`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

theorem contDiff_cpx : ContDiff ℝ ∞ cpxE :=
  contDiff_fac.smul ((contDiff_const.add crossE.contDiff).sub (omE.contDiff.smulRight contDiff_id))

end QOU.Eightfold.ButruilleNK.S6
