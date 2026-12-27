/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.PadicPolylog.InvPow

/-!
# Null sequence times bounded sequence

Archimedean step: T3 `summable_of_bounded`

In a complete ultrametric ring `∑ a_k b_k` converges when `a_k → 0` and `‖b_k‖ ≤ 1`.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

theorem summable_of_bounded {a b : ℕ → R}
    (ha : Tendsto a atTop (𝓝 0)) (hb : ∀ k, ‖b k‖ ≤ 1) : Summable fun k => a k * b k := by
  refine NonarchimedeanAddGroup.summable_of_tendsto_cofinite_zero ?_
  rw [Nat.cofinite_eq_atTop]
  exact squeeze_zero_norm (fun k => norm_mul_le_left (hb k)) (by simpa using ha.norm)

end MathlibExt.PadicPolylog
