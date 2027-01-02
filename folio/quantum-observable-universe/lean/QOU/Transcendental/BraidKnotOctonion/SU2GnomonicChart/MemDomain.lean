import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.GnomonicMul

/-!
# The gnomonic chart of `S³ = SU(2)`, step 12 of 19: `mem_domain`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.mem_domain`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

theorem mem_domain (p : SU 2) (u : V3) :
    p * gnomonic.symm u ∈ gnomonic.source ↔ 0 < re p - dotProduct (im p) u := by
  change 0 < re (p * glift u) ↔ _
  have h : re (p * glift u) = gfac u * (re p - dotProduct (im p) u) := by
    rw [re_mul, re_glift, im_glift, dotProduct_smul, smul_eq_mul]; ring
  rw [h, mul_pos_iff_of_pos_left (gfac_pos u)]

end QOU.Eightfold.ButruilleNK.SU2
