/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.YoungLatticeUpOperator
import HeckeTemperleyLieb.YoungDiagramAddable

/-!
# Spin of a shape with at most two rows, and the one-box Pieri shift

On `V_{1/2}^{⊗n}` the shape `μ = (μ₁, μ₂)` labels the spin sector `j = (μ₁ − μ₂)/2`
(`QuantumSl2Spin.trace_kOp_mult_twoRow`: its multiplicity space carries the spin-`j`
character). `twiceSpin μ = μ₁ − μ₂` is `2j`.

* `twiceSpin_of_eraseCorner`: if `μ` has at most two rows and removing a corner of `μ`
  gives `λ`, then `2j(μ) = 2j(λ) ± 1`. Removing from the first row lowers the spin by
  `1/2` relative to `μ`; removing from the second row raises it. So the one-box Pieri
  shift `λ ↦ λ + □` (`pieri-photon-shift`) is the spin selection rule `j ↦ j ± 1/2`.

Pure combinatorics of Young diagrams: no ring, no `q`.
-/

namespace QOU.Mathlib

open YoungDiagram

/-- Twice the spin of a shape with at most two rows: `μ₁ − μ₂`. -/
def twiceSpin (μ : YoungDiagram) : ℤ := (μ.rowLen 0 : ℤ) - μ.rowLen 1

/-- **Spin selection rule for one box.** If `μ` has at most two rows and `λ` is `μ` with a
corner removed, then `twiceSpin μ = twiceSpin λ + 1` (the corner was in row 0) or
`twiceSpin μ = twiceSpin λ − 1` (it was in row 1). -/
theorem twiceSpin_of_eraseCorner {μ lam : YoungDiagram} (hμ : μ.colLen 0 ≤ 2) {c : ℕ × ℕ}
    (hc : IsCornerCell μ c) (he : eraseCorner μ c hc = lam) :
    twiceSpin μ = twiceSpin lam + 1 ∨ twiceSpin μ = twiceSpin lam - 1 := by
  obtain ⟨a, b⟩ := c
  have hrow := (corner_iff μ a b).1 hc
  have ha : a < 2 := by
    have hmem : (a, 0) ∈ μ := μ.up_left_mem le_rfl (Nat.zero_le b) hc.1
    have := YoungDiagram.mem_iff_lt_colLen.1 hmem
    omega
  have h0 := rowLen_eraseCorner μ a b hc 0
  have h1 := rowLen_eraseCorner μ a b hc 1
  rw [he] at h0 h1
  unfold twiceSpin
  rcases (show a = 0 ∨ a = 1 by omega) with rfl | rfl
  · simp only [if_true, show (1 : ℕ) ≠ 0 from one_ne_zero, if_false] at h0 h1
    left
    rw [h0, h1]
    have : 1 ≤ μ.rowLen 0 := by omega
    push_cast [Nat.cast_sub this]
    ring
  · simp only [show (0 : ℕ) ≠ 1 from zero_ne_one, if_false, if_true] at h0 h1
    right
    rw [h0, h1]
    have : 1 ≤ μ.rowLen 1 := by omega
    push_cast [Nat.cast_sub this]
    ring

end QOU.Mathlib
