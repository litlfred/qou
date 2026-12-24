import QOU.Core.IdealGluingCombinatorics
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# QOU.Core.OctahedralGluing — the octahedral decomposition of a link diagram, as face pairings

A link diagram with `N` crossings is recorded by its **half-edges**: at the crossing `c` the
half-edges `(c, 0), (c, 1), (c, 2), (c, 3)` leave in anticlockwise order, the under-strand
through `0, 2` and the over-strand through `1, 3` (planar-diagram convention), and `opp` is the
involution that exchanges the two ends of every segment (`Diagram`).

D. Thurston's octahedral decomposition puts an ideal octahedron at every crossing: its top
vertex `T` is on the over-strand, its bottom vertex `B` on the under-strand, and its four
equatorial vertices `e₀, …, e₃` are at the four half-edges. The axis `TB` cuts it into four
tetrahedra, one for each corner: the corner `(c, k)` between the half-edges `k` and `k + 1` has
the vertices

  `0 ↦ B`, `1 ↦ T`, `2 ↦ e_k`, `3 ↦ e_{k+1}`.

The faces are glued as follows (Garoufalidis–Yoon, arXiv 2411.03801, §3.1):

* **inside an octahedron**: neighbouring corners share the face `T B e_{k+1}`;
* **along a segment**: on each side of the segment that joins the half-edges `(c, j)` and
  `(c', j')`, a face of one octahedron is glued to a face of the other. It is the upper face
  (with `T`) at an end where the segment passes over, and the lower face (with `B`) at an end
  where it passes under. The apex goes to the apex and types of edges are respected: `e` at an
  under half-edge spans the O-edges, `e` at an over half-edge spans the U-edges. So `e_j` goes to
  the equatorial vertex of the same kind.

In vertex labels every gluing is one transposition: `(0 1)` along a segment that changes from
over to under, `(2 3)` in every other case. Hence each is odd, and the face pairing is
well-formed for **every** diagram (`Diagram.octGluing_wellFormed`): the octahedra glue to an
oriented space. Finite combinatorics; no ring and no field.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics

/-- **A link diagram by its half-edges**: `(c, k)` is the `k`-th half-edge at the crossing `c`,
anticlockwise, with the under-strand through `0, 2` and the over-strand through `1, 3`. `opp`
exchanges the two ends of each segment. -/
structure Diagram (N : ℕ) where
  /-- The other end of the segment. -/
  opp : Fin N × Fin 4 → Fin N × Fin 4
  /-- Going to the other end twice returns. -/
  opp_opp : ∀ d, opp (opp d) = d

/-- The outer face of a corner that is glued across a half-edge `j`: the upper face, opposite
`B = 0`, if `j` is on the over-strand, the lower face, opposite `T = 1`, if it is on the
under-strand. -/
def outerFace (j : Fin 4) : Fin 4 := ![1, 0, 1, 0] j

namespace Diagram

variable {N : ℕ} (D : Diagram N)

/-- The corner and face reached by crossing the segment at `(c, j)`, on its anticlockwise side:
the corner `(c, j)` faces the corner `(c', j' - 1)`. -/
def acrossLeft (c : Fin N) (j : Fin 4) : (Fin N × Fin 4) × Fin 4 :=
  (((D.opp (c, j)).1, (D.opp (c, j)).2 - 1), outerFace (D.opp (c, j)).2)

/-- The same on the clockwise side: the corner `(c, j - 1)` faces the corner `(c', j')`. -/
def acrossRight (c : Fin N) (j : Fin 4) : (Fin N × Fin 4) × Fin 4 :=
  (D.opp (c, j), outerFace (D.opp (c, j)).2)

/-- The face glued to face `f` of the corner `x = (c, k)`. -/
def cornerPartner (x : Fin N × Fin 4) (f : Fin 4) : (Fin N × Fin 4) × Fin 4 :=
  if f = 2 then ((x.1, x.2 + 1), 3)
  else if f = 3 then ((x.1, x.2 - 1), 2)
  else if f = outerFace x.2 then D.acrossLeft x.1 x.2
  else D.acrossRight x.1 (x.2 + 1)

/-- The vertex correspondence: `(0 1)` where the segment changes between over and under, and
`(2 3)` otherwise. -/
def cornerPerm (x : Fin N × Fin 4) (f : Fin 4) : Fin 4 → Fin 4 :=
  if f = 2 ∨ f = 3 ∨ (D.cornerPartner x f).2 = f then ![0, 1, 3, 2] else ![1, 0, 2, 3]

theorem outerFace_ne_two : ∀ j, outerFace j ≠ 2 := by decide

theorem outerFace_ne_three : ∀ j, outerFace j ≠ 3 := by decide

theorem outerFace_sub_one : ∀ j, outerFace j ≠ outerFace (j - 1) := by decide

theorem outerFace_add_one : ∀ k f, f ≠ 2 → f ≠ 3 → f ≠ outerFace k → outerFace (k + 1) = f := by
  decide

theorem cornerPartner_left (c : Fin N) (k : Fin 4) :
    D.cornerPartner (c, k) (outerFace k) = D.acrossLeft c k := by
  rw [cornerPartner, if_neg (outerFace_ne_two k), if_neg (outerFace_ne_three k), if_pos rfl]

theorem cornerPartner_right (c : Fin N) (k f : Fin 4) (h2 : f ≠ 2) (h3 : f ≠ 3)
    (hf : f ≠ outerFace k) : D.cornerPartner (c, k) f = D.acrossRight c (k + 1) := by
  rw [cornerPartner, if_neg h2, if_neg h3, if_neg hf]

theorem cornerPartner_ne (x : Fin N × Fin 4) (f : Fin 4) : D.cornerPartner x f ≠ (x, f) := by
  obtain ⟨c, k⟩ := x
  intro h
  by_cases h2 : f = 2
  · subst h2; simp [cornerPartner] at h
  by_cases h3 : f = 3
  · subst h3; simp [cornerPartner] at h
  by_cases hf : f = outerFace k
  · subst hf
    rw [cornerPartner_left] at h
    have h1 : (D.opp (c, k)).2 - 1 = k := congrArg (fun p => p.1.2) h
    have h4 : outerFace (D.opp (c, k)).2 = outerFace k := congrArg Prod.snd h
    exact outerFace_sub_one _ (by rw [h1]; exact h4)
  · rw [cornerPartner_right D c k f h2 h3 hf] at h
    have h1 : (D.opp (c, k + 1)).2 = k := congrArg (fun p => p.1.2) h
    have h4 : outerFace (D.opp (c, k + 1)).2 = f := congrArg Prod.snd h
    exact hf (by rw [← h4, h1])

theorem cornerPartner_partner (x : Fin N × Fin 4) (f : Fin 4) :
    D.cornerPartner (D.cornerPartner x f).1 (D.cornerPartner x f).2 = (x, f) := by
  obtain ⟨c, k⟩ := x
  by_cases h2 : f = 2
  · subst h2; simp [cornerPartner]
  by_cases h3 : f = 3
  · subst h3; simp [cornerPartner]
  by_cases hf : f = outerFace k
  · subst hf
    have hb := D.opp_opp (c, k)
    rw [cornerPartner_left, acrossLeft]
    generalize D.opp (c, k) = d at hb ⊢
    obtain ⟨c', j⟩ := d
    rw [cornerPartner_right D c' (j - 1) (outerFace j) (outerFace_ne_two j)
      (outerFace_ne_three j) (outerFace_sub_one j), acrossRight, sub_add_cancel, hb]
  · have hb := D.opp_opp (c, k + 1)
    rw [cornerPartner_right D c k f h2 h3 hf, acrossRight]
    generalize D.opp (c, k + 1) = d at hb ⊢
    obtain ⟨c', j⟩ := d
    rw [cornerPartner_left, acrossLeft, hb]
    simp only [add_sub_cancel_right, outerFace_add_one k f h2 h3 hf]

/-- Crossing an outer face leads to an outer face. -/
theorem cornerPartner_outer (x : Fin N × Fin 4) (f : Fin 4) (h2 : f ≠ 2) (h3 : f ≠ 3) :
    (D.cornerPartner x f).2 = 0 ∨ (D.cornerPartner x f).2 = 1 := by
  have hout : ∀ j, outerFace j = 0 ∨ outerFace j = 1 := by decide
  obtain ⟨c, k⟩ := x
  by_cases hf : f = outerFace k
  · subst hf; rw [cornerPartner_left]; exact hout _
  · rw [cornerPartner_right D c k f h2 h3 hf]; exact hout _

/-- The vertex correspondence sends the opposite vertex to the opposite vertex. -/
theorem cornerPerm_opposite (x : Fin N × Fin 4) (f : Fin 4) :
    D.cornerPerm x f f = (D.cornerPartner x f).2 := by
  by_cases h2 : f = 2
  · subst h2; simp [cornerPerm, cornerPartner]
  by_cases h3 : f = 3
  · subst h3; simp [cornerPerm, cornerPartner]
  have hv := D.cornerPartner_outer x f h2 h3
  have key : ∀ f g : Fin 4, f ≠ 2 → f ≠ 3 → g = 0 ∨ g = 1 →
      (if f = 2 ∨ f = 3 ∨ g = f then ![0, 1, 3, 2] else ![1, 0, 2, 3] : Fin 4 → Fin 4) f = g := by
    decide
  exact key f _ h2 h3 hv

/-- The partner's correspondence is the same transposition, so it undoes the first. -/
theorem cornerPerm_partner (x : Fin N × Fin 4) (f : Fin 4) :
    D.cornerPerm (D.cornerPartner x f).1 (D.cornerPartner x f).2 = D.cornerPerm x f := by
  by_cases h2 : f = 2
  · subst h2; simp [cornerPerm, cornerPartner]
  by_cases h3 : f = 3
  · subst h3; simp [cornerPerm, cornerPartner]
  have hv := D.cornerPartner_outer x f h2 h3
  have hb : (D.cornerPartner (D.cornerPartner x f).1 (D.cornerPartner x f).2).2 = f :=
    congrArg Prod.snd (D.cornerPartner_partner x f)
  have key : ∀ f g : Fin 4, f ≠ 2 → f ≠ 3 → g = 0 ∨ g = 1 →
      (if g = 2 ∨ g = 3 ∨ f = g then ![0, 1, 3, 2] else ![1, 0, 2, 3] : Fin 4 → Fin 4) =
        if f = 2 ∨ f = 3 ∨ g = f then ![0, 1, 3, 2] else ![1, 0, 2, 3] := by
    decide
  unfold cornerPerm
  rw [hb]
  exact key f _ h2 h3 hv

theorem cornerPerm_involutive (x : Fin N × Fin 4) (f m : Fin 4) :
    D.cornerPerm x f (D.cornerPerm x f m) = m := by
  unfold cornerPerm; split_ifs <;> revert m <;> decide

theorem inversions_cornerPerm (x : Fin N × Fin 4) (f : Fin 4) :
    inversions (D.cornerPerm x f) % 2 = 1 := by
  unfold cornerPerm; split_ifs <;> decide

/-- **The octahedral decomposition of a diagram**, as a face pairing of `4 N` ideal tetrahedra:
the corner `(c, k)` is the tetrahedron number `4 c + k`. -/
def octGluing : Gluing (N * 4) where
  partner i f :=
    let p := D.cornerPartner (finProdFinEquiv.symm i) f
    (finProdFinEquiv p.1, p.2)
  perm i f := D.cornerPerm (finProdFinEquiv.symm i) f

/-- **The octahedral decomposition is well-formed for every diagram**: faces are glued in pairs,
no face to itself, and every gluing reverses orientation. -/
theorem octGluing_wellFormed : D.octGluing.WellFormed := by
  refine ⟨fun i f h => ?_, fun i f => ?_, fun i f => ?_, fun i f m => ?_, fun i f => ?_⟩
  · refine D.cornerPartner_ne (finProdFinEquiv.symm i) f ?_
    simp only [octGluing, Prod.mk.injEq] at h
    exact Prod.ext ((Equiv.eq_symm_apply _).2 h.1) h.2
  · simp only [octGluing, Equiv.symm_apply_apply, D.cornerPartner_partner,
      Equiv.apply_symm_apply]
  · exact D.cornerPerm_opposite _ f
  · simp only [octGluing, Equiv.symm_apply_apply, D.cornerPerm_partner, D.cornerPerm_involutive]
  · exact D.inversions_cornerPerm _ f

end Diagram

end QOU.Core.OctahedralGluing
