/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Archimedean

set_option autoImplicit false

/-!
# One natural number beats finitely many ratios

Given finitely many pairs of reals `c i`, `m i` with `m i > 0`, some natural number `N > 0`
has `c i < N * m i` for every `i`: take `N` above the sum of the ratios `|c i| / m i`. This is
the Archimedean property of `ℝ`, the one non-algebraic input of the subdivision of a generic
braid into slabs on which its strands move by less than their distance
(`QOU/BraidsAndKnots/GenBraid/WordSkew.lean`).

## What is a THEOREM here

* `GenBraid.exists_nat_mul_gt` — **one natural number `N` has `c i < N * m i` for all `i`.**

Archimedean step: T3 exists_nat_mul_gt
No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GenBraid

/-- **One natural number beats finitely many ratios.** -/
theorem exists_nat_mul_gt {ι : Type*} [Fintype ι] (m c : ι → ℝ) (hm : ∀ i, 0 < m i) :
    ∃ N : ℕ, 0 < N ∧ ∀ i, c i < N * m i := by
  obtain ⟨N, hN⟩ := exists_nat_gt (∑ i, |c i| / m i)
  have h0 : 0 ≤ ∑ i, |c i| / m i :=
    Finset.sum_nonneg fun i _ => div_nonneg (abs_nonneg _) (hm i).le
  refine ⟨N, by exact_mod_cast (h0.trans_lt hN), fun i => ?_⟩
  have h1 : |c i| / m i ≤ ∑ i, |c i| / m i :=
    Finset.single_le_sum (f := fun i => |c i| / m i)
      (fun i _ => div_nonneg (abs_nonneg _) (hm i).le) (Finset.mem_univ i)
  have h2 : |c i| / m i < N := h1.trans_lt hN
  rw [div_lt_iff₀ (hm i)] at h2
  exact (le_abs_self _).trans_lt h2

end GenBraid

end QOU.MathlibExt.PL
