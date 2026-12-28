/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Inversion on a division ring with a point at infinity

Let `K` be a group with zero, for example a field. On `K` with one point `∞` added, inversion is
`w ↦ w⁻¹` for `w ≠ 0`, with `0 ↦ ∞` and `∞ ↦ 0`. It is an involution (`inversion_involutive`).
No topology is used.
-/

set_option autoImplicit false

namespace MathlibExt.RiemannSphere

open OnePoint

variable {K : Type*} [GroupWithZero K] [DecidableEq K]

/-- Inversion of `K ∪ {∞}`. -/
def inversion : OnePoint K → OnePoint K :=
  fun z => z.elim ((0 : K) : OnePoint K) fun w => if w = 0 then ∞ else ((w⁻¹ : K) : OnePoint K)

theorem inversion_coe {w : K} (h : w ≠ 0) : inversion w = ((w⁻¹ : K) : OnePoint K) := if_neg h

theorem inversion_zero : inversion ((0 : K) : OnePoint K) = ∞ := if_pos rfl

theorem inversion_infty : inversion (∞ : OnePoint K) = ((0 : K) : OnePoint K) := rfl

theorem inversion_involutive : Function.Involutive (inversion (K := K)) := fun z => by
  induction z using OnePoint.rec with
  | infty => rw [inversion_infty, inversion_zero]
  | coe w =>
    rcases eq_or_ne w 0 with rfl | hw
    · rw [inversion_zero, inversion_infty]
    · rw [inversion_coe hw, inversion_coe (inv_ne_zero hw), inv_inv]

end MathlibExt.RiemannSphere
