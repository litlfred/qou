import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.J₀Apply

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 10 of 16: `nJ₀_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.nJ₀_apply`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

/-- The covariant derivative of the almost complex structure. -/
noncomputable def nJ₀ (t : ℝ) : E6 →L[ℝ] E6 →L[ℝ] E6 :=
  toBi (LinearMap.mk₂ ℝ (fun v w => blocks.symm (nab t crossProduct (blocks v) (blocks w)))
    (fun _ _ _ => by
      refine Eq.trans (congrArg blocks.symm ?_) (map_add blocks.symm _ _)
      refine Prod.ext ?_ ?_ <;>
        simp only [nab, map_add, Prod.fst_add, Prod.snd_add, LinearMap.add_apply] <;> module)
    (fun _ _ _ => by
      refine Eq.trans (congrArg blocks.symm ?_) (map_smul blocks.symm _ _)
      refine Prod.ext ?_ ?_ <;>
        simp only [nab, map_smul, Prod.smul_fst, Prod.smul_snd, LinearMap.smul_apply] <;> module)
    (fun _ _ _ => by
      refine Eq.trans (congrArg blocks.symm ?_) (map_add blocks.symm _ _)
      refine Prod.ext ?_ ?_ <;> simp only [nab, map_add, Prod.fst_add, Prod.snd_add] <;> module)
    (fun _ _ _ => by
      refine Eq.trans (congrArg blocks.symm ?_) (map_smul blocks.symm _ _)
      refine Prod.ext ?_ ?_ <;> simp only [nab, map_smul, Prod.smul_fst, Prod.smul_snd] <;>
        module))

theorem nJ₀_apply (t : ℝ) (v w : E6) :
    nJ₀ t v w = blocks.symm (nab t crossProduct (blocks v) (blocks w)) := rfl

end QOU.Eightfold.ButruilleNK.SU2
