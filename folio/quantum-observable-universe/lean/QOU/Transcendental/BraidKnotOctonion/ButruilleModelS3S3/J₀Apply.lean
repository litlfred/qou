import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.G₀Apply

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 9 of 16: `J₀_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.J₀_apply`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

/-- The invariant almost complex structure. -/
noncomputable def J₀ (t : ℝ) : E6 →L[ℝ] E6 :=
  LinearMap.toContinuousLinearMap
    { toFun := fun v => blocks.symm (cpx t (blocks v))
      map_add' := fun v w => by
        refine Eq.trans (congrArg blocks.symm ?_) (map_add blocks.symm _ _)
        refine Prod.ext ?_ ?_ <;> simp only [cpx, map_add, Prod.fst_add, Prod.snd_add] <;> module
      map_smul' := fun a v => by
        refine Eq.trans (congrArg blocks.symm ?_) (map_smul blocks.symm _ _)
        refine Prod.ext ?_ ?_ <;>
          simp only [cpx, map_smul, Prod.smul_fst, Prod.smul_snd, RingHom.id_apply] <;> module }

theorem J₀_apply (t : ℝ) (v : E6) : J₀ t v = blocks.symm (cpx t (blocks v)) := rfl

end QOU.Eightfold.ButruilleNK.SU2
