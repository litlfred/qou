import QOU.BraidsAndKnots.Weaving.Gen.N4.Values
import Mathlib.Tactic
import QOU.Core.TarskiSignKashaev

/-!
# The Kashaev state sums of `4₁`, `8₁₈` and `10₁₂₃` at `N = 4`

The weaving knot `W(3, m)` is the closure of `(σ₁⁻¹ σ₂)^m`: `W(3, 2) = 4₁`, `W(3, 4) = 8₁₈`,
`W(3, 5) = 10₁₂₃`. `QOU.BraidsAndKnots.Weaving.Gen.N4.Values` computes their state sums at colour `N = 4` in
`ℤ[C₁₆]`, checked by the kernel. Here they are evaluated at any `w` with `w⁸ = −1`, that is at
every primitive 16th root of unity in any commutative ring, so at every Galois conjugate of the
Kashaev point `w = e^{πi/8}`. All three values are positive integers.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.BraidsAndKnots.Weaving

/-- The image of `a ∈ ℤ[C_M]` under `x ↦ w`. -/
def gEval {R : Type*} [CommRing R] (w : R) (a : GR) : R :=
  ((List.range a.length).map fun k => ((a.getD k 0 : ℤ) : R) * w ^ k).sum

variable {R : Type*} [CommRing R] {w : R}

/-- **`⟨4₁⟩₄ = 27`.** -/
theorem gEval_stateSum_4_2 (hw : w ^ 8 = -1) : gEval w (stateSum 3 2) = 27 := by
  rw [stateSum_4_2]
  simp [gEval, List.range_succ]
  linear_combination (-12 - w ^ 4) * hw

/-- **`⟨8₁₈⟩₄ = 3987`.** -/
theorem gEval_stateSum_4_4 (hw : w ^ 8 = -1) : gEval w (stateSum 3 4) = 3987 := by
  rw [stateSum_4_4]
  simp [gEval, List.range_succ]
  linear_combination (-1982 - 11 * w ^ 4) * hw

/-- **`⟨10₁₂₃⟩₄ = 36089`.** -/
theorem gEval_stateSum_4_5 (hw : w ^ 8 = -1) : gEval w (stateSum 3 5) = 36089 := by
  rw [stateSum_4_5]
  simp [gEval, List.range_succ]
  linear_combination (-18014 - 30 * w ^ 4) * hw

open QOU.Core.TarskiSignKashaev in
/-- **The state sum agrees with the figure-eight Kashaev sum at `N = 4`.** The state sum of
`W(3, 2) = 4₁` equals `∑_{k<4} ∏_{j=1}^{k} (2 − q^j − q^{−j})` with `q = w⁴`
(`kashaevFigureEight`, proved positive at every `N` in `KashaevHermitianCertificate`). -/
theorem gEval_stateSum_4_2_eq_figureEight (hw : w ^ 8 = -1) :
    gEval w (stateSum 3 2) = kashaevFigureEight (w ^ 4 + w ^ 12) 4 := by
  have hc : w ^ 4 + w ^ 12 = 0 := by linear_combination w ^ 4 * hw
  rw [gEval_stateSum_4_2 hw, hc]
  simp [kashaevFigureEight, Finset.sum_range_succ, Finset.prod_range_succ, dicksonC]
  norm_num

end QOU.BraidsAndKnots.Weaving
