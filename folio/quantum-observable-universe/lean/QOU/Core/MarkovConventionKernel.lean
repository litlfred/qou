/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

set_option autoImplicit false

/-!
# Conventions C and D are separated by the range of the Markov kernel (ordered field)

The algebraic half of `QOU.Transcendental.HeckeTemperleyLieb.MarkovConventionSeparation`,
stated over any linear ordered field (bean `qou-tnz3`, `qou-lean-rules` §7e.5). The kernel
`g u = u / (u² + 1)` has range in `[-1/2, 1/2]`, while convention D, `z_D q = q³ / (q² + 1)`,
exceeds `1/2` for every `q > 1`; so no `u` sends the kernel to convention D above `q = 1`.
Only the convention-C definition `√q / (q + 1)`, which needs a real square root, stays in the
Transcendental file.
-/

namespace QOU.Core.MarkovConventionKernel

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The rational kernel both conventions are built from: `g u = u / (u² + 1)`. Convention C,
kept for comparison only; `markovZD` is canonical (owner ruling R1, 2026-08-15). -/
def markovKernel (u : K) : K := u / (u ^ 2 + 1)

/-- Convention **D**, the canonical one (owner ruling R1, 2026-08-15). -/
def markovZD (q : K) : K := q ^ 3 / (q ^ 2 + 1)

/-- The denominator is positive. -/
theorem sq_add_one_pos (u : K) : 0 < u ^ 2 + 1 := by positivity

/-- **The kernel is bounded above by `1/2`**, from `0 ≤ (u - 1)²`. -/
theorem markovKernel_le_half (u : K) : markovKernel u ≤ 1 / 2 := by
  rw [markovKernel, div_le_iff₀ (sq_add_one_pos u)]
  nlinarith [sq_nonneg (u - 1)]

/-- The kernel is bounded below by `-1/2`. -/
theorem neg_half_le_markovKernel (u : K) : -(1 / 2) ≤ markovKernel u := by
  rw [markovKernel, le_div_iff₀ (sq_add_one_pos u)]
  nlinarith [sq_nonneg (u + 1)]

/-- **Convention D exceeds `1/2` for every `q > 1`.** -/
theorem half_lt_markovZD {q : K} (hq : 1 < q) : 1 / 2 < markovZD q := by
  rw [markovZD, lt_div_iff₀ (sq_add_one_pos q)]
  nlinarith [sq_nonneg q, sq_nonneg (q - 1), sq_nonneg (q + 1)]

/-- **The separation**: for `q > 1` no `u` sends the kernel to convention D. -/
theorem no_kernel_instantiation_is_conventionD {q : K} (hq : 1 < q) :
    ¬ ∃ u : K, markovKernel u = markovZD q := by
  rintro ⟨u, hu⟩
  have h1 : markovKernel u ≤ 1 / 2 := markovKernel_le_half u
  rw [hu] at h1
  exact absurd h1 (not_le.mpr (half_lt_markovZD hq))

/-- At `q = 1` convention D equals `1/2`. -/
theorem markovZD_one : markovZD (1 : K) = 1 / 2 := by norm_num [markovZD]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Convention D is the kernel at `q`, **rescaled by `q²`**. -/
theorem markovZD_eq_sq_mul_kernel (q : K) : markovZD q = q ^ 2 * markovKernel q := by
  rw [markovZD, markovKernel, mul_div_assoc', ← pow_succ]

end QOU.Core.MarkovConventionKernel
