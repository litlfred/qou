import BraidKnotOctonion.OneLoop.Independence
import QOU.Core.RileyIdealTriangulations

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The one-loop invariant of the figure-eight knot

The complement of the figure-eight knot has an ideal triangulation by two tetrahedra (`figGluing`).
Both shape parameters are a root `w` of `w² - w + 1`. We give an edge numbering, a meridian loop
with two turns, a side path that crosses it once, and a flattening. So the hypotheses of Theorem 1.3
of Dimofte and Garoufalidis hold here, and twice the invariant is `1 - 2 w`, with square `-3`. This
is the value `√-3 / 2` of the source.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §§2.6 and 3.1.
-/

set_option autoImplicit false

namespace OneLoop

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations
    Finset

/-- The number of the edge at each corner. -/
def figEdge (s : Side 2) : Fin 2 :=
  ![![![0, 0, 0, 1], ![0, 0, 1, 0], ![0, 1, 0, 1], ![1, 0, 1, 0]],
    ![![0, 1, 0, 0], ![1, 0, 0, 1], ![0, 0, 0, 1], ![0, 1, 1, 0]]] s.1 s.2.1 s.2.2

/-- The number of the vertex of the link at each corner. -/
def figVertex (s : Side 2) : Fin 4 :=
  ![![![0, 0, 0, 1], ![2, 0, 3, 2], ![2, 1, 0, 1], ![3, 0, 3, 0]],
    ![![0, 3, 0, 0], ![1, 0, 0, 1], ![2, 2, 0, 1], ![2, 3, 3, 0]]] s.1 s.2.1 s.2.2

/-- A cycle through the eight triangles of the link: the face through which it leaves each triangle.
-/
def figNext (p : Fin 2 × Fin 4) : Fin 2 × Fin 4 :=
  let c := cross figGluing (p.1, p.2, ![![1, 0, 1, 0], ![1, 2, 3, 0]] p.1 p.2)
  (c.1, c.2.1)

theorem fig_oneCusp : HasOneCusp figGluing := by
  intro p q
  have h1 : ∀ p q : Fin 2 × Fin 4, ∃ m : Fin 8, figNext^[m] p = q := by decide
  have h2 : ∀ p : Fin 2 × Fin 4, p.2 ≠ ![![1, 0, 1, 0], ![1, 2, 3, 0]] p.1 p.2 := by decide
  obtain ⟨m, rfl⟩ := h1 p q
  generalize (m : ℕ) = m
  induction m with
  | zero => exact .refl
  | succ m ih =>
    rw [Function.iterate_succ_apply']
    exact ih.tail ⟨_, h2 _, rfl⟩

/-- A corner at each vertex of the link. -/
def figRep : Fin 4 → Side 2 := ![(0, 0, 1), (0, 0, 3), (0, 1, 0), (0, 1, 2)]

theorem fig_toRep : ∀ c : Side 2, c.2.1 ≠ c.2.2 →
    ∃ m : Fin 6, (around figGluing)^[m] c = figRep (figVertex c) := by decide

theorem fig_ofRep : ∀ c : Side 2, c.2.1 ≠ c.2.2 →
    ∃ m : Fin 6, (around figGluing)^[m] (figRep (figVertex c)) = c := by decide

theorem fig_vertex : ∀ c c' : Side 2, c.2.1 ≠ c.2.2 → c'.2.1 ≠ c'.2.2 → figEdge c = figEdge c' →
    figVertex c = figVertex c' ∨ figVertex c = figVertex (flip c') := by decide

/-- **The ideal triangulation of the complement of the figure-eight knot.** -/
def figTriangulation : Triangulation 2 where
  gluing := figGluing
  edge := figEdge
  wellFormed := figGluing_wellFormed
  oneCusp := fig_oneCusp
  edgeFun := ⟨by decide, by decide⟩
  edge_surjective := by decide
  exists_around := by
    intro c c' h1 h2 h3
    obtain ⟨m, hm⟩ := fig_toRep c h1
    rcases fig_vertex c c' h1 h2 h3 with e | e
    · obtain ⟨m', hm'⟩ := fig_ofRep c' h2
      exact ⟨m' + m, Or.inl (by rw [Function.iterate_add_apply, hm, e, hm'])⟩
    · obtain ⟨m', hm'⟩ := fig_ofRep (flip c') h2.symm
      exact ⟨m' + m, Or.inr (by rw [Function.iterate_add_apply, hm, e, hm'])⟩
  not_reversed := by
    have h1 : ∀ c : Side 2, c.2.1 ≠ c.2.2 → figVertex (around figGluing c) = figVertex c := by
        decide
    have h2 : ∀ c : Side 2, c.2.1 ≠ c.2.2 → figVertex (flip c) ≠ figVertex c := by decide
    intro c hc m hm
    exact h2 c hc (by rw [← hm, iterate_around_eq figGluing_wellFormed h1 hc])

/-- A meridian loop with two turns. -/
def figLoop : Loop figGluing where
  start := (0, 0, 1)
  word := [false, true]
  start_ne := by decide
  closed := by decide

/-- A closed path along four sides of the link. -/
def figPath (j : ℕ) : Side 2 :=
  if j % 4 = 0 then (0, 0, 2) else if j % 4 = 1 then (0, 2, 3) else if j % 4 = 2 then (0, 1, 3)
  else (0, 3, 2)

theorem fig_primitive : IsPrimitive figTriangulation figLoop := by
  refine ⟨figPath, 4, ⟨fun j => ?_, fun j => ⟨4, ?_⟩, by decide⟩, by decide⟩
  · rw [figPath]
    split_ifs <;> decide
  · have h : j % 4 = 0 ∨ j % 4 = 1 ∨ j % 4 = 2 ∨ j % 4 = 3 := by omega
    change (around figGluing)^[4] (rot (rot (figPath j))) = rot (figPath (j + 1))
    have h' : (j + 1) % 4 = (j % 4 + 1) % 4 := by omega
    rcases h with h | h | h | h <;> simp only [figPath, h', h] <;> decide

/-- A flattening. -/
def figFlat (p : Fin 2 × Fin 3) : ℤ := ![-2, -2, 5] p.2

/-- **A choice of all data** for the figure-eight knot. -/
def figChoice : Choice figTriangulation where
  quad _ := 0
  omitted := 0
  loop := figLoop
  primitive := fig_primitive
  flat := figFlat
  isFlattening := ⟨by decide, by decide, by decide⟩

variable {R : Type*} [CommRing R]

theorem fig_isShape {w : Rˣ} (hw : (w : R) * w - w + 1 = 0) : IsShape fun _ : Fin 2 × Fin 3 => w :=
  fun _ _ => by linear_combination -hw

theorem fig_pow {w : Rˣ} (hw : (w : R) * w - w + 1 = 0) : w ^ 6 = 1 := by
  ext
  push_cast
  linear_combination ((w : R) ^ 4 + w ^ 3 - w - 1) * hw

theorem fig_solves {w : Rˣ} {H : Fin 2 × Fin 3 → ℤ} {k : ℤ} (hw : (w : R) * w - w + 1 = 0)
    (h : ∑ p, H p = 6 * k) : Solves (fun _ => w) H := by
  have h1 : ∏ p, w ^ H p = w ^ ∑ p, H p := by
    simp only [Fintype.prod_prod_type, Fintype.sum_prod_type, zpow_sum]
  rw [Solves, h1, h, zpow_mul, show w ^ (6 : ℤ) = w ^ 6 from zpow_natCast w 6, fig_pow hw, one_zpow]

/-- The gluing equations of the edges hold. -/
theorem fig_edge {w : Rˣ} (hw : (w : R) * w - w + 1 = 0) (I : Fin 2) :
    Solves (fun _ => w) (edgeRow figTriangulation I) :=
  fig_solves (k := 1) hw (by revert I; decide)

/-- The equation of the meridian holds. -/
theorem fig_curve {w : Rˣ} (hw : (w : R) * w - w + 1 = 0) :
    Solves (fun _ => w) (curveRow figTriangulation figLoop) :=
  fig_solves (k := 0) hw (by decide)

theorem vol_two (v : Fin 2 → Fin 2 → R) : vol v = v 0 0 * v 1 1 - v 0 1 * v 1 0 := by
  let b := Pi.basisFun R (Fin 2)
  have hv : v = Function.update (Function.update v 0 (v 0 0 • b 0 + v 0 1 • b 1)) 1
      (v 1 0 • b 0 + v 1 1 • b 1) := by
    funext i j
    fin_cases i <;> fin_cases j <;> simp [b]
  have h0 : ∀ i j : Fin 2, vol (Function.update (Function.update v 0 (b i)) 1 (b j)) =
      if i = j then 0 else if i = 0 then 1 else -1 := by
    intro i j
    have h1 : Function.update (Function.update v 0 (b i)) 1 (b j) = fun k => b (![i, j] k) := by
      funext k
      fin_cases k <;> simp
    rw [h1]
    have h2 : vol (fun k => b k) = 1 := b.det_self
    have h3 : vol (fun k => b (Equiv.swap 0 1 k)) = -1 := by
      rw [← h2]
      exact AlternatingMap.map_swap _ _ (by decide)
    fin_cases i <;> fin_cases j
    · exact vol_eq_zero (I := 0) (J := 1) rfl (by decide)
    · refine Eq.trans (congrArg vol (funext fun k => ?_)) h2
      fin_cases k <;> rfl
    · refine Eq.trans (congrArg vol (funext fun k => ?_)) h3
      fin_cases k <;> rfl
    · exact vol_eq_zero (I := 0) (J := 1) rfl (by decide)
  have hc : ∀ a b : Fin 2 → R, Function.update (Function.update v 0 a) 1 b =
      Function.update (Function.update v 1 b) 0 a := fun a b => Function.update_comm (by decide) _ _
          _
  conv_lhs => rw [hv]
  rw [vol_update_add, vol_update_smul, vol_update_smul, hc, hc, vol_update_add, vol_update_add,
    vol_update_smul, vol_update_smul, vol_update_smul, vol_update_smul, ← hc, ← hc, ← hc,
        ← hc, h0, h0,
    h0, h0]
  simp
  ring

/-- **Twice the one-loop invariant of the figure-eight knot is `1 - 2 w`.** -/
theorem fig_twiceOneLoop {w : Rˣ} (hw : (w : R) * w - w + 1 = 0) :
    twiceOneLoop figTriangulation (fun _ => w) (fun _ => 0) 0 figLoop figFlat = 1 - 2 * w := by
  have hr : ∀ I i c, row figTriangulation 0 figLoop I (i, c) =
      ![![![0, 0, -1], ![0, 0, 1]], ![![1, 0, 2], ![2, 1, 0]]] I i c := by decide
  have hi : ((w⁻¹ : Rˣ) : R) = 1 - w := Units.inv_eq_of_mul_eq_one_left (by linear_combination -hw)
  have hm : ∀ i : Fin 2, monomial (fun _ => w) 0 figFlat i = w := fun i => by
    change w ^ (5 : ℤ) * w ^ (2 : ℤ) = w
    rw [← zpow_add, show (5 : ℤ) + 2 = 6 + 1 by norm_num, zpow_add, zpow_one,
      show w ^ (6 : ℤ) = w ^ 6 from zpow_natCast w 6, fig_pow hw, one_mul]
  rw [twiceOneLoop, vol_two, Fin.prod_univ_two, hm, hm]
  simp only [entry, hr, hi, Units.val_mul]
  simp
  linear_combination ((w : R) * w + w - 1) * hw

/-- The square of twice the invariant is `-3`. -/
theorem fig_sq {w : Rˣ} (hw : (w : R) * w - w + 1 = 0) :
    twiceOneLoop figTriangulation (fun _ => w) (fun _ => 0) 0 figLoop figFlat ^ 2 = -3 := by
  rw [fig_twiceOneLoop hw]
  linear_combination 4 * hw

end OneLoop
