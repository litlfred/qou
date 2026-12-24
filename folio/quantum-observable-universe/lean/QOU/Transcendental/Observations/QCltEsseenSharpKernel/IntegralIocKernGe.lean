import QOU.Transcendental.Observations.QCltEsseenSharpKernel.IntegralIoiKernLe

/-!
# `QCltEsseenSharpKernel`, step 13 of 13: `integral_Ioc_kern_ge`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpKernel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_Ioc_kern_ge
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform
variable {T : ℝ}

/-- **Mass of the kernel near `0`**: `∫_{(−h, h]} kern T ≥ 1 − 4/(πTh)`. -/
theorem integral_Ioc_kern_ge (hT : 0 < T) {h : ℝ} (hh : 0 < h) :
    1 - 4 / (π * T * h) ≤ ∫ y in Ioc (-h) h, kern T y := by
  have hi := integrable_kern hT
  have hsplit := integral_add_compl (measurableSet_Ioc (a := -h) (b := h)) hi
  rw [integral_kern hT] at hsplit
  have hc : (Ioc (-h) h)ᶜ = Iic (-h) ∪ Ioi h := by
    ext y; simp only [mem_compl_iff, mem_Ioc, not_and_or, not_lt, not_le, mem_union, mem_Iic,
      mem_Ioi]
  have hdis : Disjoint (Iic (-h)) (Ioi h) :=
    Set.disjoint_left.2 fun y h1 h2 => by simp only [mem_Iic, mem_Ioi] at h1 h2; linarith
  rw [hc, setIntegral_union hdis measurableSet_Ioi hi.integrableOn hi.integrableOn] at hsplit
  have hneg : ∫ y in Iic (-h), kern T y = ∫ y in Ioi h, kern T y := by
    rw [← integral_comp_neg_Ioi]; simp only [kern_neg]
  have := integral_Ioi_kern_le hT hh
  have e : 4 / (π * T * h) = 2 * (2 / (π * T * h)) := by ring
  linarith

end QOU.Observations.QCltEsseenSharpKernel
