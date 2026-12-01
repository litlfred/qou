/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Order.Floor.Defs

/-!
# Integer-Lattice Periodicity & Fractional-Floor Decomposition on `ℂ`

Algebraic/additive lattice translation lemmas underlying fundamental-domain reduction for
doubly-periodic functions (`periodic_zsmul`, `fract_smul_add_floor_zsmul`), with zero complex
differentiability or Liouville hypotheses. The holomorphic Liouville theorem
`const_of_doublyPeriodic` lives in `QOU/Transcendental/MathlibExt/DoublyPeriodicLiouvilleReal.lean`.

TODO upstream: `Mathlib.Algebra.Periodic` — integer-multiple propagation and floor/fract split.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.DoublyPeriodicLiouville

/-- **Periodicity under a single period propagates to its integer multiples.** If
`f (z + c) = f z` for all `z`, then `f (z + a • c) = f z` for every `a : ℤ`. -/
theorem periodic_zsmul {f : ℂ → ℂ} {c : ℂ} (h : ∀ z, f (z + c) = f z) (a : ℤ) (z : ℂ) :
    f (z + a • c) = f z := by
  induction a using Int.induction_on with
  | zero => simp
  | succ n ih =>
      have hstep : ((n : ℤ) + 1) • c = (n : ℤ) • c + c := add_one_zsmul _ _
      rw [hstep, ← add_assoc, h (z + (n : ℤ) • c), ih]
  | pred n ih =>
      have hstep : (-(n : ℤ) - 1) • c = (-(n : ℤ)) • c - c := sub_one_zsmul _ _
      rw [hstep, ← add_sub_assoc]
      have hsub : ∀ w : ℂ, f (w - c) = f w := by
        intro w; rw [← h (w - c)]; congr 1; ring
      rw [hsub (z + (-(n : ℤ)) • c), ih]

/-- Single-coordinate `fract`/`floor` split for an `ℝ`-scalar acting on `ℂ`:
`Int.fract r • v + ⌊r⌋ • v = r • v`. -/
theorem fract_smul_add_floor_zsmul (r : ℝ) (v : ℂ) :
    Int.fract r • v + (⌊r⌋ : ℤ) • v = r • v := by
  rw [← Int.cast_smul_eq_zsmul ℝ ⌊r⌋ v, ← add_smul, Int.fract_add_floor]

end QOU.MathlibExt.DoublyPeriodicLiouville
