import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.Independent
import QOU.Electromagnetism.ZeroModeReadingFree

/-!
# `FormCTwoLoopIndependence`: `two_loop_coefficient_free`

The statement of `prop:two-loop-coefficient-free` in one theorem. Its three clauses are
`existsUnique_window` with `coeff_injective` (part 1), `independent` (part 2), and the ring
statement `QOU.Electromagnetism.ZeroModeReadingFree.twoLoop_coeff_existsUnique` (part 3), in which
`T`, `H`, `h` are any elements of a commutative ring.

Archimedean step: T3 two_loop_coefficient_free
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

/-- **The two-loop coefficient is free.** For `q > 1`:
1. every `c ≥ 0` has exactly one coupling `α > 0` with `T α ≤ 1`, and a coupling fixes its
   coefficient;
2. the equation has a solution that satisfies the pinned two-loop value and one that does not;
3. over any commutative ring, for any `T H h`, every unit `α` solves the cleared relation
   `α (T + α H (1 - h² α) + c α²) = 1` for exactly one `c`. -/
theorem two_loop_coefficient_free {q : ℝ} (hq : 1 < q) :
    (∀ c : ℝ, 0 ≤ c → ∃! α : ℝ, (0 < α ∧ treeZero q * α ≤ 1) ∧ FixedPoint q c α) ∧
    (∀ c c' α : ℝ, 0 < α → FixedPoint q c α → FixedPoint q c' α → c = c') ∧
    ((∃ c α : ℝ, 0 ≤ c ∧ 0 < α ∧ treeZero q * α ≤ 1 ∧ FixedPoint q c α ∧ FormCPinned q α) ∧
      (∃ c α : ℝ, 0 ≤ c ∧ 0 < α ∧ treeZero q * α ≤ 1 ∧ FixedPoint q c α ∧
        ¬ FormCPinned q α)) ∧
    (∀ (R : Type) [CommRing R] (T H h α : R), IsUnit α →
      ∃! c : R, QOU.Electromagnetism.ZeroModeReadingFree.TwoLoop T H h c α) :=
  ⟨fun _ hc => existsUnique_window hq hc,
   fun _ _ _ hα h h' => coeff_injective hα h h',
   independent hq,
   fun _ _ _ _ _ _ hα => QOU.Electromagnetism.ZeroModeReadingFree.twoLoop_coeff_existsUnique hα⟩

end QOU.Archimedean.FormCTwoLoopIndependence
