import BraidKnotOctonion.Topology.OneLoop.TriangulationMoveExample

/-!
# The figure-eight knot by three tetrahedra needs a third

The triangulation of the figure-eight knot by two tetrahedra has the shape parameters `w`, `w`
with `w² - w + 1 = 0`. All three new tetrahedra of its 2–3 move have the shape parameter
`w² = w - 1`, and `1 - w² = 2 - w` divides `3`.

* `exists_figThree_solution`: if `3` is a unit, a chain of a new numbering and a 2–3 move leads
  from the two tetrahedra to three tetrahedra, and twice the 1-loop invariant is again `1 - 2 w`.
* `isUnit_three_of_twoThree`: if the 2–3 move has shape parameters at all, `3` is a unit.

So in a ring without `1/3` a 2–3 move can be impossible, although the gluing equations before the
move have a solution. The 0–2 move of `exists_figOpen_solution` needs no such hypothesis.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing
  QOU.Core.RileyIdealTriangulations OneLoop

variable {A : Type*} [CommRing A]

/-- The meridian loop of the figure-eight knot, with the other numbers of the vertices. -/
def figTurnedLoop : Loop figTurnedGluing where
  start := (0, 0, 1)
  word := [false, true]
  start_ne := by decide
  closed := by decide +kernel

/-- The solution of the figure-eight knot, with the other numbers of the vertices. -/
def figTurnedSolution {w : Aˣ} (hw : (w : A) * w - w + 1 = 0) : CuspedSolution A where
  size := 2
  tri := figTurnedTriangulation
  shape _ := w
  isShape := fig_isShape hw
  edges I := fig_solves (k := 1) hw (by revert I; decide +kernel)
  loop := figTurnedLoop
  curve := fig_solves (k := 0) hw (by decide +kernel)

theorem figTurned_count : ∀ s : Side 2, figLoop.count (relabelSide (Equiv.refl (Fin 2))
    ![1, Equiv.swap 0 2 * Equiv.swap 1 3] s) = figTurnedLoop.count s := by decide +kernel

theorem figTurned_move {w : Aˣ} (hw : (w : A) * w - w + 1 = 0) :
    CuspedSolution.Move (figSolution hw) (figTurnedSolution hw) :=
  .relabel (figSolution hw) (figTurnedSolution hw) (Equiv.refl _) _ 0 fig_relabel
    (fun _ _ => rfl) figTurned_count

/-- `1 + w` as a unit, when `3` has the inverse `c`. -/
def figThreeUnit {w : Aˣ} {c : A} (hw : (w : A) * w - w + 1 = 0) (hc : 3 * c = 1) : Aˣ where
  val := 1 + w
  inv := (2 - w) * c
  val_inv := by linear_combination hc - c * hw
  inv_val := by linear_combination hc - c * hw

/-- The shape parameters of the three tetrahedra: `w²`, `(1 + w) / 3` and `1 + w`. -/
def figThreeShape {w : Aˣ} {c : A} (hw : (w : A) * w - w + 1 = 0) (hc : 3 * c = 1)
    (p : Fin 3 × Fin 3) : Aˣ :=
  ![w * w, figThreeUnit hw hc * ⟨c, 3, by linear_combination hc, hc⟩, figThreeUnit hw hc] p.2

theorem figThree_isShape {w : Aˣ} {c : A} (hw : (w : A) * w - w + 1 = 0) (hc : 3 * c = 1) :
    OneLoop.IsShape (figThreeShape hw hc) := by
  intro i q
  fin_cases q
  · change (1 - (w : A) * w) * ((1 + w) * c) = 1
    linear_combination hc - ((1 + w) * c + c) * hw
  · change (1 - (1 + (w : A)) * c) * (1 + w) = 1
    linear_combination (-c) * hw - (w : A) * hc
  · change (1 - (1 + (w : A))) * (w * w) = 1
    linear_combination (-(w : A) - 1) * hw

/-- **The figure-eight knot by three tetrahedra**, when `3` is a unit. -/
theorem exists_figThree_solution {w : Aˣ} {c : A} (hw : (w : A) * w - w + 1 = 0)
    (hc : 3 * c = 1) : ∃ S : CuspedSolution A, S.size = 3 ∧
      Relation.EqvGen CuspedSolution.Move (figSolution hw) S ∧ S.HasOneLoop (1 - 2 * w) := by
  have hx := figThree_isShape hw hc
  have hK : ∀ (k : Fin 0) (q : Fin 3),
      figThreeShape hw hc (finSumFinEquiv (m := 0) (n := 3) (.inl k), q) = w := fun k => k.elim0
  have ht : TwoThree (fun _ _ => w) fun l q =>
      figThreeShape hw hc (finSumFinEquiv (m := 0) (n := 3) (.inr l), q) :=
    ⟨fun i => isShape_of (fig_isShape hw) i, fun _ => isShape_of hx _, fun _ => rfl⟩
  obtain ⟨L, hL⟩ := fig_twoThree.exists_loop figTurnedTriangulation.wellFormed
    figThreeTriangulation.wellFormed figTurnedLoop
  have he := (fig_twoThree.solves_edges_iff (x := fun _ => w) hK ht).1 (figTurnedSolution hw).edges
  have hl := (IsTwoThree.solves_curve_iff (x := fun _ => w) hx hK ht hL).1
    (figTurnedSolution hw).curve
  let S : CuspedSolution A := ⟨3, figThreeTriangulation, figThreeShape hw hc, hx, he, L, hl⟩
  have hm : Relation.EqvGen CuspedSolution.Move (figSolution hw) S :=
    .trans _ _ _ (.rel _ _ (figTurned_move hw))
      (.rel _ _ (.twoThree (figTurnedSolution hw) S _ _ fig_twoThree hK ht hL))
  refine ⟨S, rfl, hm, (CuspedSolution.hasOneLoop_iff_of_eqvGen hm _).1 ?_⟩
  exact ((figSolution hw).hasOneLoop_iff_twiceOneLoop _).2
    ⟨(0 : Fin 2), figFlat, figChoice.isFlattening, 1, by
      simp only [Units.val_one, Int.cast_one, one_mul]; exact fig_twiceOneLoop hw⟩

/-- **The 2–3 move of two tetrahedra of shape `w` needs `1/3`.** -/
theorem isUnit_three_of_twoThree {w : Aˣ} (hw : (w : A) * w - w + 1 = 0)
    {s : Fin 3 → Fin 3 → Aˣ} (h : TwoThree (fun _ _ => w) s) : IsUnit (3 : A) := by
  have h1 := (h.large 0).one
  have h2 := (h.large 0).two
  rw [h.axis 0] at h1 h2
  have e1 : (↑(w * w)⁻¹ : A) = -w :=
    Units.inv_eq_of_mul_eq_one_right (by push_cast; linear_combination (-(w : A) - 1) * hw)
  have h3 : (↑(s 0 1)⁻¹ : A) = 2 - w := by
    rw [h1]; push_cast; linear_combination -hw
  have h4 : (s 0 2 : A) = 1 + w := by rw [h2, e1]; ring
  have e : (3 : A) = (2 - w) * (1 + w) := by linear_combination hw
  rw [e]
  exact (h3 ▸ (s 0 1)⁻¹.isUnit).mul (h4 ▸ (s 0 2).isUnit)

end OneLoopTorsion
