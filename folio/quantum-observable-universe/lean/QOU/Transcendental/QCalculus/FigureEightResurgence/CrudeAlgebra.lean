import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The size of the two brackets

One step of the chain in `FigureEightResurgence.lean`.

The triangle inequality.

Archimedean step: T3 crude_algebra
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The two brackets of the residue series, bounded through bounds of the entries. -/
theorem crude_algebra {y N : ℝ} (y0 : 0 < y) (y1 : y ≤ 1) (N1 : 1 ≤ N) {b T A B E A' B' E' A'' B'' : ℂ}
    (ti : ‖T‖ ≤ 1 / y) (h1 : ‖b‖ ≤ 1) (a1 : ‖A‖ ≤ N) (a2 : ‖B‖ ≤ N) (a3 : ‖E‖ ≤ N)
    (b1 : ‖A'‖ ≤ N) (b2 : ‖B'‖ ≤ N) (b3 : ‖E'‖ ≤ N) (c1 : ‖A''‖ ≤ N) (c2 : ‖B''‖ ≤ N) :
    ‖-(I * b) * (A' * (B + E / 2 * A) - T * (A * (B' + E' / 2 * A')))‖ ≤ 13 * N ^ 3 / y ∧
    ‖-(I * b) * ((A' - A'') * (B + E / 2 * A) - T * (A * (B' - B'' + A' - 2 * A'' +
      (E' / 2 - 1) * (A' - A''))))‖ ≤ 13 * N ^ 3 / y := by
  have hW : ∀ A B E : ℂ, ‖A‖ ≤ N → ‖B‖ ≤ N → ‖E‖ ≤ N → ‖B + E / 2 * A‖ ≤ 2 * N ^ 2 := by
    intro A B E h1 h2 h3
    calc _ ≤ ‖B‖ + ‖E‖ / 2 * ‖A‖ := by
          refine (norm_add_le _ _).trans ?_
          rw [norm_mul, norm_div, Complex.norm_ofNat]
      _ ≤ N + N / 2 * N := by gcongr
      _ ≤ _ := by nlinarith
  have w1 := hW _ _ _ a1 a2 a3
  have w2 := hW _ _ _ b1 b2 b3
  have am : ‖A' - A''‖ ≤ 2 * N := (norm_sub_le _ _).trans (by linarith)
  have wm : ‖B' - B'' + A' - 2 * A'' + (E' / 2 - 1) * (A' - A'')‖ ≤ 9 * N ^ 2 := by
    have e1 : ‖E' / 2 - 1‖ ≤ 2 * N := by
      refine (norm_sub_le _ _).trans ?_
      rw [norm_div, Complex.norm_ofNat, norm_one]; linarith
    calc _ ≤ ‖B'‖ + ‖B''‖ + ‖A'‖ + 2 * ‖A''‖ + ‖E' / 2 - 1‖ * ‖A' - A''‖ := by
          refine (norm_add_le _ _).trans ?_
          rw [norm_mul]
          gcongr
          refine (norm_sub_le _ _).trans ?_
          rw [norm_mul, Complex.norm_ofNat]
          gcongr
          exact (norm_add_le _ _).trans (by gcongr; exact norm_sub_le _ _)
      _ ≤ N + N + N + 2 * N + 2 * N * (2 * N) := by gcongr
      _ ≤ _ := by nlinarith
  have nb : ‖-(I * b)‖ ≤ 1 := by rw [norm_neg, norm_mul, norm_I, one_mul]; exact h1
  have iy : 1 ≤ 1 / y := by rw [one_le_div y0]; exact y1
  have fin : ∀ X Y : ℂ, ‖X‖ ≤ 4 * N ^ 3 → ‖Y‖ ≤ 9 * N ^ 3 → ‖-(I * b) * (X - T * Y)‖ ≤ 13 * N ^ 3 / y := by
    intro X Y hX hY
    have N3 : 0 ≤ N ^ 3 := by positivity
    calc _ ≤ 1 * (‖X‖ + ‖T‖ * ‖Y‖) := by
          rw [norm_mul]; gcongr
          exact (norm_sub_le _ _).trans (by rw [norm_mul])
      _ ≤ 1 * (4 * N ^ 3 + 1 / y * (9 * N ^ 3)) := by gcongr
      _ ≤ 1 / y * (4 * N ^ 3) + 1 / y * (9 * N ^ 3) := by nlinarith
      _ = _ := by ring
  have N3 : 0 ≤ N ^ 3 := by positivity
  constructor
  · refine fin _ _ ?_ ?_
    · rw [norm_mul]
      calc _ ≤ N * (2 * N ^ 2) := by gcongr
        _ ≤ _ := by nlinarith
    · rw [norm_mul]
      calc _ ≤ N * (2 * N ^ 2) := by gcongr
        _ ≤ _ := by nlinarith
  · refine fin _ _ ?_ ?_
    · rw [norm_mul]
      calc _ ≤ 2 * N * (2 * N ^ 2) := by gcongr
        _ = _ := by ring
    · rw [norm_mul]
      calc _ ≤ N * (9 * N ^ 2) := by gcongr
        _ = _ := by ring

end QOU.QCalculus.FigureEightResurgence
