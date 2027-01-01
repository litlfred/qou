import Mathlib.Tactic
import QOU.Nuclear.FoldLevelLadder
import QOU.Nuclear.FccLayerOscillatorCount
import QOU.Nuclear.LadderTransferLinear

/-!
# The exact layer ladder versus the smoothed ladder of `conj:layer-spacing-law`

Bean `qou-cojh` (thread qou-h1e0). Audit `docs/audits/2026-12-25-layer-spacing-exact-ladder.md`.

`conj:layer-spacing-law` (`LayerSpacingConjectures`) reads the asymmetry coefficient `a = A d / 8` from a ladder whose
cost is `d (N − Z)² / 8`, with the layer spacing `ω` spread evenly over the layer's states (`IsAsymCoeff`:
`d · n(n+1) = ω`). This file relates that reading to the exact ladder on the same layers:

* `foldClosure_eq_four_labels`: the fold closures are four labels of the FCC oscillator counts,
  `foldClosure n = 4 · C(n+2, 3)` (`FccLayerOscillatorCount.cumulative_label_count`); the fold layers are the FCC
  taxicab layers of the corpus, and `layerSize n = 4 · C(n+1, 2)`.
* `within_layer_transfer_free`: in the exact ladder, moving nucleons between labels whose open states lie in the
  same layer costs nothing (the flat segment).
* `closed_layer_not_quadratic`: at a closed layer with spacing `ω ≠ 0` the exact cost of `|N − Z| = D` is `ω D / 2`
  for `D = 4, 8` (one level per transferred nucleon, `transfer_cost_closed`), and no `d` gives `d D² / 8` at both.

So `a(A)` in the conjecture is a property of the smoothed ladder only; the exact layer ladder has no single
asymmetry coefficient. Everything is over `ℕ` or a commutative domain of characteristic zero; no measured value.
-/

namespace QOU.Nuclear.LayerSpacingExactLadder

open QOU.Nuclear.FoldLevelLadder QOU.Nuclear.FccLayerOscillatorCount QOU.Nuclear.LadderTransferLinear Finset

/-- Sites per fold layer are four labels of `C(n+1, 2)` each. -/
theorem layerSize_eq_four_labels (n : ℕ) : layerSize n = 4 * (n + 1).choose 2 := by
  unfold layerSize
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show n + 1 + 1 = (n + 1) + 1 by ring, Nat.choose_succ_succ' (n + 1) 1, Nat.choose_one_right]
    nlinarith [ih]

/-- The fold closures are four labels of the FCC oscillator counts: `foldClosure n = 4 · C(n+2, 3)`. -/
theorem foldClosure_eq_four_labels (n : ℕ) : foldClosure n = 4 * (n + 2).choose 3 := by
  have h1 := three_mul_foldClosure n
  have h2 := six_mul_choose_three n
  have : 6 * foldClosure n = 6 * (4 * (n + 2).choose 3) := by nlinarith
  omega

/-- Exact ladder: a transfer between labels whose next states lie in the same layer `K` costs nothing. -/
theorem within_layer_transfer_free (ℓp ℓn : ℕ → ℕ) (np nn m K : ℕ)
    (hp : ∀ i, np ≤ i → i < np + m → ℓp i = K) (hn : ∀ i, nn ≤ i → i < nn + m → ℓn i = K) :
    ladderE ℓp np + ladderE ℓn (nn + m) = ladderE ℓp (np + m) + ladderE ℓn nn := by
  have := transfer_cost ℓp ℓn np nn m K K hp hn
  omega

section Ring
variable {R : Type*} [CommRing R] [IsDomain R] [CharZero R]

/-- At a closed layer the exact cost of `|N − Z| = D` is `ω D / 2` (one level per transferred nucleon). No
quadratic `d D² / 8` matches it at both `D = 4` and `D = 8` unless `ω = 0`. Division-free: `d D² = 4 ω D`. -/
theorem closed_layer_not_quadratic (ω d : R) (hω : ω ≠ 0)
    (h4 : d * 4 ^ 2 = 4 * ω * 4) (h8 : d * 8 ^ 2 = 4 * ω * 8) : False := by
  have e1 : d = ω := by
    have : (16 : R) * d = 16 * ω := by linear_combination h4
    exact mul_left_cancel₀ (by norm_num) this
  subst e1
  have : (32 : R) * d = 0 := by linear_combination h8
  exact hω (by simpa using this)

end Ring

end QOU.Nuclear.LayerSpacingExactLadder
