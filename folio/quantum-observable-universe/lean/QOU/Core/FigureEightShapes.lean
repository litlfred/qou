import QOU.Core.FigureEightCusp
import QOU.Core.AngledGluingProduct

/-!
# The shapes of the figure-eight knot complement

`figGluing` glues two tetrahedra to the complement of the figure-eight knot. Give each pair of opposite edges of a tetrahedron a unit of a
commutative ring `R`, so that the three units of one tetrahedron are `z`, `1 / (1 - z)` and `1 - 1 / z`. The theorem `complete_iff` says when these
units are the shapes of a complete structure: the product around an edge is `1` and the curve `cuspL` has no holonomy exactly when both tetrahedra
have the same shape `z`, and `z ^ 2 - z + 1 = 0`.

**Why.** The curve `cuspL` cuts off one corner of each tetrahedron, one on its left and one on its right. So it has no holonomy exactly when these two corners
have the same parameter, and then the two tetrahedra have the same shape. Write `z'` and `z''` for the other two
parameters. Six corners meet at the edge: `z`, `z''`, `z''` from one tetrahedron and `z'`, `z`, `z` from the other. Since `z z' z'' = -1`, the product is
`z / z'`. So it is `1` exactly when `z = 1 / (1 - z)`.

The equations at the other edge and along the other curves then hold too (`edgeProd_figGluing`, `curve_figGluing`).

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Chapter 4.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations

/-- The holonomy of the curve `cuspL`: the difference of the parameters at two corners. -/
theorem eval_cuspL {M : Type*} [AddCommGroup M] (x : Fin 2 × Fin 3 → M) : cuspL.eval (linkCochain x) = x (0, 2) - x (1, 2) := by
  have h0 : sideKey ((linkSides figGluing_wellFormed).exit (!cuspL.turns 0) (walk (linkSides figGluing_wellFormed).move cuspL.start cuspL.turns 0)).1 =
      (0, 2) := by decide
  have h1 : sideKey ((linkSides figGluing_wellFormed).exit (!cuspL.turns 1) (walk (linkSides figGluing_wellFormed).move cuspL.start cuspL.turns 1)).1 =
      (1, 2) := by decide
  rw [Sides.Curve.eval, Sides.period, show cuspL.length = 2 from rfl, Finset.sum_range_succ, Finset.sum_range_one]
  simp only [Sides.arc, linkCochain, h0, h1]
  rw [show sgn (cuspL.turns 0) = 1 from rfl, show sgn (cuspL.turns 1) = -1 from rfl, one_smul, neg_smul, one_smul, sub_eq_add_neg]

/-- The curve `cuspL` as a closed normal curve with two segments. -/
theorem exists_curveL : ∃ s : ℕ → Seg 2, IsClosedCurve figGluing s 2 ∧
    ∀ {M : Type*} [AddCommGroup M] (x : Fin 2 × Fin 3 → M), holonomy x s 2 = x (0, 2) - x (1, 2) := by
  obtain ⟨s, hs, hj⟩ := exists_curve figGluing_wellFormed (d := (0, 0, 2)) (by decide) (b := fun j => decide (j = 0)) (N := 2) (by decide) (by decide)
  refine ⟨s, hs, fun x => ?_⟩
  rw [holonomy, Finset.sum_range_succ, Finset.sum_range_one, hj 0 (by decide), hj 1 (by decide), segOf_turn, segOf_turn, segOf_corner, segOf_corner,
    show sideKey (exitSide (!decide (0 = 0)) (walk (step figGluing) (0, 0, 2) (fun j => decide (j = 0)) 0)) = (0, 2) by decide,
    show sideKey (exitSide (!decide (1 = 0)) (walk (step figGluing) (0, 0, 2) (fun j => decide (j = 0)) 1)) = (1, 2) by decide,
    show sgn (decide (0 = 0)) = 1 from rfl, show sgn (decide (1 = 0)) = -1 from rfl, one_smul, neg_smul, one_smul, sub_eq_add_neg]

/-- The product around the edge of the flag `(0, 0, 1)`. -/
theorem edgeProd_first {M : Type*} [CommMonoid M] (x : Fin 2 × Fin 3 → M) :
    edgeProd figGluing x (0, 0, 1) = x (0, 0) * x (0, 2) ^ 2 * (x (1, 1) * x (1, 0) ^ 2) := by
  have k : ∀ j : Fin 6, edgeKey (figGluing.next^[j] (0, 0, 1)) = ![(0, 0), (1, 0), (0, 2), (1, 1), (0, 2), (1, 0)] j := by decide
  rw [edgeProd, minimalPeriod_figGluing (by decide), ← Fin.prod_univ_eq_prod_range (fun j => x (edgeKey (figGluing.next^[j] (0, 0, 1)))) 6]
  simp only [k, Fin.prod_univ_six]
  show x (0, 0) * x (1, 0) * x (0, 2) * x (1, 1) * x (0, 2) * x (1, 0) = _
  rw [pow_two, pow_two]
  ac_rfl

variable {R : Type*} [CommRing R]

/-- **The shapes of the complete structure** on the complement of the figure-eight knot, over a commutative ring: the edge equation and the equation of the
curve `cuspL` hold exactly when both tetrahedra have the same shape `z`, and `z ^ 2 - z + 1 = 0`. -/
theorem complete_iff {x : Fin 2 × Fin 3 → Rˣ} (hx : ∀ i c, (1 - (x (i, c) : R)) * x (i, c + 1) = 1) :
    (edgeProd figGluing x (0, 0, 1) = 1 ∧ cuspL.eval (linkCochain fun e => Additive.ofMul (x e)) = 0) ↔
      x (1, 0) = x (0, 0) ∧ (x (0, 0) : R) ^ 2 - x (0, 0) + 1 = 0 := by
  have h0 : ∀ i, (1 - (x (i, 0) : R)) * x (i, 1) = 1 := fun i => hx i 0
  have h1 : ∀ i, (1 - (x (i, 1) : R)) * x (i, 2) = 1 := fun i => hx i 1
  have h2 : ∀ i, (1 - (x (i, 2) : R)) * x (i, 0) = 1 := fun i => hx i 2
  have h3 : ∀ i, (x (i, 0) : R) * x (i, 1) * x (i, 2) = -1 := fun i => by linear_combination -h2 i - (x (i, 0) : R) * h1 i
  rw [eval_cuspL, sub_eq_zero, edgeProd_first]
  constructor
  · rintro ⟨e, c⟩
    have c' : (x (0, 2) : R) = x (1, 2) := congrArg (fun u => ((Additive.toMul u : Rˣ) : R)) c
    have a : (x (1, 0) : R) = x (0, 0) := by
      linear_combination (-(x (1, 0) : R)) * h2 0 + (x (0, 0) : R) * h2 1 + (x (0, 0) : R) * x (1, 0) * (-c')
    have b : (x (1, 1) : R) = x (0, 1) := by
      linear_combination (-(x (1, 1) : R)) * h0 0 + (x (0, 1) : R) * h0 1 + (x (0, 1) : R) * x (1, 1) * a
    have e' : (x (0, 0) : R) * x (0, 2) ^ 2 * (x (1, 1) * x (1, 0) ^ 2) = 1 := by
      simpa only [Units.val_mul, Units.val_pow_eq_pow_val, Units.val_one] using congrArg Units.val e
    rw [b, a] at e'
    have d : (x (0, 1) : R) = x (0, 0) := by
      linear_combination -(x (0, 1) : R) * e' + ((x (0, 0) : R) ^ 2 * x (0, 1) * x (0, 2) - x (0, 0)) * h3 0
    exact ⟨Units.ext a, by have := h0 0; rw [d] at this; linear_combination -this⟩
  · rintro ⟨a, q⟩
    have b : ∀ i, x (i, 0) = x (0, 0) → (x (i, 1) : R) = x (0, 0) ∧ (x (i, 2) : R) = x (0, 0) := fun i hi => by
      have e1 : (x (i, 1) : R) = x (0, 0) := by
        have := h0 i; rw [hi] at this
        linear_combination (x (0, 0) : R) * this + (x (i, 1) : R) * q
      refine ⟨e1, ?_⟩
      have := h1 i; rw [e1] at this
      linear_combination (x (0, 0) : R) * this + (x (i, 2) : R) * q
    obtain ⟨b0, c0⟩ := b 0 rfl
    obtain ⟨b1, c1⟩ := b 1 a
    refine ⟨Units.ext ?_, congrArg Additive.ofMul (Units.ext (c0.trans c1.symm))⟩
    push_cast
    rw [c0, b1, a]
    linear_combination ((x (0, 0) : R) + 1) * ((x (0, 0) : R) ^ 3 - 1) * q

end QOU.Core.FigureEightComplement
