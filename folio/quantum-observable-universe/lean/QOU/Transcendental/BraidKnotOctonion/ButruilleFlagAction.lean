import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.ToCZero

/-!
# The action of `SU(3)` on the flag manifold

The flag manifold is a Hausdorff space, because the projections to the first and to the last column
separate the flags. In the chart `chartM`, an element `g` of `SU(3)` acts by the quotients `moveC g`
of polynomials, which are smooth where the two denominators `den0 g` and `den2 g` are not zero.
`charted` is the action of `SU(3)` with this chart at the coset of the identity.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.symm_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem symm_zero : chartM.symm 0 = ((1 : SU 3) : FlagM) := by
  rw [chartM_symm, toC_zero]
  exact (QuotientGroup.eq.mpr (by rw [inv_one, one_mul]; exact cellSect_zero_mem _ _)).symm

/-- **The flag manifold with the action of `SU(3)` and the big cell.** -/
noncomputable def charted : ChartedAction (SU 3) FlagM where
  cont g := continuous_const_smul g
  φ := chartM
  o := ((1 : SU 3) : FlagM)
  mem := by rw [← symm_zero]; exact chartM.map_target (mem_target 0)
  zero := by rw [← symm_zero]; exact chartM.right_inv (mem_target 0)
  s x := Quotient.out x
  hs x := by
    change ((Quotient.out x * 1 : SU 3) : FlagM) = x
    rw [mul_one]; exact Quotient.out_eq x
  smooth g := fun u hu => by
    have h := (mem_source g u).mp hu.2
    refine ContDiffAt.contDiffWithinAt ?_
    have h1 : (fun u => chartM (g • chartM.symm u)) = fun u => ofCL (moveC g u) :=
      funext (move_eq g)
    rw [h1]
    exact ofCL.contDiff.contDiffAt.comp u (contDiffAt_moveC g u h.1 h.2)

end QOU.Eightfold.ButruilleNK.Flag
