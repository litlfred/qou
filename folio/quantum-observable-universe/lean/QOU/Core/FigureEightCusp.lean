import QOU.Core.FigureEightComplement
import QOU.Core.AngledGluingSymplectic
import QOU.Core.NeumannGluingEquations

/-!
# The cusp of the figure-eight knot complement

The link of the vertex of `figGluing` is a torus of eight triangles. The curves `cuspL`, with two segments, and `cuspM`, with eight, meet once. They
form a symplectic basis of its homology over every commutative ring (`isSymplecticBasis_cusp`).

**Why.** Twelve edges separate the eight triangles. If a closed cochain has no period along the two curves, then it is the difference of a function `q` on
the edges. The function `q` is found along a tree of edges, and the twenty-four corners give the equations. Each one is a sum of the equations of the
triangles, of the vertices, and of the two curves. So no other curve has a period.

-- Ref: [thurston1978] Ch. 4 (the cusp of the figure-eight knot complement).
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open Finset

/-- A cochain that is the difference of a function on the edges has no periods. -/
theorem Sides.Curve.eval_eq_zero_of_primitive {D M : Type*} [AddCommGroup M] {S : Sides D} (C : S.Curve) {c q : D → M} (h1 : ∀ e, q (S.cross e) = q e)
    (h2 : ∀ e, c e = q (S.rot (S.rot e)) - q (S.rot e)) : C.eval c = 0 := by
  have step : ∀ b d, S.arc c b d = q (S.move b d) - q d := fun b d => by
    rw [Sides.move, h1, Sides.arc, h2]
    cases b <;> simp [Sides.exit, sgn, S.rot_rot_rot]
  rw [Sides.Curve.eval, Sides.period, sum_congr rfl fun j _ => step _ _]
  exact (sum_range_sub (fun j => q (walk S.move C.start C.turns j)) C.length).trans (by rw [C.closed]; exact sub_self _)

end QOU.Core.AngledGluing

namespace QOU.Core.FigureEightComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations Finset

/-- A side, by its numbers. -/
def sd (i : Fin 2) (v k : Fin 4) (h : v ≠ k := by decide) : ProperSide 2 := ⟨(i, v, k), h⟩

/-- The curve with two segments. -/
def cuspL : (linkSides figGluing_wellFormed).Curve where
  start := (sd 0 0 2)
  turns := fun j => ([true, false] : List Bool).getD j false
  length := 2
  closed := by decide

/-- The curve with eight segments. -/
def cuspM : (linkSides figGluing_wellFormed).Curve where
  start := (sd 1 0 2)
  turns := fun j => ([true, true, false, true, false, true, false, false] : List Bool).getD j false
  length := 8
  closed := by decide

theorem minimalPeriod_around (e : ProperSide 2) : Function.minimalPeriod (linkSides figGluing_wellFormed).around e = 6 :=
  (minimalPeriod_aroundSide figGluing_wellFormed e).trans (minimalPeriod_figGluing (by
    have : ∀ v k, v ≠ k → rotFace v k ≠ rotFace v (rotFace v k) := by decide
    exact this _ _ e.2))

variable {R : Type*} [CommRing R]

/-- The function on the edges, along a tree. -/
def primitive (c : ProperSide 2 → R) (e : ProperSide 2) : R :=
  (![
    ![![0, 0, - c (sd 0 0 3), c (sd 0 0 2)],
      ![c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2) - c (sd 1 3 1), 0, c (sd 0 2 1) + c (sd 1 1 3) - c (sd 1 2 0), c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2) + c (sd 1 3 2)],
      ![c (sd 1 1 3), - c (sd 0 2 3) + c (sd 1 1 3), 0, c (sd 0 2 1) + c (sd 1 1 3)],
      ![c (sd 0 0 2) - c (sd 1 0 3), c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2), c (sd 0 0 2) + c (sd 1 0 2), 0]],
    ![![0, c (sd 0 0 2), c (sd 0 0 2) - c (sd 1 0 3), c (sd 0 0 2) + c (sd 1 0 2)],
      ![0, 0, c (sd 1 1 3), - c (sd 0 0 3)],
      ![- c (sd 0 2 3) + c (sd 1 1 3), c (sd 0 2 1) + c (sd 1 1 3), 0, c (sd 0 2 1) + c (sd 1 1 3) - c (sd 1 2 0)],
      ![c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2), c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2) + c (sd 1 3 2), c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2) - c (sd 1 3 1), 0]]] : Fin 2 → Fin 4 → Fin 4 → R) e.1.1 e.1.2.1 e.1.2.2

/-- **A closed cochain with no period along the two curves** is the difference of a function on the edges. -/
theorem eq_primitive {c : ProperSide 2 → R} (hc : (linkSides figGluing_wellFormed).IsClosed c) (h1 : cuspL.eval c = 0) (h2 : cuspM.eval c = 0)
    (e : ProperSide 2) : c e = primitive c ((linkSides figGluing_wellFormed).rot ((linkSides figGluing_wellFormed).rot e)) -
      primitive c ((linkSides figGluing_wellFormed).rot e) := by
  have t00 : c (sd 0 0 1) + c (sd 0 0 3) + c (sd 0 0 2) = 0 := by have := hc.tri (sd 0 0 1); exact this
  have t01 : c (sd 0 1 0) + c (sd 0 1 2) + c (sd 0 1 3) = 0 := by have := hc.tri (sd 0 1 0); exact this
  have t02 : c (sd 0 2 0) + c (sd 0 2 3) + c (sd 0 2 1) = 0 := by have := hc.tri (sd 0 2 0); exact this
  have t03 : c (sd 0 3 0) + c (sd 0 3 1) + c (sd 0 3 2) = 0 := by have := hc.tri (sd 0 3 0); exact this
  have t10 : c (sd 1 0 1) + c (sd 1 0 3) + c (sd 1 0 2) = 0 := by have := hc.tri (sd 1 0 1); exact this
  have t11 : c (sd 1 1 0) + c (sd 1 1 2) + c (sd 1 1 3) = 0 := by have := hc.tri (sd 1 1 0); exact this
  have t12 : c (sd 1 2 0) + c (sd 1 2 3) + c (sd 1 2 1) = 0 := by have := hc.tri (sd 1 2 0); exact this
  have t13 : c (sd 1 3 0) + c (sd 1 3 1) + c (sd 1 3 2) = 0 := by have := hc.tri (sd 1 3 0); exact this
  have vt : ∀ e : ProperSide 2, ∑ j ∈ range 6, c ((linkSides figGluing_wellFormed).around^[j] e) = 0 := fun e => by
    rw [← minimalPeriod_around e]; exact hc.vertex e
  simp only [sum_range_succ, sum_range_zero, zero_add] at vt
  have w0 : c (sd 0 0 1) + c (sd 1 0 3) + c (sd 0 3 1) + c (sd 1 0 2) + c (sd 0 0 2) + c (sd 1 1 2) = 0 := by have := vt (sd 0 0 1); exact this
  have w1 : c (sd 0 0 3) + c (sd 1 1 0) + c (sd 0 2 3) + c (sd 1 2 3) + c (sd 0 2 1) + c (sd 1 1 3) = 0 := by have := vt (sd 0 0 3); exact this
  have w2 : c (sd 0 1 0) + c (sd 1 2 1) + c (sd 0 2 0) + c (sd 1 2 0) + c (sd 0 1 3) + c (sd 1 3 0) = 0 := by have := vt (sd 0 1 0); exact this
  have w3 : c (sd 0 1 2) + c (sd 1 3 2) + c (sd 0 3 2) + c (sd 1 0 1) + c (sd 0 3 0) + c (sd 1 3 1) = 0 := by have := vt (sd 0 1 2); exact this
  have hl : (1 : ℤ) • c (sd 0 0 3) + (-1 : ℤ) • c (sd 1 1 2) = 0 := by
    refine Eq.trans ?_ h1
    rw [Sides.Curve.eval, Sides.period]
    simp only [sum_range_succ, sum_range_zero, zero_add, show (cuspL).length = 2 from rfl]
    rfl
  have hm : (1 : ℤ) • c (sd 1 0 3) + (1 : ℤ) • c (sd 0 0 1) + (-1 : ℤ) • c (sd 1 1 0) + (1 : ℤ) • c (sd 0 2 1) + (-1 : ℤ) • c (sd 1 2 0) + (1 : ℤ) • c (sd 0 1 0) + (-1 : ℤ) • c (sd 1 3 2) + (-1 : ℤ) • c (sd 0 3 2) = 0 := by
    refine Eq.trans ?_ h2
    rw [Sides.Curve.eval, Sides.period]
    simp only [sum_range_succ, sum_range_zero, zero_add, show (cuspM).length = 8 from rfl]
    rfl
  simp only [one_smul, neg_smul] at hl hm
  obtain ⟨⟨i, v, k⟩, h⟩ := e
  fin_cases i <;> fin_cases v <;> fin_cases k <;> first | exact (h rfl).elim | skip
  · show c (sd 0 0 1) = (- c (sd 0 0 3)) - (c (sd 0 0 2))
    linear_combination t00
  · show c (sd 0 0 2) = (c (sd 0 0 2)) - (0)
    ring
  · show c (sd 0 0 3) = (0) - (- c (sd 0 0 3))
    ring
  · show c (sd 0 1 0) = (c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2) + c (sd 1 3 2)) - (c (sd 0 2 1) + c (sd 1 1 3) - c (sd 1 2 0))
    linear_combination t03 + t11 - w0 + hm
  · show c (sd 0 1 2) = (c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2) - c (sd 1 3 1)) - (c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2) + c (sd 1 3 2))
    linear_combination t01 + t02 + t11 + t12 + t13 - w1 - w2 + hl
  · show c (sd 0 1 3) = (c (sd 0 2 1) + c (sd 1 1 3) - c (sd 1 2 0)) - (c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2) - c (sd 1 3 1))
    linear_combination - t02 - t03 - 2 * t11 - t12 - t13 + w0 + w1 + w2 - hl - hm
  · show c (sd 0 2 0) = (- c (sd 0 2 3) + c (sd 1 1 3)) - (c (sd 0 2 1) + c (sd 1 1 3))
    linear_combination t02
  · show c (sd 0 2 1) = (c (sd 0 2 1) + c (sd 1 1 3)) - (c (sd 1 1 3))
    ring
  · show c (sd 0 2 3) = (c (sd 1 1 3)) - (- c (sd 0 2 3) + c (sd 1 1 3))
    ring
  · show c (sd 0 3 0) = (c (sd 0 0 2) + c (sd 1 0 2)) - (c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2))
    ring
  · show c (sd 0 3 1) = (c (sd 0 0 2) - c (sd 1 0 3)) - (c (sd 0 0 2) + c (sd 1 0 2))
    linear_combination - t00 + w0 + hl
  · show c (sd 0 3 2) = (c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2)) - (c (sd 0 0 2) - c (sd 1 0 3))
    linear_combination t00 + t03 - w0 - hl
  · show c (sd 1 0 1) = (c (sd 0 0 2) - c (sd 1 0 3)) - (c (sd 0 0 2) + c (sd 1 0 2))
    linear_combination t10
  · show c (sd 1 0 2) = (c (sd 0 0 2) + c (sd 1 0 2)) - (c (sd 0 0 2))
    ring
  · show c (sd 1 0 3) = (c (sd 0 0 2)) - (c (sd 0 0 2) - c (sd 1 0 3))
    ring
  · show c (sd 1 1 0) = (- c (sd 0 0 3)) - (c (sd 1 1 3))
    linear_combination t11 + hl
  · show c (sd 1 1 2) = (0) - (- c (sd 0 0 3))
    linear_combination - hl
  · show c (sd 1 1 3) = (c (sd 1 1 3)) - (0)
    ring
  · show c (sd 1 2 0) = (c (sd 0 2 1) + c (sd 1 1 3)) - (c (sd 0 2 1) + c (sd 1 1 3) - c (sd 1 2 0))
    ring
  · show c (sd 1 2 1) = (c (sd 0 2 1) + c (sd 1 1 3) - c (sd 1 2 0)) - (- c (sd 0 2 3) + c (sd 1 1 3))
    linear_combination t11 + t12 - w1 + hl
  · show c (sd 1 2 3) = (- c (sd 0 2 3) + c (sd 1 1 3)) - (c (sd 0 2 1) + c (sd 1 1 3))
    linear_combination - t11 + w1 - hl
  · show c (sd 1 3 0) = (c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2) - c (sd 1 3 1)) - (c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2) + c (sd 1 3 2))
    linear_combination t13
  · show c (sd 1 3 1) = (c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2)) - (c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2) - c (sd 1 3 1))
    ring
  · show c (sd 1 3 2) = (c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2) + c (sd 1 3 2)) - (c (sd 0 0 2) - c (sd 0 3 0) + c (sd 1 0 2))
    ring

/-- **The curves of the cusp form a symplectic basis**, over every commutative ring. -/
theorem isSymplecticBasis_cusp : Sides.IsSymplecticBasis R (fun _ : Unit => cuspL) fun _ => cuspM where
  span c hc h1 h2 C := C.eval_eq_zero_of_primitive (q := primitive c) (fun e => by
    obtain ⟨⟨i, v, k⟩, h⟩ := e
    fin_cases i <;> fin_cases v <;> fin_cases k <;> first | exact (h rfl).elim | rfl) (eq_primitive hc (h1 ()) (h2 ()))
  self _ := by decide +kernel
  other _ _ h := (h rfl).elim
  ll _ _ := by decide +kernel
  mm _ _ := by decide +kernel

end QOU.Core.FigureEightComplement
