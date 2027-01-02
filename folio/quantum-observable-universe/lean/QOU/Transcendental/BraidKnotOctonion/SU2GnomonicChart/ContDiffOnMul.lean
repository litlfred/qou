import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.DotLApply

/-!
# The gnomonic chart of `S³ = SU(2)`, step 15 of 19: `contDiffOn_mul`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.contDiffOn_mul`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

theorem contDiffOn_mul (p : SU 2) : ContDiffOn ℝ ∞ (fun u => gnomonic (p * gnomonic.symm u))
    {u | p * gnomonic.symm u ∈ gnomonic.source} := by
  have h : ContDiffOn ℝ ∞ (fun u => (re p - dotL (im p) u)⁻¹ •
      (re p • u + im p + crossL (im p) u)) {u | p * gnomonic.symm u ∈ gnomonic.source} :=
    ((contDiff_const.sub (dotL (im p)).contDiff).contDiffOn.inv fun u hu =>
      ne_of_gt ((mem_domain p u).1 hu)).smul
      (((contDiff_id.const_smul _).add contDiff_const).add (crossL (im p)).contDiff).contDiffOn
  exact h.congr fun u _ => gnomonic_mul p u

end QOU.Eightfold.ButruilleNK.SU2
