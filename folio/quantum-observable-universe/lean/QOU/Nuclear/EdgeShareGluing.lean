import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Invertible
import Mathlib.Tactic.LinearCombination
import QOU.Nuclear.EdgeLinkClosureShare

/-!
# The TF edge rule: gluing derives the affine form in the cell counts

Issue qou#12781, follow-up to qou#12610 / PR 12667. Audit
`docs/audits/2026-12-07-tf-edge-share-gluing.md`. The real-analytic half (the angle fraction is
no trace value) is `QOU/Transcendental/Nuclear/EdgeShareTraceNoGo.lean`.

`EdgeShareLogAffineInClosure L a b` (reading TF) says the log edge share is affine in a closed
fraction `φ`. If the edge weight is multiplicative over the cells around the edge (the
Turaev–Viro gluing rule), the log share is affine in the cell *counts*,
`L t o = a + t·x + o·y`, and closing the link fixes only `2x + 2y = b − a`. The closed fraction is
the count fraction `(t + o)/4` exactly when `2x = 2y` (`countForm_iff`), and then the rule is an
instance of the class (`gluing_eq_affine_count`). Gluing derives the affine form; it does not fix
the split between cell types. The count-threshold rule L1 is not glued (`threshold_not_glued`).

Over a commutative ring, division-free (`4` enters only as an `Invertible` unit). No measured
value appears.
-/

namespace QOU.Nuclear.EdgeShareGluing

open QOU.Nuclear.EdgeLinkClosureShare

/-! ## §1 Gluing: multiplicative cell factors give the affine form in the cell counts -/

section Gluing

variable {K : Type*} [CommRing K]

/-- Gluing hypothesis, log form: the log edge share of an edge with `t` tetrahedra and `o`
octahedra present is the open value `a` plus one log factor `x` per tetrahedron and `y` per
octahedron. This is what a multiplicative (Turaev–Viro-type) gluing of cell weights gives. -/
structure CellGluing (L : ℕ → ℕ → K) (a x y : K) : Prop where
  log_additive : ∀ t o : ℕ, L t o = a + t * x + o * y

variable {L : ℕ → ℕ → K} {a x y : K}

/-- The closed link of an FCC edge has two tetrahedra and two octahedra: closing it fixes the
sum `2x + 2y` only. -/
theorem closed_value (h : CellGluing L a x y) : L 2 2 = a + (2 * x + 2 * y) := by
  rw [h.log_additive]; push_cast; ring

/-- Gluing gives the count fraction `k/4` (division-free: `4 (L − a) = k (L₂₂ − a)`) on every
class exactly when the tetrahedral and octahedral factors agree up to 2-torsion. -/
theorem countForm_iff (h : CellGluing L a x y) :
    (∀ t o : ℕ, 4 * (L t o - a) = ((t : K) + o) * (L 2 2 - a)) ↔ 2 * x = 2 * y := by
  constructor
  · intro hc
    have h10 := hc 1 0
    rw [h.log_additive, h.log_additive] at h10
    push_cast at h10
    linear_combination h10
  · intro hxy t o
    rw [h.log_additive, h.log_additive]
    push_cast
    linear_combination ((t : K) - o) * hxy

/-- With `4` invertible and equal cell factors, the glued rule is the affine rule of
`EdgeShareLogAffineInClosure` evaluated at the count fraction `(t + o)/4`. -/
theorem gluing_eq_affine_count [Invertible (4 : K)] (h : CellGluing L a x y) (hxy : x = y)
    (t o : ℕ) : L t o = a + (((t : K) + o) * ⅟(4 : K)) * (L 2 2 - a) := by
  have h4 : (4 : K) * ⅟(4 : K) = 1 := mul_invOf_self _
  rw [h.log_additive, h.log_additive, hxy]
  push_cast
  linear_combination (-((t : K) + o) * y) * h4

/-- **The count-threshold rule L1 (`OneCellEdgeShareRule`) is not glued.** A rule that gives the
same log share to `t = 0` and `t = 1` tetrahedra, for some fixed octahedron count, but a
different one to `t = 2`, has no multiplicative cell factors: from `L 0 o = L 1 o` gluing
forces `x = 0`, hence `L 2 o = L 0 o`. -/
theorem threshold_not_glued (h : CellGluing L a x y) (o : ℕ) (h01 : L 0 o = L 1 o) :
    L 2 o = L 0 o := by
  rw [h.log_additive, h.log_additive] at h01 ⊢
  push_cast at h01 ⊢
  linear_combination -2 * h01

/-- The affine rule itself is an instance of the class: the class constrains only the
reading of `φ`, which §2–§3 test. -/
instance affine_instance (a b : K) [LinearOrder K] [IsStrictOrderedRing K] :
    EdgeShareLogAffineInClosure (fun φ : K => a + φ * (b - a)) a b :=
  ⟨fun _ => rfl⟩

end Gluing

end QOU.Nuclear.EdgeShareGluing
