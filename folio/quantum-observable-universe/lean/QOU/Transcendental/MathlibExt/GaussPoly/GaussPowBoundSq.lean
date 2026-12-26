/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.AbsPowMulExpLe

/-!
# `gaussPowBound` at a square

For `r > 0`, `gaussPowBound (r²) i = β_i / r^i` with the rational `β_i = (i/2)!` for even `i` and
`β_i = ((i/2)! + (i/2 + 1)!)/2` for odd `i`: the bound for `|x|^i e^{−r²x²}` scales exactly as
`r^{−i}`.

Archimedean step: T3 gaussPowBound_sq
-/

namespace MathlibExt

open Real

/-- The rational numerator of `gaussPowBound (r²) i`. -/
noncomputable def gaussPowBeta (i : ℕ) : ℝ :=
  if i % 2 = 0 then ((i / 2).factorial : ℝ)
  else (((i / 2).factorial : ℝ) + ((i / 2 + 1).factorial : ℝ)) / 2

theorem gaussPowBound_sq {r : ℝ} (hr : 0 < r) (i : ℕ) :
    gaussPowBound (r ^ 2) i = gaussPowBeta i / r ^ i := by
  unfold gaussPowBound gaussPowBeta
  rw [Real.sqrt_sq hr.le]
  have hr' := hr.ne'
  split_ifs with h
  · obtain ⟨m, rfl⟩ : ∃ m, i = 2 * m := ⟨i / 2, by omega⟩
    rw [show 2 * m / 2 = m by omega, ← pow_mul]
  · obtain ⟨m, rfl⟩ : ∃ m, i = 2 * m + 1 := ⟨i / 2, by omega⟩
    rw [show (2 * m + 1) / 2 = m by omega]
    field_simp
    ring

end MathlibExt
