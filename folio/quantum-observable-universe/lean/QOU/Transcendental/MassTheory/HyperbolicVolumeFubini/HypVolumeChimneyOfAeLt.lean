import QOU.Transcendental.MassTheory.HyperbolicVolumeFubini.FibreMassEqTop

/-!
# `HyperbolicVolumeFubini`, step 8 of 9: `hypVolume_chimney_of_ae_lt`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeFubini` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicVolumeFubini.lean`.

Archimedean step: T3 hypVolume_chimney_of_ae_lt
-/

namespace QOU.Archimedean.HyperbolicVolume
open MeasureTheory Set

/-! ### H4-2 assembled

The statement H4-3 consumes: over a base inside the disk, the three-dimensional
hyperbolic volume IS Milnor's two-dimensional base integral. -/

/-- **H4-2 — the Fubini reduction, in the form H4-3 will consume.**

    Vol(chimney T R)  =  ∫∫_T  dA / (2(R² − x² − y²)).

The hypothesis is **almost-everywhere**, and that is not a technical
generalisation — it is what makes the statement applicable at all.  Milnor's
base triangle is *inscribed* in the circle, so its three VERTICES lie exactly
ON it, where `R² − x² − y² = 0` and the fibre mass is `⊤` (`fibreMass_eq_top`).
A pointwise `∀ w ∈ T` hypothesis would therefore exclude the closed triangle —
precisely the case H4-3 needs.  The vertices are a null set, so a.e. is both
sufficient and honest. -/
theorem hypVolume_chimney_of_ae_lt {T : Set (ℝ × ℝ)} (hT : MeasurableSet T) {R : ℝ}
    (hTR : ∀ᵐ w ∂(volume.restrict T), w.1 ^ 2 + w.2 ^ 2 < R ^ 2) :
    hypVolume (chimney T R)
      = ∫⁻ w in T, ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))) := by
  rw [hypVolume_chimney hT R]
  refine lintegral_congr_ae ?_
  filter_upwards [hTR] with w hw using fibreMass_eq hw

end QOU.Archimedean.HyperbolicVolume
