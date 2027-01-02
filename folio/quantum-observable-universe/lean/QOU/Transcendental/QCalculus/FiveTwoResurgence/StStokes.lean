import QOU.Transcendental.QCalculus.FiveTwoResurgence.HalfRules
import QOU.Transcendental.QCalculus.FiveTwoResurgence.LowerSeries
import QOU.Transcendental.QCalculus.FiveTwoConnection.ResidueConnection
import QOU.Transcendental.QCalculus.FiveTwoConnection.ResidueConnectionMinus

/-!
# The Stokes relations between the two quadrants

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 st_stokes
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FiveTwoConnection QOU.QCalculus.GaroufalidisWheelerSlash in
open QCalculus.FiveTwoStokesQSeries (stokesPlus stokesMinus) in
/-- **The Stokes relations**: the integrals at `−ib` in terms of those of the mirror image at `b`, for `b` in the open first
quadrant with `|b| < 1`. Here `G` belongs to `5₂` and `G'` to its mirror image. -/
theorem st_stokes {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {b : ℂ} (hr : 0 < b.re) (hi : 0 < b.im)
    (hb : ‖b‖ < 1) :
    (∃ s, HasValue (e (-1 / b ^ 2)) (stokesPlus ℤ) s ∧
      st G' 0 (-(I * b)) = s.a20 * st G (-1) b - (s.a10 - 3 * s.a00) * st G 0 b - s.a00 * st G 1 b ∧
      st G' 1 (-(I * b)) = -s.a22 * st G (-1) b + (s.a12 - 3 * s.a02) * st G 0 b + s.a02 * st G 1 b) ∧
    ∃ s, HasValue (e (-1 / b ^ 2)) (stokesMinus ℤ) s ∧
      st G 0 (-(I * b)) = -s.a11 * st G' (-1) b - (s.a01 + s.a11) * st G' 0 b + s.a21 * st G' 1 b ∧
      st G (-1) (-(I * b)) = s.a12 * st G' (-1) b + (s.a02 + s.a12) * st G' 0 b - s.a22 * st G' 1 b := by
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  have r' : 0 < (-(I * b)).re := by simpa using hi
  have i' : (-(I * b)).im < 0 := by simpa using hr
  have n' : ‖-(I * b)‖ < 1 := by rwa [norm_neg, norm_mul, norm_I, one_mul]
  have inv : (-(I * b))⁻¹ = I / b := by rw [inv_neg, mul_inv, inv_I, neg_mul, neg_neg]; rfl
  have h4 := (half_rules b0).2.2.2
  obtain ⟨E, hE⟩ : ∃ E, E = e (-((b - b⁻¹) ^ 2 / 4)) := ⟨_, rfl⟩
  have h4' : half (-(I * b)) * E = -half b := by rw [hE]; exact h4
  have up : ∀ {A D : ℕ} {G : ℂ → ℂ → ℂ}, A + D = 3 → A ≠ 0 → D ≠ 0 → IsPower A D G → ∀ m : ℤ,
      st G m b = half b * (2 * Real.pi * coef2 (resFun A D b (m * b⁻¹))) := fun h1 h2 h3 h m => by
    rw [st, isPower_series h1 h2 h3 h hr hi hb]
  have lo : ∀ {A D : ℕ} {G : ℂ → ℂ → ℂ}, A + D = 3 → A ≠ 0 → D ≠ 0 → IsPower A D G → ∀ m : ℤ,
      st G m (-(I * b)) = half (-(I * b)) * (2 * Real.pi * coef2 (resFun A D (I / b) (m * (I / b)))) := fun h1 h2 h3 h m => by
    rw [st, lower_series h1 h2 h3 h r' i' n', inv]
  obtain ⟨s, vs, e0, -, e2⟩ := residue_connection hr hi
  obtain ⟨s', vs', -, f1, f2⟩ := residue_connection_minus hr hi
  rw [← hE] at e0 e2 f1 f2
  refine ⟨⟨s, vs, ?_, ?_⟩, s', vs', ?_, ?_⟩
  · rw [lo rfl one_ne_zero two_ne_zero hG', up rfl two_ne_zero one_ne_zero hG, up rfl two_ne_zero one_ne_zero hG,
      up rfl two_ne_zero one_ne_zero hG]
    simp only [Int.cast_neg, Int.cast_one, Int.cast_zero, zero_mul, one_mul, neg_mul]
    rw [e0]
    linear_combination (2 * Real.pi * (-s.a20 * coef2 (resFun 2 1 b (-b⁻¹)) +
      (s.a10 - 3 * s.a00) * coef2 (resFun 2 1 b 0) + s.a00 * coef2 (resFun 2 1 b b⁻¹))) * h4'
  · rw [lo rfl one_ne_zero two_ne_zero hG', up rfl two_ne_zero one_ne_zero hG, up rfl two_ne_zero one_ne_zero hG,
      up rfl two_ne_zero one_ne_zero hG]
    simp only [Int.cast_neg, Int.cast_one, Int.cast_zero, zero_mul, one_mul, neg_mul]
    linear_combination -(2 * Real.pi * half (-(I * b))) * e2 - (2 * Real.pi * (-s.a22 * coef2 (resFun 2 1 b (-b⁻¹)) +
      (s.a12 - 3 * s.a02) * coef2 (resFun 2 1 b 0) + s.a02 * coef2 (resFun 2 1 b b⁻¹))) * h4'
  · rw [lo rfl two_ne_zero one_ne_zero hG, up rfl one_ne_zero two_ne_zero hG', up rfl one_ne_zero two_ne_zero hG',
      up rfl one_ne_zero two_ne_zero hG']
    simp only [Int.cast_neg, Int.cast_one, Int.cast_zero, zero_mul, one_mul, neg_mul]
    linear_combination -(2 * Real.pi * half (-(I * b))) * f1 - (2 * Real.pi * (-s'.a11 * coef2 (resFun 1 2 b (-b⁻¹)) -
      (s'.a01 + s'.a11) * coef2 (resFun 1 2 b 0) + s'.a21 * coef2 (resFun 1 2 b b⁻¹))) * h4'
  · rw [lo rfl two_ne_zero one_ne_zero hG, up rfl one_ne_zero two_ne_zero hG', up rfl one_ne_zero two_ne_zero hG',
      up rfl one_ne_zero two_ne_zero hG']
    simp only [Int.cast_neg, Int.cast_one, Int.cast_zero, zero_mul, one_mul, neg_mul]
    rw [f2]
    linear_combination (2 * Real.pi * (-s'.a12 * coef2 (resFun 1 2 b (-b⁻¹)) -
      (s'.a02 + s'.a12) * coef2 (resFun 1 2 b 0) + s'.a22 * coef2 (resFun 1 2 b b⁻¹))) * h4'

end QOU.QCalculus.FiveTwoResurgence
