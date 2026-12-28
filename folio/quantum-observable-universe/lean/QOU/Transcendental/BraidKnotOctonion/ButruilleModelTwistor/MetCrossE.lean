import QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor.ToCCrossE

/-!
# The homogeneous nearly Kähler manifold `ℂP³ = Sp(2)/U(1)Sp(1)`, step 4 of 10: `met_crossE`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.met_crossE`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  re_factor re_self sq_unit)

variable (T : Par)

/-- `crossE` is the covariant derivative of the almost complex structure. -/
theorem met_crossE (X v w : E6) : metE par₀ 0 (crossE X v) w = kosz par₀ X v w := by
  rw [kosz_eq par₀ par₀_factor.1 par₀_factor.2, met_zero, toC_crossE]
  simp only [cubT, crossC, par₀]
  generalize toC X = X
  generalize toC v = v
  generalize toC w = w
  simp only [← starRingEnd_apply]
  simp
  ring

end QOU.Eightfold.ButruilleNK.Twistor
