import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.CDInv

/-!
# `BlochWignerFiveTermInstance`, step 12 of 24: `hasFDerivAt_blochD`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T3 hasFDerivAt_blochD
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

theorem hasFDerivAt_blochD {z : ℂ} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    HasFDerivAt blochD (DLin z) z := by
  by_cases hc : z ∈ notCut
  · have hev : blochD =ᶠ[nhds z] DNZ := by
      filter_upwards [isOpen_notCut.mem_nhds hc] with w hw
      have : ¬ (w.im = 0 ∧ 1 < w.re) := by
        rintro ⟨h1, h2⟩
        rcases hw with h | h
        · exact h h1
        · linarith
      simp [blochD, this]
    exact (hasFDerivAt_DNZ hc hz0).congr_of_eventuallyEq hev
  · have him : z.im = 0 := by
      by_contra h; exact hc (Or.inl h)
    have hre1 : 1 ≤ z.re := by
      by_contra h; exact hc (Or.inr (lt_of_not_ge h))
    have hre : 1 < z.re := by
      rcases lt_or_eq_of_le hre1 with h | h
      · exact h
      · exfalso; apply hz1; apply Complex.ext <;> simp [him, ← h]
    have hev : blochD =ᶠ[nhds z] fun w => -DNZ w⁻¹ := by
      have hopen : IsOpen {w : ℂ | 1 < w.re} := isOpen_lt continuous_const Complex.continuous_re
      filter_upwards [hopen.mem_nhds hre] with w hw
      by_cases hwi : w.im = 0
      · simp [blochD, hwi, show 1 < w.re from hw]
      · have hnot : ¬ (w.im = 0 ∧ 1 < w.re) := fun h => hwi h.1
        simp only [blochD, hnot, if_false]
        rw [DNZ_inv hwi]; ring
    have hinvc : z⁻¹ ∈ notCut := by
      right
      rw [Complex.inv_re]
      have hns : Complex.normSq z = z.re ^ 2 := by simp [Complex.normSq_apply, him]; ring
      rw [hns, div_lt_one (by positivity)]
      nlinarith
    have hD := hasFDerivAt_DNZ hinvc (inv_ne_zero hz0)
    have hcomp := hasFDerivAt_comp_of_hasDerivAt (g := fun w : ℂ => w⁻¹) hD (hasDerivAt_inv hz0)
    have hneg := hcomp.neg
    refine HasFDerivAt.congr_of_eventuallyEq ?_ hev
    convert hneg using 1
    ext v
    simp only [DLin_apply, ContinuousLinearMap.neg_apply, ContinuousLinearMap.coe_comp',
      Function.comp_apply, ContinuousLinearMap.mul_apply', Complex.imCLM_apply]
    rw [cD_inv hz0 hz1]
    simp

end QOU.Archimedean.FiveTermProof
