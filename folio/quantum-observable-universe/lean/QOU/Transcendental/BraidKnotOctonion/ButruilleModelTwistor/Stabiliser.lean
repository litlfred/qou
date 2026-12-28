import QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor.MetCrossE

/-!
# The homogeneous nearly Kähler manifold `ℂP³ = Sp(2)/U(1)Sp(1)`, step 5 of 10: `stabiliser`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.stabiliser`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  re_factor re_self sq_unit)

variable (T : Par)

/-- **The invariant strict nearly Kähler tensors of the twistor space.** -/
noncomputable def tensorsNK : NearlyKahlerTensors charted where
  toInvariantTensors := tensors par₀ good_par₀
  nJ := crossE
  hnJ := met_crossE
  nearly X := toC_inj (by
    rw [toC_crossE, toC_zero]
    refine funext3 ?_ ?_ ?_ <;> simp [crossC]; ring)
  anti X v := toC_inj (by
    change toC (crossE X (cpxE par₀ 0 v)) = toC (-(cpxE par₀ 0 (crossE X v)))
    rw [toC_neg, toC_crossE, cpx_zero, cpx_zero, toC_crossE]
    refine funext3 ?_ ?_ ?_ <;> simp [crossC, par₀] <;> ring)
  strict h := by
    have h1 : toC (crossE (ofC ![0, 1, 0]) (ofC ![0, 0, 1])) 0 = 0 := by
      rw [h]; exact congrFun toC_zero 0
    rw [toC_crossE, toC_ofC, toC_ofC] at h1
    simp [crossC] at h1

theorem stabiliser (g : Sp2) : g • charted.o = charted.o ↔ g ∈ U1Sp1 := by
  change point (g * 1) = point 1 ↔ _
  rw [mul_one, eq_comm, point_eq, inv_one, one_mul]

end QOU.Eightfold.ButruilleNK.Twistor
