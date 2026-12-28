import QOU.Transcendental.QCalculus.FiveTwoResurgence.CrudeLam
import QOU.Transcendental.QCalculus.FiveTwoResurgence.CrudeJets
import QOU.Transcendental.QCalculus.FiveTwoResurgence.CrudeShift
import QOU.Transcendental.MathlibExt.PowerStateIntegral.BilinearDefs
import QOU.Transcendental.MathlibExt.PowerStateIntegral.LambertDefs
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# Crude bounds for the three series

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 crude_jet
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev

/-- **The three series are at most a power of `1/y` times `T`**, if `T e^{−my}` bounds the `m`-th term. -/
theorem crude_jet {a : ℕ} (ha : a ≠ 0) (ha2 : a ≤ 2) {y : ℝ} (hy : 0 < y) (hy1 : y ≤ 1) {q X c : ℂ}
    (hq : ‖q‖ ≤ Real.exp (-y)) (hX : ‖X‖ * ‖q‖ ≤ 1) (hc : ‖c‖ ≤ 1) {T W : ℝ}
    (T0 : 0 < T) (tm : ∀ m, ‖X ^ m * resCoef a q 1 m‖ ≤ T * Real.exp (-y) ^ m) (hW : W = 608 * T * (1 / y) ^ 5) :
    ‖jetZero a q X‖ ≤ W ∧ ‖serOne a c q X‖ ≤ 15 * (1 / y) ^ 2 * W ∧ ‖serTwo a c q X‖ ≤ 300 * (1 / y) ^ 4 * W := by
  obtain ⟨j0, j1, j2⟩ := crude_jets ha ha2 hy hy1 hq hX T0 tm hW
  obtain ⟨-, -, L1, L2⟩ := crude_lam ha hy hy1 hq hX
  obtain ⟨Y, hY⟩ : ∃ Y, Y = 1 / y := ⟨_, rfl⟩
  have Y1 : 1 ≤ Y := by rw [hY, le_div_iff₀ hy]; linarith
  rw [← hY] at L1 L2 ⊢
  have a2 : (a : ℝ) ≤ 2 := by exact_mod_cast ha2
  obtain ⟨σ, hσ⟩ : ∃ σ, σ = serShift a c q := ⟨_, rfl⟩
  have Y12 : 1 ≤ Y ^ 2 := one_le_pow₀ Y1
  have s0 : ‖σ‖ ≤ 14 * Y ^ 2 := by
    rw [hσ, serShift]
    refine (norm_sub_le _ _).trans ?_
    have h1 := norm_add_le ((a : ℂ) / 2) c
    rw [norm_div, Complex.norm_natCast, Complex.norm_ofNat] at h1
    rw [norm_mul, Complex.norm_ofNat]
    nlinarith
  have W0 : 0 ≤ W := (norm_nonneg _).trans j0
  refine ⟨j0, ?_, ?_⟩
  · rw [serOne, ← hσ]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul]
    have := mul_le_mul s0 j0 (norm_nonneg _) (by positivity)
    nlinarith
  · rw [serTwo, ← hσ]
    have k := crude_shift ha2 Y1 s0 L2
    refine (norm_add_le _ _).trans ((add_le_add (norm_add_le _ _) le_rfl).trans ?_)
    rw [norm_mul, norm_mul, norm_mul, norm_mul, Complex.norm_ofNat]
    have h1 := mul_le_mul s0 j1 (norm_nonneg _) (by positivity)
    have h2 := mul_le_mul k j0 (norm_nonneg _) (by positivity)
    have y2 : Y ^ 2 * W ≤ Y ^ 4 * W := by gcongr; exact Y1; norm_num
    have y4 : W ≤ Y ^ 4 * W := le_mul_of_one_le_left W0 (one_le_pow₀ Y1)
    linarith

end QOU.QCalculus.FiveTwoResurgence
