import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.FderivCpx

/-!
# The homogeneous nearly Kähler manifold `S⁶`

The group `G₂` acts on the unit sphere of `ℝ⁷`. This file proves that the round metric and the
almost complex structure `v ↦ x × v` at the point `x` are an invariant strict nearly Kähler
structure (`modelS6`). The sphere is connected and Hausdorff, the action is transitive, and the
stabiliser of `e₁` is `SU(3)`.

The chart at `e₁` is the central projection `(t, v) ↦ v / t` of the open half sphere. In it each
linear map acts by a projective map. With `q = (1, u)` the tensors at `u` are

  `g(v, w) = (v·w) / |q|² − (u·v) (u·w) / |q|⁴`, `J v = d(q × (0, v)) / |q|`,

where `d` is the differential of the central projection at `q`. The metric is even in `u`, so its
first derivative at `0` is `0`, and the derivative of `J` at `0` is `(X, v) ↦ (0, X) × (0, v)`
without its first component. It is skew in `X` and `v`, which is the nearly Kähler condition.

This is the second of the four models in Theorem 1 of Butruille. `ButruilleUniqueS6` proves that
the invariant structure is unique up to homothety.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.exists_modelS6`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

/-- The invariant strict nearly Kähler tensors of `S⁶`. -/
noncomputable def tensors : NearlyKahlerTensors charted where
  g := metE
  J := cpxE
  symm v w := by rw [met_zero, met_zero, dt_apply, dt_apply, dotProduct_comm]
  pos v hv := by
    rw [met_zero]
    exact dot7_self_pos fun h => hv (by rw [← tl_ins v, h, map_zero])
  sq v := by rw [cpx_zero, cpx_zero, J₀_sq]
  orth v w := by
    rw [met_zero, met_zero, cpx_zero, cpx_zero, dt_apply, ins_J₀, ins_J₀, cross7_dot_cross7,
      e1_dot_e1, e1_dot, ins_zero, dt_apply]
    ring
  g_move h u _ hu v w := by rw [move_mv]; exact met_mv h ((mem_source h u).mp hu) v w
  J_move h u _ hu v := by rw [move_mv]; exact cpx_mv h ((mem_source h u).mp hu) v
  g_smooth := contDiff_met.contDiffAt
  J_smooth := contDiff_cpx.contDiffAt
  nJ := crossE
  hnJ X v w := by rw [fderiv_met, fderiv_cpx]; simp
  nearly X := by rw [cr_apply, cross7_self, map_zero]
  anti X v := by
    have h := cross7_polar (ins X) e1 (ins v)
    rw [e1_dot, ins_zero, dotProduct_comm (ins X) e1, e1_dot, ins_zero] at h
    rw [cpx_zero, cpx_zero, cr_apply, ins_J₀, h, J₀_apply, cr_apply, ins_tl]
    simp [tl_e1, cross7_self]
  strict h := by
    have h1 : crossE (tl (Pi.single 1 1)) (tl (Pi.single 3 1)) 4 = 0 := by rw [h]; rfl
    rw [cr_apply, tl_apply, ins_tl, ins_tl] at h1
    simp [cross7_5, e1] at h1

/-- **The model `S⁶`**: `G₂` acts transitively by automorphisms on the unit sphere of `ℝ⁷`, with
stabiliser `SU(3)`. -/
noncomputable def modelS6 : HomogeneousModel G2 SU3inG2 :=
  tensors.model SU3inG2 fun g => Subtype.ext_iff.trans (G2.lin_e1 g)

/-- `S⁶` is a homogeneous strict nearly Kähler 6-manifold of `G₂`, with stabiliser `SU(3)`. -/
theorem exists_modelS6 : ∃ P : HomogeneousModel G2 SU3inG2, Nonempty (P.X.M ≃ₜ Sphere) :=
  ⟨modelS6, ⟨Homeomorph.refl Sphere⟩⟩

end QOU.Eightfold.ButruilleNK.S6
