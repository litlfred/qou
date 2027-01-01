import QOU.Transcendental.MathlibExt.PowerStateIntegral.SeriesDefs
import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerJet
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowerLocatedCut

/-!
# The series of residues are located cuts

One step of `PowerStateIntegral.lean`.

The series `resSer` and its first Taylor coefficients at `z = 1` converge with the rate `2⁻ᴺ`.

Archimedean step: T3 series_convergesTo
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.Core.CutLimit in
/-- The series `resSer` for `z` near `1`, and its Taylor coefficients `jetZero`, `jetOne`, `jetTwo`, are pairs of
located cuts, with the rate `2⁻ᴺ`. -/
theorem series_convergesTo {a : ℕ} (ha : a ≠ 0) {q : ℂ} (hq : ‖q‖ < 1) :
    (∃ r > 0, ∀ X, ∀ z ∈ Metric.ball (1 : ℂ) r,
      ConvergesTo (fun N => (∑ m ∈ Finset.range N, X ^ m * resCoef a q z m).re) (resSer a q X z).re ∧
        ConvergesTo (fun N => (∑ m ∈ Finset.range N, X ^ m * resCoef a q z m).im) (resSer a q X z).im) ∧
    ∀ X,
      (ConvergesTo (fun N => (∑ m ∈ Finset.range N, X ^ m * resCoef a q 1 m).re) (jetZero a q X).re ∧
        ConvergesTo (fun N => (∑ m ∈ Finset.range N, X ^ m * resCoef a q 1 m).im) (jetZero a q X).im) ∧
      (ConvergesTo (fun N => (∑ m ∈ Finset.range N, X ^ m * (resCoef a q 1 m * resLog a q m)).re) (jetOne a q X).re ∧
        ConvergesTo (fun N => (∑ m ∈ Finset.range N, X ^ m * (resCoef a q 1 m * resLog a q m)).im)
          (jetOne a q X).im) ∧
      (ConvergesTo (fun N => (∑ m ∈ Finset.range N,
          X ^ m * (resCoef a q 1 m * ((resLog a q m ^ 2 + 3 * lamTwo q m) / 2))).re) (jetTwo a q X).re ∧
        ConvergesTo (fun N => (∑ m ∈ Finset.range N,
          X ^ m * (resCoef a q 1 m * ((resLog a q m ^ 2 + 3 * lamTwo q m) / 2))).im) (jetTwo a q X).im) := by
  constructor
  · obtain ⟨r, r0, -, maj⟩ := resSer_majorant ha hq
    refine ⟨r, r0, fun X z hz => ?_⟩
    obtain ⟨u, hu, hb⟩ := maj ‖2 * X‖
    exact convergesTo_power hu (hb q (2 * X) z le_rfl le_rfl hz)
  · intro X
    obtain ⟨u, hu, hb⟩ := resSer_jet ha hq ‖2 * X‖
    obtain ⟨-, -, -, -, h⟩ := hb q (2 * X) le_rfl le_rfl
    exact ⟨convergesTo_power hu fun m => (h m).1, convergesTo_power hu fun m => (h m).2.1,
      convergesTo_power hu fun m => (h m).2.2⟩

end Complex.Faddeev
