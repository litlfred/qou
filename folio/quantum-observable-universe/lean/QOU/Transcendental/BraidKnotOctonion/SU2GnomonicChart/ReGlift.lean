import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.ContinuousDot

/-!
# The gnomonic chart of `S³ = SU(2)`, step 7 of 19: `re_glift`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.re_glift`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

/-- The inverse of the gnomonic chart. -/
noncomputable def glift (u : V3) : SU 2 :=
  mk (gfac u) (gfac u • u) (by
    rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]
    linear_combination gfac_sq u)

theorem re_glift (u : V3) : re (glift u) = gfac u := re_mk _ _ _

end QOU.Eightfold.ButruilleNK.SU2
