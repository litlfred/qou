import MathlibExt.CoxeterChamber.Tits
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Data.Real.Basic
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.EqOfSmulEq

/-!
# Reflection groups on proper metric spaces, and components of invariant open sets

Archimedean step: T3 `dist_le`
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem Metric Set

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable {X : Type*} [MetricSpace X] [MulAction W X] (l : B → X → ℝ)

variable {cs l} {c : B → B → ℝ}

namespace IsReflectionAction

/-- Folding onto the chamber does not increase distances. -/
theorem dist_le (h : IsReflectionAction cs l c)
    {x y : X} (hx : x ∈ chamber l) (hy : y ∈ chamber l) (n : ℕ) :
    ∀ w : W, cs.length w = n → dist x y ≤ dist x (w • y) := by
  induction n with
  | zero =>
    intro w hw
    rw [cs.length_eq_zero_iff] at hw
    rw [hw, one_smul]
  | succ n ih =>
    intro w hw
    have hne : w ≠ 1 := by rintro rfl; simp at hw
    obtain ⟨s, hs⟩ := cs.exists_leftDescent_of_ne_one hne
    have hlen := cs.isLeftDescent_iff.1 hs
    have e1 := nonneg_of_not_isLeftDescent cs h.ne_zero h.neg h.add h.symm h.cheb_nonneg hy
      (cs.isLeftDescent_iff_not_isLeftDescent_mul.1 hs)
    have e2 := h.fold s x _ (hx s) e1
    rw [← mul_smul, cs.simple_mul_simple_cancel_left] at e2
    exact (ih (cs.simple s * w) (by omega)).trans e2

end IsReflectionAction

end MathlibExt.CoxeterChamber
