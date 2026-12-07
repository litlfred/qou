import QOU.Transcendental.QCalculus.PhiBProdHrRatio.PhiBProdAnalyticAtOfNeZero

/-!
# `PhiBProdHrRatio`, step 2 of 3: `analyticAt_of_stripGrowth`

Split from `QOU.Transcendental.QCalculus.PhiBProdHrRatio` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdHrRatio.lean`.

Archimedean step: T3 analyticAt_of_stripGrowth
-/

open Complex Filter Topology Set
open QOU.MathlibExt.PhiBProd
open QOU.QBeta.PhiBProdProductConvergence
open MeromorphicPuncturedBounded
namespace QOU.QBeta.PhiBProdHrRatio

/-- **A strip-growth second solution is analytic where `phiBProd` is nonzero** (given it is in
normal form). Comparability bounds `‖Φ₁‖` by `C‖phiBProd‖`; `phiBProd` is continuous and
nonzero at `z`, so `Φ₁` is bounded on a punctured neighborhood, giving order ≥ 0, i.e.
analytic. -/
theorem analyticAt_of_stripGrowth (b z : ℂ) (hβ : 0 < (b ^ 2).im) {Φ₁ : ℂ → ℂ}
    [FaddeevPhiStripGrowth b Φ₁] (hΦ₁NF : MeromorphicNFOn Φ₁ Set.univ)
    (hz : phiBProd b z ≠ 0) : AnalyticAt ℂ Φ₁ z := by
  obtain ⟨C, _hC, hcomp⟩ := (inferInstance : FaddeevPhiStripGrowth b Φ₁).comparable
  have hphi_ana : AnalyticAt ℂ (phiBProd b) z := phiBProd_analyticAt_of_ne_zero b z hβ hz
  -- `‖phiBProd ·‖` continuous at z, so eventually ≤ ‖phiBProd z‖ + 1
  have hbound_phi : ∀ᶠ w in 𝓝 z, ‖phiBProd b w‖ ≤ ‖phiBProd b z‖ + 1 :=
    (hphi_ana.continuousAt.norm).eventually_le_const (by linarith)
  -- punctured-neighborhood bound on ‖Φ₁‖
  have hpunc : ∀ᶠ w in 𝓝[≠] z, ‖Φ₁ w‖ ≤ C * (‖phiBProd b z‖ + 1) := by
    filter_upwards [hbound_phi.filter_mono nhdsWithin_le_nhds] with w hw
    calc ‖Φ₁ w‖ ≤ C * ‖phiBProd b w‖ := (hcomp w).1
      _ ≤ C * (‖phiBProd b z‖ + 1) :=
          mul_le_mul_of_nonneg_left hw _hC.le
  have hord : 0 ≤ meromorphicOrderAt Φ₁ z :=
    meromorphicOrderAt_nonneg_of_bounded_punctured hpunc
  exact (hΦ₁NF (mem_univ z)).meromorphicOrderAt_nonneg_iff_analyticAt.1 hord

end QOU.QBeta.PhiBProdHrRatio
