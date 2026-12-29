import BraidKnotOctonion.OneLoop.FigureEight
import BraidKnotOctonion.Topology.OneLoop.TriangulationChain

set_option backward.isDefEq.respectTransparency false

/-!
# Moves of the triangulation of the figure-eight knot

These examples show that the definitions of the moves have instances.

* `fig_relabel`, `fig_twoThree`: with other numbers of the vertices, the triangulation of the figure-eight knot by two
  tetrahedra has a 2–3 move to a triangulation by three tetrahedra.
* `fig_zeroTwo`: it has a 0–2 move to a triangulation by four tetrahedra.
* `exists_figOpen_solution`: the solution and the meridian loop are carried through the 0–2 move, and the invariant of
  the triangulation by four tetrahedra has the same value `1 - 2 w` (twice the 1-loop invariant).
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations OneLoop

/-- An ideal triangulation from its tables. The number `vertex c` is the vertex of the link at the corner `c`, and
`rep` is a corner at each vertex. From each triangle of the link the path through the face `exit` visits all of them. -/
def triangulationOfTables {n m : ℕ} (G : Gluing n) (edge : Side n → Fin n) (vertex : Side n → Fin m)
    (rep : Fin m → Side n) (exit : Fin n × Fin 4 → Fin 4) (M N : ℕ) (hG : G.WellFormed)
    (h1 : ∀ p q : Fin n × Fin 4, ∃ m : Fin N,
      (fun p => ((cross G (p.1, p.2, exit p)).1, (cross G (p.1, p.2, exit p)).2.1))^[m] p = q)
    (h2 : ∀ p : Fin n × Fin 4, p.2 ≠ exit p) (h3 : ∀ c, edge (OneLoop.flip c) = edge c)
    (h4 : ∀ c : Side n, c.2.1 ≠ c.2.2 → edge (around G c) = edge c)
    (h5 : ∀ I, ∃ c : Side n, c.2.1 ≠ c.2.2 ∧ edge c = I)
    (h6 : ∀ c : Side n, c.2.1 ≠ c.2.2 → ∃ m : Fin M, (around G)^[m] c = rep (vertex c))
    (h7 : ∀ c : Side n, c.2.1 ≠ c.2.2 → ∃ m : Fin M, (around G)^[m] (rep (vertex c)) = c)
    (h8 : ∀ c c' : Side n, c.2.1 ≠ c.2.2 → c'.2.1 ≠ c'.2.2 → edge c = edge c' →
      vertex c = vertex c' ∨ vertex c = vertex (OneLoop.flip c'))
    (h9 : ∀ c : Side n, c.2.1 ≠ c.2.2 → vertex (around G c) = vertex c)
    (h10 : ∀ c : Side n, c.2.1 ≠ c.2.2 → vertex (OneLoop.flip c) ≠ vertex c) : Triangulation n where
  gluing := G
  edge := edge
  wellFormed := hG
  oneCusp p q := by
    obtain ⟨m, rfl⟩ := h1 p q
    generalize (m : ℕ) = m
    induction m with
    | zero => exact .refl
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      exact ih.tail ⟨_, h2 _, rfl⟩
  edgeFun := ⟨h3, h4⟩
  edge_surjective := h5
  exists_around c c' hc hc' e := by
    obtain ⟨m, hm⟩ := h6 c hc
    rcases h8 c c' hc hc' e with e | e
    · obtain ⟨m', hm'⟩ := h7 c' hc'
      exact ⟨m' + m, Or.inl (by rw [Function.iterate_add_apply, hm, e, hm'])⟩
    · obtain ⟨m', hm'⟩ := h7 (OneLoop.flip c') hc'.symm
      exact ⟨m' + m, Or.inr (by rw [Function.iterate_add_apply, hm, e, hm'])⟩
  not_reversed c hc m hm := h10 c hc (by rw [← hm, iterate_around_eq hG h9 hc])

/-! ### The 2–3 move -/

/-- The face pairing of the figure-eight knot, with other numbers of the vertices. -/
def figTurnedGluing : Gluing 2 where
  partner := ![![(1, 0), (1, 2), (1, 1), (1, 3)], ![(0, 0), (0, 2), (0, 1), (0, 3)]]
  perm := ![![![0, 1, 3, 2], ![3, 2, 0, 1], ![3, 0, 1, 2], ![2, 1, 0, 3]], ![![0, 1, 3, 2], ![1, 2, 3, 0], ![2, 3,
    1, 0], ![2, 1, 0, 3]]]

/-- The number of the edge at each corner. -/
def figTurnedEdge (s : Side 2) : Fin 2 :=
  ![![![0, 0, 0, 1], ![0, 0, 1, 0], ![0, 1, 0, 1], ![1, 0, 1, 0]], ![![0, 1, 0, 0], ![1, 0, 0, 1], ![0, 0, 0, 1],
    ![0, 1, 1, 0]]] s.1 s.2.1 s.2.2

/-- The number of the vertex of the link at each corner. -/
def figTurnedVertex (s : Side 2) : Fin 4 :=
  ![![![0, 0, 0, 1], ![2, 0, 3, 2], ![2, 1, 0, 1], ![3, 0, 3, 0]], ![![0, 1, 2, 2], ![3, 0, 2, 3], ![0, 0, 0, 3],
    ![0, 1, 1, 0]]] s.1 s.2.1 s.2.2

/-- A corner at each vertex of the link. -/
def figTurnedRep : Fin 4 → Side 2 := ![(0, 0, 1), (0, 0, 3), (0, 1, 0), (0, 1, 2)]

/-- The face through which a cycle through the triangles of the link leaves each triangle. -/
def figTurnedExit (p : Fin 2 × Fin 4) : Fin 4 := ![![1, 0, 1, 0], ![1, 2, 3, 0]] p.1 p.2

/-- **The ideal triangulation of the figure-eight knot, with other numbers of the vertices.** -/
def figTurnedTriangulation : Triangulation 2 :=
  triangulationOfTables figTurnedGluing figTurnedEdge figTurnedVertex figTurnedRep figTurnedExit 6 8
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
/-- The face pairing after the 2–3 move. -/
def figThreeGluing : Gluing 3 where
  partner := ![![(1, 1), (2, 0), (1, 3), (2, 2)], ![(2, 1), (0, 0), (2, 3), (0, 2)], ![(0, 1), (1, 0), (0, 3), (1,
    2)]]
  perm := ![![![1, 3, 0, 2], ![3, 0, 1, 2], ![0, 1, 3, 2], ![0, 1, 3, 2]], ![![1, 3, 0, 2], ![2, 0, 3, 1], ![0, 1,
    3, 2], ![0, 1, 3, 2]], ![![1, 2, 3, 0], ![2, 0, 3, 1], ![0, 1, 3, 2], ![0, 1, 3, 2]]]

/-- The number of the edge at each corner. -/
def figThreeEdge (s : Side 3) : Fin 3 :=
  ![![![0, 0, 1, 2], ![0, 0, 1, 1], ![1, 1, 0, 2], ![2, 1, 2, 0]], ![![0, 0, 2, 1], ![0, 0, 1, 2], ![2, 1, 0, 1],
    ![1, 2, 1, 0]], ![![0, 0, 1, 1], ![0, 0, 2, 1], ![1, 2, 0, 2], ![1, 1, 2, 0]]] s.1 s.2.1 s.2.2

/-- The number of the vertex of the link at each corner. -/
def figThreeVertex (s : Side 3) : Fin 6 :=
  ![![![0, 0, 1, 2], ![3, 0, 4, 4], ![4, 1, 0, 2], ![5, 1, 5, 0]], ![![0, 0, 2, 1], ![3, 0, 4, 2], ![5, 1, 0, 1],
    ![4, 5, 4, 0]], ![![0, 0, 1, 1], ![3, 0, 2, 4], ![4, 5, 0, 5], ![4, 1, 2, 0]]] s.1 s.2.1 s.2.2

/-- A corner at each vertex of the link. -/
def figThreeRep : Fin 6 → Side 3 := ![(0, 0, 1), (0, 0, 2), (0, 0, 3), (0, 1, 0), (0, 1, 2), (0, 3, 0)]

/-- The face through which a cycle through the triangles of the link leaves each triangle. -/
def figThreeExit (p : Fin 3 × Fin 4) : Fin 4 := ![![1, 0, 1, 0], ![3, 3, 0, 0], ![3, 3, 0, 2]] p.1 p.2

/-- **The ideal triangulation after the 2–3 move.** -/
def figThreeTriangulation : Triangulation 3 :=
  triangulationOfTables figThreeGluing figThreeEdge figThreeVertex figThreeRep figThreeExit 9 12
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
/-- The new numbers of the vertices of the second tetrahedron. -/
theorem fig_relabel : IsRelabel figTriangulation.gluing figTurnedTriangulation.gluing (Equiv.refl _)
    ![1, Equiv.swap 0 2 * Equiv.swap 1 3] 0 :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel⟩

/-- **A 2–3 move on the triangulation of the figure-eight knot.** -/
theorem fig_twoThree : IsTwoThree (K := Fin 0) figTurnedTriangulation.gluing figThreeTriangulation.gluing
    (finSumFinEquiv (m := 0) (n := 2)) (finSumFinEquiv (m := 0) (n := 3)) :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel⟩

/-! ### The 0–2 move -/

/-- The face pairing after the 0–2 move. -/
def figOpenGluing : Gluing 4 where
  partner := ![![(1, 2), (1, 0), (2, 2), (2, 3)], ![(0, 1), (3, 2), (0, 0), (3, 3)], ![(3, 0), (3, 1), (0, 2), (0,
    3)], ![(2, 0), (2, 1), (1, 1), (1, 3)]]
  perm := ![![![2, 3, 1, 0], ![1, 0, 2, 3], ![1, 0, 2, 3], ![1, 0, 2, 3]], ![![1, 0, 2, 3], ![1, 2, 3, 0], ![3, 2,
    0, 1], ![2, 1, 0, 3]], ![![0, 1, 3, 2], ![0, 1, 3, 2], ![1, 0, 2, 3], ![1, 0, 2, 3]], ![![0, 1, 3, 2], ![0, 1,
    3, 2], ![3, 0, 1, 2], ![2, 1, 0, 3]]]

/-- The number of the edge at each corner. -/
def figOpenEdge (s : Side 4) : Fin 4 :=
  ![![![0, 0, 1, 2], ![0, 0, 2, 1], ![1, 2, 0, 2], ![2, 1, 2, 0]], ![![0, 2, 1, 1], ![2, 0, 1, 2], ![1, 1, 0, 2],
    ![1, 2, 2, 0]], ![![0, 0, 2, 1], ![0, 0, 1, 2], ![2, 1, 0, 3], ![1, 2, 3, 0]], ![![0, 1, 1, 2], ![1, 0, 2, 1],
    ![1, 2, 0, 3], ![2, 1, 3, 0]]] s.1 s.2.1 s.2.2

/-- The number of the vertex of the link at each corner. -/
def figOpenVertex (s : Side 4) : Fin 8 :=
  ![![![0, 0, 1, 2], ![3, 0, 4, 5], ![5, 2, 0, 2], ![4, 1, 4, 0]], ![![0, 4, 1, 1], ![2, 0, 1, 2], ![5, 5, 0, 2],
    ![5, 4, 4, 0]], ![![0, 3, 4, 5], ![0, 0, 1, 2], ![2, 5, 0, 6], ![1, 4, 7, 0]], ![![0, 5, 5, 4], ![1, 0, 2, 1],
    ![1, 4, 0, 7], ![2, 5, 6, 0]]] s.1 s.2.1 s.2.2

/-- A corner at each vertex of the link. -/
def figOpenRep : Fin 8 → Side 4 := ![(0, 0, 1), (0, 0, 2), (0, 0, 3), (0, 1, 0), (0, 1, 2), (0, 1, 3), (2, 2, 3),
    (2, 3, 2)]

/-- The face through which a cycle through the triangles of the link leaves each triangle. -/
def figOpenExit (p : Fin 4 × Fin 4) : Fin 4 := ![![1, 0, 3, 2], ![1, 2, 3, 0], ![2, 2, 0, 0], ![1, 0, 3, 2]] p.1 p.2

/-- **The ideal triangulation after the 0–2 move.** -/
def figOpenTriangulation : Triangulation 4 :=
  triangulationOfTables figOpenGluing figOpenEdge figOpenVertex figOpenRep figOpenExit 10 16
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
/-- **A 0–2 move on the triangulation of the figure-eight knot.** -/
theorem fig_zeroTwo : IsZeroTwo figTriangulation.gluing figOpenTriangulation.gluing (Equiv.refl (Fin 2))
    (finSumFinEquiv (m := 2) (n := 2)) := by
  refine ⟨by decide +kernel, fun i d => ?_, by decide +kernel⟩
  revert i d
  set_option synthInstance.maxSize 1024 in decide +kernel

variable {A : Type*} [CommRing A]

/-- The exponents of `w` in the shape parameters after the move. -/
def figOpenExponent : Fin 4 → ℤ := ![1, 1, -1, 1]

/-- The shape parameters after the move. -/
def figOpenShape (w : Aˣ) (p : Fin 4 × Fin 3) : Aˣ := w ^ figOpenExponent p.1

theorem figOpen_isShape {w : Aˣ} (hw : (w : A) * w - w + 1 = 0) : OneLoop.IsShape (figOpenShape w) := by
  have h1 : (1 - (w : A)) * w = 1 := by linear_combination -hw
  have h2 : ((w⁻¹ : Aˣ) : A) = 1 - w := Units.inv_eq_of_mul_eq_one_left h1
  have h3 : ∀ i, figOpenExponent i = 1 ∨ figOpenExponent i = -1 := by decide
  intro i c
  rcases h3 i with e | e
  · simp only [figOpenShape, e, zpow_one, h1]
  · simp only [figOpenShape, e, zpow_neg, zpow_one, h2]
    linear_combination h1

/-- The gluing equations hold after the move. -/
theorem figOpen_solves {w : Aˣ} (hw : (w : A) * w - w + 1 = 0) (I : Fin 4) :
    Solves (figOpenShape w) (edgeRow figOpenTriangulation I) := by
  have h1 : ∀ I, (6 : ℤ) ∣ ∑ p : Fin 4 × Fin 3, figOpenExponent p.1 * edgeRow figOpenTriangulation I p := by
    decide +kernel
  obtain ⟨k, hk⟩ := h1 I
  have h2 : ∏ p, figOpenShape w p ^ edgeRow figOpenTriangulation I p =
      w ^ ∑ p : Fin 4 × Fin 3, figOpenExponent p.1 * edgeRow figOpenTriangulation I p := by
    simp only [figOpenShape, ← zpow_mul, prod_zpow_sum]
  rw [Solves, h2, hk, zpow_mul, show w ^ (6 : ℤ) = w ^ 6 from zpow_natCast w 6, fig_pow hw, one_zpow]

/-- The figure-eight knot, with its solution and a meridian loop. -/
def figSolution {w : Aˣ} (hw : (w : A) * w - w + 1 = 0) : CuspedSolution A where
  size := 2
  tri := figTriangulation
  shape _ := w
  isShape := fig_isShape hw
  edges := fig_edge hw
  loop := figLoop
  curve := fig_curve hw

/-- **The invariant of the triangulation by four tetrahedra** has the same value. -/
theorem exists_figOpen_solution {w : Aˣ} (hw : (w : A) * w - w + 1 = 0) : ∃ S : CuspedSolution A,
    S.size = 4 ∧ CuspedSolution.Move (figSolution hw) S ∧ S.HasOneLoop (1 - 2 * w) := by
  have hx := figOpen_isShape hw
  have hK : ∀ (k : Fin 2) (q : Fin 3), figOpenShape w (finSumFinEquiv (m := 2) (n := 2) (.inl k), q) = w := by
    intro k q
    fin_cases k <;> exact zpow_one w
  obtain ⟨L, hL⟩ := fig_zeroTwo.exists_loop figTriangulation.wellFormed figOpenTriangulation.wellFormed figLoop
  have hc := (IsZeroTwo.solves_curve_iff (x := fun _ => w) hx hK
    (fig_zeroTwo.zeroTwo_of_solves hx (figOpen_solves hw)) hL).1 (fig_curve hw)
  let S : CuspedSolution A := ⟨4, figOpenTriangulation, figOpenShape w, hx, figOpen_solves hw, L, hc⟩
  have hm : CuspedSolution.Move (figSolution hw) S := .zeroTwo (figSolution hw) S _ _ fig_zeroTwo hK hL
  refine ⟨S, rfl, hm, (hm.hasOneLoop_iff _).1 ?_⟩
  exact ((figSolution hw).hasOneLoop_iff_twiceOneLoop _).2
    ⟨(0 : Fin 2), figFlat, figChoice.isFlattening, 1, by
      simp only [Units.val_one, Int.cast_one, one_mul]; exact fig_twiceOneLoop hw⟩

end OneLoopTorsion
