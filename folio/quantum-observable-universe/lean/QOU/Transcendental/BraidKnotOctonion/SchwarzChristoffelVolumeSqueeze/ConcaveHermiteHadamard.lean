import Mathlib.Analysis.Convex.Deriv
import QOU.Core.ConcaveHermiteHadamardStagedCut
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol

/-!
# `SchwarzChristoffelVolumeSqueeze`, step 1 of 12: `concave_hermite_hadamard`

Split from `QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SchwarzChristoffelVolumeSqueeze.lean`.

Archimedean step: T3 concave_hermite_hadamard
-/

set_option autoImplicit false

namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze

open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

/-! ## §1. Derivative-Free Concave Hermite–Hadamard Inequality -/

/-- **Derivative-Free Concave Hermite–Hadamard Inequality (`concave_hermite_hadamard`):**
For any `g : ℝ → ℝ` concave on `[a, b]` (`a ≤ b`) and interval-integrable on `a..b`,
`(b - a) * ((g a + g b) / 2) ≤ ∫ t in a..b, g t ≤ (b - a) * g ((a + b) / 2)`. -/
theorem concave_hermite_hadamard {g : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hg : ConcaveOn ℝ (Set.Icc a b) g)
    (hint : IntervalIntegrable g volume a b) :
    (b - a) * ((g a + g b) / 2) ≤ ∫ t in a..b, g t ∧
      (∫ t in a..b, g t) ≤ (b - a) * g ((a + b) / 2) := by
  rcases eq_or_lt_of_le hab with rfl | hab_lt
  · simp
  · constructor
    · set c₀ : ℝ := (b * g a - a * g b) / (b - a)
      set c₁ : ℝ := (g b - g a) / (b - a)
      have hba : b - a ≠ 0 := sub_ne_zero.mpr hab_lt.ne'
      have hlin_int : IntervalIntegrable (fun t : ℝ => c₀ + c₁ * t) volume a b :=
        (by fun_prop : Continuous fun t : ℝ => c₀ + c₁ * t).intervalIntegrable a b
      have hpt : ∀ t ∈ Set.Icc a b, c₀ + c₁ * t ≤ g t := fun t ht => by
        have hu : 0 ≤ (b - t) / (b - a) := div_nonneg (by linarith [ht.2]) (by linarith)
        have hv : 0 ≤ (t - a) / (b - a) := div_nonneg (by linarith [ht.1]) (by linarith)
        have huv : (b - t) / (b - a) + (t - a) / (b - a) = 1 := by field_simp; ring
        have hcomb : ((b - t) / (b - a)) • a + ((t - a) / (b - a)) • b = t := by
          simp only [smul_eq_mul]; field_simp; ring
        have hconc := hg.2 ⟨le_rfl, hab⟩ ⟨hab, le_rfl⟩ hu hv huv
        rw [hcomb, smul_eq_mul, smul_eq_mul] at hconc
        have hlin : c₀ + c₁ * t = (b - t) / (b - a) * g a + (t - a) / (b - a) * g b := by
          dsimp [c₀, c₁]; field_simp; ring
        linarith
      have hmono := intervalIntegral.integral_mono_on hab hlin_int hint hpt
      have hftc : (∫ t in a..b, (c₀ + c₁ * t)) = (b - a) * ((g a + g b) / 2) := by
        have hd : ∀ x ∈ Set.uIcc a b,
            HasDerivAt (fun t : ℝ => c₀ * t + (c₁ / 2) * t ^ 2) (c₀ + c₁ * x) x := fun x _ => by
          convert ((hasDerivAt_id x).const_mul c₀).add
            ((hasDerivAt_pow 2 x).const_mul (c₁ / 2)) using 1
          · funext t; simp only [id, Pi.add_apply]; try ring
          · norm_num <;> ring
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hlin_int]
        dsimp [c₀, c₁]; field_simp; ring
      linarith
    · have hrefl_int : IntervalIntegrable (fun t => g (a + b - t)) volume a b := by
        have h := (hint.comp_sub_left (a + b)).symm
        simpa [add_sub_cancel_left, add_sub_cancel_right] using h
      have hrefl_eq : (∫ t in a..b, g (a + b - t)) = ∫ t in a..b, g t := by
        rw [intervalIntegral.integral_comp_sub_left g (a + b)]
        simp [add_sub_cancel_left, add_sub_cancel_right]
      have hpt : ∀ t ∈ Set.Icc a b, g t + g (a + b - t) ≤ 2 * g ((a + b) / 2) := fun t ht => by
        have ht' : a + b - t ∈ Set.Icc a b := ⟨by linarith [ht.2], by linarith [ht.1]⟩
        have hconc := hg.2 ht ht' (by norm_num : (0 : ℝ) ≤ 1 / 2)
          (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
        have hmid : (1 / 2 : ℝ) • t + (1 / 2 : ℝ) • (a + b - t) = (a + b) / 2 := by
          simp only [smul_eq_mul]; ring
        rw [hmid, smul_eq_mul, smul_eq_mul] at hconc
        linarith
      have hmono := intervalIntegral.integral_mono_on hab (hint.add hrefl_int)
        intervalIntegrable_const hpt
      rw [intervalIntegral.integral_add hint hrefl_int, hrefl_eq,
        intervalIntegral.integral_const, smul_eq_mul] at hmono
      linarith

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
