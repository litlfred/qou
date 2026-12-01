/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.GaussianWindowSum

/-!
# Symmetric Window Index Bridge (`KashaevWindowIndex`)

Reindexes a symmetric `ℕ`-window `[k - W, k + W]` (`W ≤ k`) around a saddle index `k` as a
symmetric `ℤ`-window `[-W, W]` around `0` in any `AddCommMonoid`:

`∑_{j ∈ [k - W, k + W]} F j = ∑_{n ∈ [-W, W]} F ((k + n).toNat)`.

`W ≤ k` prevents `Int.toNat` clamping at the lower boundary of `ℕ`.

-- Ref: [leitner2026]
-/

set_option autoImplicit false

namespace QOU.Knot.FigureEightVolume

/-- Reindexing a symmetric `ℕ`-window `[k - W, k + W]` (`W ≤ k`) as a symmetric `ℤ`-window
`[-W, W]` in any `AddCommMonoid`. -/
theorem sum_Icc_shift_int {M : Type*} [AddCommMonoid M] {W k : ℕ}
    (hW : W ≤ k) (F : ℕ → M) :
    ∑ j ∈ Finset.Icc (k - W) (k + W), F j
      = ∑ n ∈ Finset.Icc (-(W : ℤ)) (W : ℤ), F ((k : ℤ) + n).toNat :=
  QOU.MathlibExt.sum_Icc_shift_nat_to_int hW F

/-- Cardinality of `[k - W, k + W]` (`W ≤ k`) is `2 * W + 1`. -/
theorem card_Icc_shift {W k : ℕ} (hW : W ≤ k) :
    (Finset.Icc (k - W) (k + W)).card = 2 * W + 1 := by
  rw [Nat.card_Icc]
  omega

end QOU.Knot.FigureEightVolume
