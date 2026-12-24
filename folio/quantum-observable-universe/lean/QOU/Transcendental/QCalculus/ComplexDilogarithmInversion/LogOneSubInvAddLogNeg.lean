import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ArgNonposOfMemSlitPlane

/-!
# `ComplexDilogarithmInversion`, step 3 of 11: `log_one_sub_inv_add_log_neg`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmInversion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_one_sub_inv_add_log_neg
-/

namespace QOU.MathlibExt

open Complex Filter Topology

/-- **The additive law for the two logarithms in the inversion derivative.**

`(1 − 1/w)·(−w) = 1 − w` is algebra; that the *principal* logarithms add is not.
It needs `arg (1 − 1/w) + arg (−w) ∈ (−π, π]`, and the two arguments have
strictly **opposite** signs throughout `ℂ ∖ [0,∞)` — `Im (1 − 1/w) = Im w/‖w‖²`
against `Im (−w) = −Im w` — so the sum is trapped between them.

⚠ The hypothesis is load-bearing. On `(0,1)` both arguments are `+π` and the sum
is `2π`: Route 37 G5 checks that the law **fails** there, so dropping `invDomain`
gives a false lemma rather than a harder one. -/
theorem log_one_sub_inv_add_log_neg {w : ℂ} (hw : w ∈ invDomain) :
    Complex.log (1 - w⁻¹) + Complex.log (-w) = Complex.log (1 - w) := by
  have hw0 : w ≠ 0 := ne_zero_of_mem_invDomain hw
  have hns : 0 < Complex.normSq w := Complex.normSq_pos.2 hw0
  have hs1 : 1 - w⁻¹ ∈ Complex.slitPlane := one_sub_inv_mem_slitPlane hw
  have hs2 : -w ∈ Complex.slitPlane := neg_mem_slitPlane_of_mem_invDomain hw
  have hne1 : (1 : ℂ) - w⁻¹ ≠ 0 := Complex.slitPlane_ne_zero hs1
  have hne2 : (-w : ℂ) ≠ 0 := neg_ne_zero.2 hw0
  have him1 : (1 - w⁻¹).im = w.im / Complex.normSq w := by
    simp [Complex.sub_im, Complex.inv_im, neg_div]
  have him2 : (-w).im = -w.im := by simp
  have harg : (1 - w⁻¹).arg + (-w).arg ∈ Set.Ioc (-Real.pi) Real.pi := by
    constructor
    · rcases le_total 0 w.im with h | h
      · have h1 : 0 ≤ (1 - w⁻¹).arg :=
          Complex.arg_nonneg_iff.2 (by rw [him1]; positivity)
        have h2 : -Real.pi < (-w).arg := Complex.neg_pi_lt_arg _
        linarith
      · have h1 : -Real.pi < (1 - w⁻¹).arg := Complex.neg_pi_lt_arg _
        have h2 : 0 ≤ (-w).arg := Complex.arg_nonneg_iff.2 (by rw [him2]; linarith)
        linarith
    · rcases le_total 0 w.im with h | h
      · have h1 : (1 - w⁻¹).arg ≤ Real.pi := Complex.arg_le_pi _
        have h2 : (-w).arg ≤ 0 :=
          arg_nonpos_of_mem_slitPlane hs2 (by rw [him2]; linarith)
        linarith
      · have h1 : (1 - w⁻¹).arg ≤ 0 := by
          refine arg_nonpos_of_mem_slitPlane hs1 ?_
          rw [him1]
          exact div_nonpos_of_nonpos_of_nonneg h hns.le
        have h2 : (-w).arg ≤ Real.pi := Complex.arg_le_pi _
        linarith
  have hprod : ((1 : ℂ) - w⁻¹) * (-w) = 1 - w :=
    QOU.Core.DilogArgumentMaps.one_sub_inv_mul_neg (mul_inv_cancel₀ hw0)
  rw [← Complex.log_mul hne1 hne2 harg, hprod]

end QOU.MathlibExt
