import QOU.Transcendental.QCalculus.PhiBProdHrRatio.AnalyticAtOfStripGrowth

/-!
# The normal-form identity `hr_ratio` for `phiBProd` (G5 specialization)

Discharges the `hr_ratio` input of `PhiBProdUniquenessFinal.phiBProd_uniqueUpToScalar_of_stripGrowth`
for a physical (normal-form) second solution: where `phiBProd b z ≠ 0`,
`toMeromorphicNFOn (Φ₁ / phiBProd b) univ z = Φ₁ z / phiBProd b z`.

The identity holds because the ratio is **analytic** at such `z`:
* `phiBProd` is analytic where it is nonzero (`phiBProd = num/den`, both entire, and
  `phiBProd z ≠ 0 ⇒ den z ≠ 0`) — `phiBProd_analyticAt_of_ne_zero`.
* `Φ₁` is analytic there: strip-growth comparability `‖Φ₁ w‖ ≤ C‖phiBProd w‖` plus `phiBProd`
  bounded near `z` gives a punctured-neighborhood bound, so `meromorphicOrderAt Φ₁ z ≥ 0`
  (`meromorphicOrderAt_nonneg_of_bounded_punctured`, G5 crux), which for a normal-form `Φ₁`
  means analytic (`MeromorphicNFAt.meromorphicOrderAt_nonneg_iff_analyticAt`).

An analytic function is in meromorphic normal form, so `toMeromorphicNFOn (Φ₁/phiBProd) univ z`
equals `(Φ₁/phiBProd) z` (`toMeromorphicNFOn_eq_toMeromorphicNFAt` + `toMeromorphicNFAt_eq_self`).

The honest regularity hypothesis on the second solution is `MeromorphicNFOn Φ₁ univ` — the
physical `Φ_b` is a genuine meromorphic function in normal form; the shift equations alone do
not impose it.

Verified `lean`-direct against the Mathlib `Meromorphic.NormalForm` cone + merged `phiBProd`.
Sorry-free.

-- Ref: [leitner2026] docs/audits/2026-07-26-faddeev-keystone-7xvy-canonical-arc.md

The earlier steps of this file are a chain of modules under `PhiBProdHrRatio/`, one
archimedean step each (issue #12834).

Archimedean step: T3 hr_ratio_phiBProd
-/
open Complex Filter Topology Set
open QOU.MathlibExt.PhiBProd
open QOU.QBeta.PhiBProdProductConvergence
open MeromorphicPuncturedBounded

namespace QOU.QBeta.PhiBProdHrRatio

/-- **`hr_ratio` for `phiBProd`.** For a normal-form strip-growth second solution `Φ₁`: where
`phiBProd b z ≠ 0`, the meromorphic normal form of `Φ₁/phiBProd` agrees with the pointwise
ratio. This discharges the `hr_ratio` input of the G5 specialization. -/
theorem hr_ratio_phiBProd (b z : ℂ) (hβ : 0 < (b ^ 2).im) {Φ₁ : ℂ → ℂ}
    [FaddeevPhiStripGrowth b Φ₁] (hΦ₁NF : MeromorphicNFOn Φ₁ Set.univ)
    (hz : phiBProd b z ≠ 0) :
    toMeromorphicNFOn (Φ₁ / phiBProd b) Set.univ z = Φ₁ z / phiBProd b z := by
  have hphi_ana : AnalyticAt ℂ (phiBProd b) z := phiBProd_analyticAt_of_ne_zero b z hβ hz
  have hΦ₁_ana : AnalyticAt ℂ Φ₁ z := analyticAt_of_stripGrowth b z hβ hΦ₁NF hz
  have hratio_ana : AnalyticAt ℂ (Φ₁ / phiBProd b) z := hΦ₁_ana.div hphi_ana hz
  have hmer : MeromorphicOn (Φ₁ / phiBProd b) Set.univ :=
    hΦ₁NF.meromorphicOn.div (phiBProd_meromorphicOn b hβ)
  rw [toMeromorphicNFOn_eq_toMeromorphicNFAt hmer (mem_univ z),
    toMeromorphicNFAt_eq_self.mpr hratio_ana.meromorphicNFAt]
  rfl

end QOU.QBeta.PhiBProdHrRatio
