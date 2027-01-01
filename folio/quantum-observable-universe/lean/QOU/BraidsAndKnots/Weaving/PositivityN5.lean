import QOU.BraidsAndKnots.Weaving.Gen.N5.Values
import QOU.BraidsAndKnots.Weaving.PositivityN4

/-!
# The Kashaev state sums of `4₁`, `8₁₈` and `10₁₂₃` at `N = 5`

`QOU.BraidsAndKnots.Weaving.Gen.N5.Values` computes the state sums of `W(3, m)` at colour `N = 5` in
`ℤ[C₂₀]`, checked by the kernel. At a primitive 20th root of unity `w` (any root of
`Φ₂₀(w) = w⁸ − w⁶ + w⁴ − w² + 1`, in any commutative ring) each value is `A + B c` with
`c = w⁴ + w¹⁶`, and `c² + c = 1`. So the value lies in `ℤ[(√5 − 1)/2]`, and its two Galois
conjugates are the two choices of root `c`. In any ordered commutative ring both are positive, because
`A > B (1 + √5)/2 > 0`: the certificate is `A + B c > 0` whenever `c² + c = 1`, proved without
square roots.

The Kashaev point `w = e^{πi/10}` is one such root, with `c = 2 cos(2π/5) = (√5 − 1)/2`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.BraidsAndKnots.Weaving

variable {R : Type*} [CommRing R] {w : R}

/-- At a primitive 20th root, `1 + w⁴ + w⁸ + w¹² + w¹⁶ = 0`. -/
theorem pent_of_phi20 (hw : w ^ 8 - w ^ 6 + w ^ 4 - w ^ 2 + 1 = 0) :
    1 + w ^ 4 + w ^ 8 + w ^ 12 + w ^ 16 = 0 := by
  linear_combination (w ^ 8 + w ^ 6 + w ^ 4 + w ^ 2 + 1) * hw

/-- At a primitive 20th root, `c = w⁴ + w¹⁶` is a root of `c² + c = 1`. -/
theorem golden_of_phi20 (hw : w ^ 8 - w ^ 6 + w ^ 4 - w ^ 2 + 1 = 0) :
    (w ^ 4 + w ^ 16) ^ 2 + (w ^ 4 + w ^ 16) = 1 := by
  linear_combination (w ^ 24 + w ^ 22 - w ^ 14 + w ^ 12 + 2 * w ^ 10 + w ^ 8 + w ^ 6 + w ^ 4
    - w ^ 2 - 1) * hw

/-- **`⟨4₁⟩₅ = 48 + 4 c`.** -/
theorem gEval_stateSum_5_2 (hw : w ^ 8 - w ^ 6 + w ^ 4 - w ^ 2 + 1 = 0) :
    gEval w (stateSum 4 2) = 48 + 4 * (w ^ 4 + w ^ 16) := by
  rw [stateSum_5_2]
  simp [gEval, List.range_succ]
  linear_combination (-11 : R) * pent_of_phi20 hw

/-- **`⟨8₁₈⟩₅ = 24699 + 10596 c`.** -/
theorem gEval_stateSum_5_4 (hw : w ^ 8 - w ^ 6 + w ^ 4 - w ^ 2 + 1 = 0) :
    gEval w (stateSum 4 4) = 24699 + 10596 * (w ^ 4 + w ^ 16) := by
  rw [stateSum_5_4]
  simp [gEval, List.range_succ]
  linear_combination (-9178 : R) * pent_of_phi20 hw

/-- **`⟨10₁₂₃⟩₅ = 411445 + 207643 c`.** -/
theorem gEval_stateSum_5_5 (hw : w ^ 8 - w ^ 6 + w ^ 4 - w ^ 2 + 1 = 0) :
    gEval w (stateSum 4 5) = 411445 + 207643 * (w ^ 4 + w ^ 16) := by
  rw [stateSum_5_5]
  simp [gEval, List.range_succ]
  linear_combination (-165346 : R) * pent_of_phi20 hw

open QOU.Core.TarskiSignKashaev in
/-- **The state sum agrees with the figure-eight Kashaev sum at `N = 5`.** -/
theorem gEval_stateSum_5_2_eq_figureEight (hw : w ^ 8 - w ^ 6 + w ^ 4 - w ^ 2 + 1 = 0) :
    gEval w (stateSum 4 2) = kashaevFigureEight (w ^ 4 + w ^ 16) 5 := by
  rw [gEval_stateSum_5_2 hw]
  simp only [kashaevFigureEight, Finset.sum_range_succ, Finset.prod_range_succ,
    Finset.sum_range_zero, Finset.prod_range_zero, dicksonC]
  set c := w ^ 4 + w ^ 16
  linear_combination (-(c ^ 8 - 3 * c ^ 7 - 7 * c ^ 6 + 24 * c ^ 5 + 12 * c ^ 4 - 50 * c ^ 3
    - 11 * c ^ 2 + 14 * c + 21)) * golden_of_phi20 hw

/-- **The certificate.** If `c² + c = 1` in an ordered commutative ring, then `A + B c > 0` as soon as
`A > 0`, `B ≥ 0` and `A² > A B + B²`. The other root is `c' = −1 − c`, and
`(A + B c)(A + B c') = A² − A B − B²` is the norm from `ℚ(√5)`: a positive norm and a positive
trace `2A − B` make both conjugates positive. -/
theorem pos_of_golden {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {c A B : K}
    (hc : c ^ 2 + c = 1) (hA : 0 < A) (hB : 0 ≤ B) (hN : A * B + B ^ 2 < A ^ 2) :
    0 < A + B * c := by
  by_contra h
  push_neg at h
  have hp : (A + B * c) * (A - B - B * c) = A ^ 2 - A * B - B ^ 2 := by
    linear_combination (-B ^ 2) * hc
  have h2 : 0 < 2 * A - B := by nlinarith
  have h3 : 0 < A - B - B * c := by linarith
  nlinarith [mul_nonpos_of_nonpos_of_nonneg h h3.le]

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {c : K}

/-- **`⟨4₁⟩₅` is totally positive**: `48 + 4c > 0` at both roots of `c² + c = 1`. -/
theorem kashaev_4_1_N5_pos (hc : c ^ 2 + c = 1) : 0 < 48 + 4 * c :=
  pos_of_golden hc (by norm_num) (by norm_num) (by norm_num)

/-- **`⟨8₁₈⟩₅` is totally positive**: `24699 + 10596c > 0` at both roots of `c² + c = 1`. -/
theorem kashaev_8_18_N5_pos (hc : c ^ 2 + c = 1) : 0 < 24699 + 10596 * c :=
  pos_of_golden hc (by norm_num) (by norm_num) (by norm_num)

/-- **`⟨10₁₂₃⟩₅` is totally positive**: `411445 + 207643c > 0` at both roots of `c² + c = 1`. -/
theorem kashaev_10_123_N5_pos (hc : c ^ 2 + c = 1) : 0 < 411445 + 207643 * c :=
  pos_of_golden hc (by norm_num) (by norm_num) (by norm_num)

end QOU.BraidsAndKnots.Weaving
