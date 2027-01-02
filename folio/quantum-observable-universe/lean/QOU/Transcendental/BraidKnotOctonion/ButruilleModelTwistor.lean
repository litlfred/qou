import QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor.ExistsFactor

/-!
# The homogeneous nearly Kähler manifold `ℂP³ = Sp(2)/U(1)Sp(1)`

The invariant metric with the weights `1` and `2` and the almost complex structure with the factors
`i` and `-i` are a strict nearly Kähler structure of the twistor space (`tensorsNK`). `modelCP3` is
the homogeneous model of `Sp(2)` with stabiliser `U(1)Sp(1)` in
`QOU.Eightfold.ButruilleNK.ButruilleThm1`.

`exists_factor`, `exists_swap`: the action of the stabiliser on the tangent space `ℂ³` of the base
point.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.exists_swap`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  re_factor re_self sq_unit)

variable (T : Par)

/-- The element of the stabiliser that exchanges the two horizontal lines. -/
theorem exists_swap : ∃ g ∈ U1Sp1, ∀ w,
    fderiv ℝ (charted.move g) 0 (inC 0 w) = inC 0 w ∧
      fderiv ℝ (charted.move g) 0 (inC 1 w) = inC 2 w ∧
        fderiv ℝ (charted.move g) 0 (inC 2 w) = inC 1 (-w) := by
  have h1 : (1 : ℂ) * star 1 = 1 := by simp
  have h2 : (0 : ℂ) * star 0 + 1 * star 1 = 1 := by simp
  refine ⟨diagSp 1 0 1 h1 h2, diagSp_mem h1 h2, fun w => ⟨?_, ?_, ?_⟩⟩ <;>
  · refine toC_inj ?_
    simp only [toC_fderiv_diag, toC_inC]
    refine funext3 ?_ ?_ ?_ <;> simp

end QOU.Eightfold.ButruilleNK.Twistor
