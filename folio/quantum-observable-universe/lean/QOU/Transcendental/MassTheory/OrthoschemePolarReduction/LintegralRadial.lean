import QOU.Transcendental.MassTheory.OrthoschemePolarReduction.MemOrthoBasePolar

/-!
# `OrthoschemePolarReduction`, step 6 of 9: `lintegral_radial`

Split from `QOU.Transcendental.MassTheory.OrthoschemePolarReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemePolarReduction.lean`.

Archimedean step: T3 lintegral_radial
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The radial mass of one polar ray**, in `ℝ≥0∞`. -/
theorem lintegral_radial {R r₀ : ℝ} (hR : 0 < R) (h0 : 0 ≤ r₀) (hlt : r₀ < R) :
    ∫⁻ r in Set.Ioo 0 r₀, ENNReal.ofReal (r / (2 * (R ^ 2 - r ^ 2)))
      = ENNReal.ofReal (-(1/4 : ℝ) * Real.log ((R ^ 2 - r₀ ^ 2) / R ^ 2)) := by
  have hint : IntegrableOn (fun r : ℝ => r / (2 * (R ^ 2 - r ^ 2))) (Set.Ioo 0 r₀) volume :=
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le h0).mp
      (intervalIntegrable_radial hR h0 hlt)).mono_set Set.Ioo_subset_Ioc_self
  have hnn : (0 : ℝ → ℝ) ≤ᵐ[volume.restrict (Set.Ioo 0 r₀)]
      fun r : ℝ => r / (2 * (R ^ 2 - r ^ 2)) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with r hr
    have hpos : 0 < R ^ 2 - r ^ 2 := by nlinarith [hr.1, hr.2]
    exact div_nonneg hr.1.le (by linarith)
  rw [← ofReal_integral_eq_lintegral_ofReal hint hnn, ← integral_Ioc_eq_integral_Ioo,
    ← intervalIntegral.integral_of_le h0, integral_radial hR h0 hlt]

/-! ### 4. H4-3 — the polar reduction

The change of variables itself.  Everything above is input; this is the theorem
that joins H4-2's two-dimensional base integral to H4-4's one-dimensional one. -/

end QOU.Archimedean.HyperbolicVolume
