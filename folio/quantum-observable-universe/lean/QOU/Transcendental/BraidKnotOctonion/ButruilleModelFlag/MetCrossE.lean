import QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag.ToCCrossE

/-!
# The homogeneous nearly Kähler manifold `SU(3)/U(1)²`, step 2 of 9: `met_crossE`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.met_crossE`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

/-- `crossE` is the covariant derivative of the almost complex structure. -/
theorem met_crossE (X v w : E6) : metE par₀ 0 (crossE X v) w = kosz par₀ X v w := by
  rw [kosz_eq par₀ par₀_factor.1 par₀_factor.2.1 par₀_factor.2.2, met_zero, toC_crossE]
  simp only [cubE, crossC, par₀]
  generalize toC X = X
  generalize toC v = v
  generalize toC w = w
  simp only [← starRingEnd_apply]
  simp
  ring

end QOU.Eightfold.ButruilleNK.Flag
