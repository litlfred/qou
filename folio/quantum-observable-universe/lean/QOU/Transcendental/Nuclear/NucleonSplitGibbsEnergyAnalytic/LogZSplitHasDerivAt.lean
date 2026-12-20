import QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic

/-!
# `NucleonSplitGibbsEnergyAnalytic`, step 2 of 10: `logZ_split_hasDerivAt`

Split from `QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logZ_split_hasDerivAt
-/

namespace QOU.QBeta.NucleonSplitGibbsEnergy

open Real

/-- **Its derivative is `−2/q`, whatever `s` is** (positive on a neighbourhood of `q`). -/
theorem logZ_split_hasDerivAt (s : ℝ → ℝ) (q : ℝ) (hq : 0 < q)
    (hs : ∀ᶠ x in nhds q, 0 < s x) :
    HasDerivAt (fun x => logZn s x - logZp s x) (-2 / q) q := by
  have hpos : ∀ᶠ x in nhds q, 0 < x := lt_mem_nhds hq
  have heq : (fun x => logZn s x - logZp s x) =ᶠ[nhds q] fun x => -2 * Real.log x := by
    filter_upwards [hs, hpos] with x hsx hx
    exact logZ_split s x hx hsx
  have hd : HasDerivAt (fun x => -2 * Real.log x) (-2 * q⁻¹) q :=
    (Real.hasDerivAt_log hq.ne').const_mul (-2)
  have : (-2 : ℝ) * q⁻¹ = -2 / q := by ring
  rw [this] at hd
  exact hd.congr_of_eventuallyEq heq

end QOU.QBeta.NucleonSplitGibbsEnergy
