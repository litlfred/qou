import QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag.MetCrossE

/-!
# The homogeneous nearly Kähler manifold `SU(3)/U(1)²`, step 3 of 9: `stabiliser`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.stabiliser`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

/-- **The invariant strict nearly Kähler tensors of the flag manifold.** -/
noncomputable def tensorsNK : NearlyKahlerTensors charted where
  toInvariantTensors := tensors par₀ good_par₀
  nJ := crossE
  hnJ := met_crossE
  nearly X := toC_inj (by
    rw [toC_crossE, toC_zero]
    refine funext3 ?_ ?_ ?_ <;> simp [crossC])
  anti X v := toC_inj (by
    change toC (crossE X (cpxE par₀ 0 v)) = toC (-(cpxE par₀ 0 (crossE X v)))
    rw [toC_neg, toC_crossE, cpx_zero, cpx_zero, toC_crossE]
    refine funext3 ?_ ?_ ?_ <;> simp [crossC, par₀] <;> ring)
  strict h := by
    have h1 : toC (crossE (ofC ![0, 1, 0]) (ofC ![0, 0, 1])) 0 = 0 := by
      rw [h]; exact congrFun toC_zero 0
    rw [toC_crossE, toC_ofC, toC_ofC] at h1
    simp [crossC] at h1

theorem stabiliser (g : SU 3) : g • charted.o = charted.o ↔ g ∈ torusSU3 := by
  change ((g * 1 : SU 3) : FlagM) = ((1 : SU 3) : FlagM) ↔ _
  rw [mul_one, eq_comm, QuotientGroup.eq, inv_one, one_mul]

end QOU.Eightfold.ButruilleNK.Flag
