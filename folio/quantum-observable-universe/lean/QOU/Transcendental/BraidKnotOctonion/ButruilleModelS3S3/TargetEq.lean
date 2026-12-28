import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.OneMem

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 5 of 16: `target_eq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.target_eq`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

/-- `SU(2) × SU(2)` acting on itself by left multiplication. -/
noncomputable def charted : ChartedAction SS SS where
  cont g := continuous_const.mul continuous_id
  φ := pairChart
  o := 1
  mem := ⟨one_mem, one_mem⟩
  zero := by
    rw [pairChart_apply, Prod.fst_one, Prod.snd_one, gnomonic_one]
    exact map_zero blocks.symm
  s x := x
  hs x := mul_one x
  smooth g := by
    refine blocks.symm.contDiff.comp_contDiffOn (ContDiffOn.prodMk
      (((contDiffOn_mul g.1).comp (contDiff_fst.comp blocks.contDiff).contDiffOn ?_))
      (((contDiffOn_mul g.2).comp (contDiff_snd.comp blocks.contDiff).contDiffOn ?_)))
    · rintro u ⟨-, h⟩; exact h.1
    · rintro u ⟨-, h⟩; exact h.2

theorem target_eq : charted.φ.target = Set.univ := by
  change (Set.univ ×ˢ Set.univ : Set (V3 × V3)).preimage _ = _
  rw [Set.univ_prod_univ, Set.preimage_univ]

end QOU.Eightfold.ButruilleNK.SU2
