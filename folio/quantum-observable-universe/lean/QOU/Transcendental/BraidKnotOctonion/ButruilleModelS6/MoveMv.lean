import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.ContDiffAtMv

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 28 of 36: `move_mv`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.move_mv`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

/-- The action of `G₂` on the sphere, with the central projection as chart. -/
noncomputable def charted : ChartedAction G2 Sphere where
  cont g := Continuous.subtype_mk
    ((LinearMap.toContinuousLinearMap (G2.lin g)).continuous.comp continuous_subtype_val) _
  φ := chart
  o := pt
  mem := by change 0 < e1 0; simp [e1]
  zero := by change proj e1 = 0; rw [proj, tl_e1, smul_zero]
  s x := (exists_smul x).choose
  hs x := (exists_smul x).choose_spec
  smooth g := fun u hu => by
    have h := (contDiffAt_mv g u ((mem_source g u).mp hu.2).ne').contDiffWithinAt
      (s := chart.target ∩ {u | g • chart.symm u ∈ chart.source})
    exact h.congr (fun v _ => move_eq g v) (move_eq g u)

theorem move_mv (g : G2) : charted.move g = mv g := funext (move_eq g)

end QOU.Eightfold.ButruilleNK.S6
