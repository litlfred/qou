import MathlibExt.CoxeterChamber.Tits
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Data.Real.Basic

/-!
# Reflection groups on proper metric spaces, and components of invariant open sets

Archimedean step: T3 `smul_eq`
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem Metric Set

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable {X : Type*} [MetricSpace X] [MulAction W X] (l : B → X → ℝ)

/-- The closed chamber: the points where every wall function is non-negative. -/
def chamber : Set X := {x | ∀ i, 0 ≤ l i x}

/-- A Coxeter group acts on a metric space by isometries, the simple reflections act on the wall
functions by the formulas of Tits, and a reflection takes a point of its positive side away from the
other points of that side. -/
structure IsReflectionAction (c : B → B → ℝ) : Prop where
  ne_zero : ∀ i j, M i j ≠ 0
  neg : ∀ i x, l i (cs.simple i • x) = -l i x
  add : ∀ i j x, i ≠ j → l i (cs.simple j • x) = l i x + c i j * l j x
  symm : ∀ i j, c i j = c j i
  cheb_nonneg : ∀ i j k, i ≠ j → k ≤ M i j → 0 ≤ cheb (c i j) k
  fix : ∀ i x, l i x = 0 → cs.simple i • x = x
  continuous : ∀ i, Continuous (l i)
  isometry : ∀ (w : W) (x y : X), dist (w • x) (w • y) = dist x y
  fold : ∀ i x y, 0 ≤ l i x → 0 ≤ l i y → dist x y ≤ dist x (cs.simple i • y)
  fold_lt : ∀ i x y, 0 < l i x → 0 < l i y → dist x y < dist x (cs.simple i • y)

variable {cs l} {c : B → B → ℝ}

namespace IsReflectionAction

/-- A group element that maps a point of the chamber into the chamber fixes it, and is a product of
reflections in walls through it. -/
theorem smul_eq (h : IsReflectionAction cs l c)
    {x : X} (hx : x ∈ chamber l) {w : W} (hw : w • x ∈ chamber l) :
    w • x = x ∧ w ∈ Subgroup.closure (cs.simple '' {i | l i x = 0}) :=
  smul_eq_and_mem_closure cs h.ne_zero h.neg h.add h.symm h.cheb_nonneg h.fix hx _ w rfl hw

end IsReflectionAction

end MathlibExt.CoxeterChamber
