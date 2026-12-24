import QOU.Transcendental.QCalculus.PhiBProd.FaddeevPhiPhiBProdSubstrate

/-!
# `PhiBProd`, step 20 of 22: `instPhiBProd`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T1 instPhiBProd
-/

namespace QOU.QBeta

/-- **Strip-growth characterization class specialized to `phiBProd b`**
(reducible specialization of `QOU.QBeta.StripGrowthComparable`). -/
abbrev FaddeevPhiStripGrowth (b : ℂ) (Φ : ℂ → ℂ) : Prop :=
  StripGrowthComparable (QOU.MathlibExt.PhiBProd.phiBProd b) Φ

/-- **`phiBProd b` is a `FaddeevPhiStripGrowth` instance (`C = 1`).** -/
theorem instPhiBProd (b : ℂ) :
    FaddeevPhiStripGrowth b (QOU.MathlibExt.PhiBProd.phiBProd b) :=
  instStripGrowthComparableSelf (QOU.MathlibExt.PhiBProd.phiBProd b)

end QOU.QBeta
