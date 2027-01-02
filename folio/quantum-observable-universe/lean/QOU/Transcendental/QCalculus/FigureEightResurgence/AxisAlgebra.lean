import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The size of the two brackets on the imaginary axis

One step of the chain in `FigureEightResurgence.lean`.

The triangle inequality.

Archimedean step: T3 axis_algebra
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The two brackets of the residue series on the imaginary axis. -/
theorem axis_algebra {t N : ℝ} (t0 : 0 < t) (t1 : t ≤ 1) (N1 : 1 ≤ N) {b T A W A' B' E' A'' B'' : ℂ}
    (ti : ‖T‖ ≤ 1 / t) (h1 : ‖b‖ ≤ 1) (a1 : ‖A‖ ≤ 4) (a2 : ‖W‖ ≤ 68 / t ^ 2)
    (b1 : ‖A'‖ ≤ N) (b2 : ‖B'‖ ≤ N) (b3 : ‖E'‖ ≤ N) (c1 : ‖A''‖ ≤ N) (c2 : ‖B''‖ ≤ N) :
    ‖-(I * b) * (A' * W - T * (A * (B' + E' / 2 * A')))‖ ≤ 13 * (68 * N ^ 3) / t ^ 2 ∧
    ‖-(I * b) * ((A' - A'') * W - T * (A * (B' - B'' + A' - 2 * A'' +
      (E' / 2 - 1) * (A' - A''))))‖ ≤ 13 * (68 * N ^ 3) / t ^ 2 := by
  have nb : ‖-(I * b)‖ ≤ 1 := by rw [norm_neg, norm_mul, norm_I, one_mul]; exact h1
  have it : 1 / t ≤ 1 / t ^ 2 := by gcongr; nlinarith
  have w2 : ‖B' + E' / 2 * A'‖ ≤ 2 * N ^ 2 := by
    calc _ ≤ ‖B'‖ + ‖E'‖ / 2 * ‖A'‖ := by
          refine (norm_add_le _ _).trans ?_
          rw [norm_mul, norm_div, Complex.norm_ofNat]
      _ ≤ N + N / 2 * N := by gcongr
      _ ≤ _ := by nlinarith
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
  have N23 : N ^ 2 ≤ N ^ 3 := pow_le_pow_right₀ N1 (by norm_num)
  have N13 : N ≤ N ^ 3 := le_self_pow₀ N1 (by norm_num)
  have it0 : 0 < 1 / t ^ 2 := by positivity
  have fin : ∀ X Y : ℂ, ‖X‖ ≤ 2 * N → ‖Y‖ ≤ 9 * N ^ 2 → ‖-(I * b) * (X * W - T * (A * Y))‖ ≤ 13 * (68 * N ^ 3) / t ^ 2 := by
    intro X Y hX hY
    calc _ ≤ 1 * (‖X‖ * ‖W‖ + ‖T‖ * (‖A‖ * ‖Y‖)) := by
          rw [norm_mul]; gcongr
          exact (norm_sub_le _ _).trans (by rw [norm_mul, norm_mul, norm_mul])
      _ ≤ 1 * (2 * N * (68 / t ^ 2) + 1 / t ^ 2 * (4 * (9 * N ^ 2))) := by gcongr; exact ti.trans it
      _ = (136 * N + 36 * N ^ 2) * (1 / t ^ 2) := by ring
      _ ≤ (13 * (68 * N ^ 3)) * (1 / t ^ 2) := by gcongr; linarith
      _ = _ := by ring
  exact ⟨fin _ _ (b1.trans (by linarith)) (w2.trans (by nlinarith)), fin _ _ am wm⟩

end QOU.QCalculus.FigureEightResurgence
