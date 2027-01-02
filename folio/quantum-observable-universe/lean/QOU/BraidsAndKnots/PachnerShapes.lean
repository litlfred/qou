import QOU.BraidsAndKnots.ShapedPachnerMove
import QOU.MassTheory.TriangulationBlochClass

/-!
# A 2–3 move changes the shapes by the five-term relation

Five points of the projective line over a commutative ring, in general position, span a bipyramid with the axis `{0, 3}` and the
equator `{1, 2, 4}`. It is cut into two tetrahedra along the face `{1, 2, 4}`, or into three tetrahedra around the axis. The
2–3 move replaces one cut by the other.

The **parameter** `param P i j k l` of the edge `{i, j}` in the tetrahedron `{i, j, k, l}` is a cross-ratio. It is the coordinate of the point `l` when
`i`, `j`, `k` are put at `∞`, `0`, `1`. The three parameters of a tetrahedron are `z`, `1/(1 - z)` and `1 - 1/z` (`param_rotate`).

* `five_shapes`: let `x` and `y` be the parameters of the tetrahedra `{0, 1, 2, 3}` and `{0, 1, 2, 4}`. The pair is admissible, and the three
  tetrahedra around the axis have the shapes `x`, `y/x`, `(1 - x)/(1 - y)`, the other two have the shapes `y`, `(1 - x⁻¹)/(1 - y⁻¹)`.
  These are the five arguments of Suslin's five-term relation.
* `exists_five_points`: every admissible pair `x`, `y` comes from five points.
* `param_mul`: the parameters of two tetrahedra side by side at an edge multiply. So the three parameters at the axis have the product `1`
  (`param_axis`), and at each of the nine other edges the product over the three tetrahedra is the product over the two
  (`param_equator`, `param_cone`). Hence the move keeps the gluing equations.
* `shapeClass_five_points`: the sum of the classes of the shapes in the pre-Bloch group does not change.

**Why.** Each bracket `[i j]` of two of the points is a unit. In `param_mul` the brackets with the middle point cancel. The five shapes follow
from this rule and from the Plücker relation `[i j][k l] - [i k][j l] + [i l][j k] = 0`.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-/

set_option autoImplicit false

namespace QOU.ShapedPachnerMove

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass

variable {R : Type*} [CommRing R]

/-- The parameter of the edge `{i, j}` in the tetrahedron `{i, j, k, l}`: the coordinate of `l` when `i`, `j`, `k` are at `∞`, `0`, `1`. -/
noncomputable def param (P : Fin 5 → R × R) (i j k l : Fin 5) : R := crossRatio P j i k l

theorem bracket_swap (P : Fin 5 → R × R) (i j : Fin 5) : bracket P j i = -bracket P i j := by
  simp only [bracket]; ring

/-- The Plücker relation. -/
theorem plucker (P : Fin 5 → R × R) (i j k l : Fin 5) :
    bracket P i j * bracket P k l - bracket P i k * bracket P j l + bracket P i l * bracket P j k = 0 := by
  simp only [bracket]; ring

section

variable {P : Fin 5 → R × R} (hP : GeneralPosition P) {i j k l m : Fin 5}
include hP

theorem param_mul_bracket (hjk : j ≠ k) (hil : i ≠ l) :
    param P i j k l * (bracket P j k * bracket P i l) = bracket P j l * bracket P i k :=
  crossRatio_mul hP hjk hil

theorem param_isUnit (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k) (hjl : j ≠ l) : IsUnit (param P i j k l) :=
  ((bracket_isUnit hP hjl).mul (bracket_isUnit hP hik)).mul ((bracket_isUnit hP hjk).mul (bracket_isUnit hP hil)).ringInverse

/-- **Side by side at an edge** the parameters multiply. -/
theorem param_mul (hjk : j ≠ k) (hil : i ≠ l) (hjl : j ≠ l) (him : i ≠ m) :
    param P i j k l * param P i j l m = param P i j k m := by
  have U {a b : Fin 5} (h : a ≠ b) : IsUnit (bracket P a b) := bracket_isUnit hP h
  refine (((U hjk).mul (U hil)).mul ((U hjl).mul (U him))).mul_right_cancel ?_
  linear_combination param P i j l m * bracket P j l * bracket P i m * param_mul_bracket hP hjk hil +
    bracket P j l * bracket P i k * param_mul_bracket hP hjl him - bracket P i l * bracket P j l * param_mul_bracket hP hjk him

/-- Going round the other way inverts the parameter. -/
theorem param_swap (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k) (hjl : j ≠ l) :
    param P i j k l * param P i j l k = 1 := by
  have U {a b : Fin 5} (h : a ≠ b) : IsUnit (bracket P a b) := bracket_isUnit hP h
  refine (((U hjk).mul (U hil)).mul ((U hjl).mul (U hik))).mul_right_cancel ?_
  linear_combination param P i j l k * bracket P j l * bracket P i k * param_mul_bracket hP hjk hil +
    bracket P j l * bracket P i k * param_mul_bracket hP hjl hik

/-- **The three parameters of a tetrahedron** are `z`, `1/(1 - z)`, `1 - 1/z`. This is the step from one to the next. -/
theorem param_rotate (hil : i ≠ l) (hjk : j ≠ k) (hij : i ≠ j) (hkl : k ≠ l) :
    (1 - param P i j k l) * param P i k l j = 1 := by
  have U {a b : Fin 5} (h : a ≠ b) : IsUnit (bracket P a b) := bracket_isUnit hP h
  refine (((U hjk).mul (U hil)).mul ((U hkl).mul (U hij))).mul_right_cancel ?_
  linear_combination -param P i k l j * bracket P k l * bracket P i j * param_mul_bracket hP hjk hil +
    (bracket P j k * bracket P i l - bracket P j l * bracket P i k) * param_mul_bracket hP hkl hij +
    bracket P i l * bracket P k j * plucker P i j k l - bracket P i l * bracket P i j * bracket P k l * bracket_swap P j k

/-- Exchanging the points at `0` and at `1`. -/
theorem param_add (hil : i ≠ l) (hjk : j ≠ k) : param P i j k l + param P i k j l = 1 := by
  refine ((bracket_isUnit hP hjk).mul (bracket_isUnit hP hil)).mul_right_cancel ?_
  linear_combination param_mul_bracket hP hjk hil - param_mul_bracket hP hjk.symm hil - plucker P i j k l +
    param P i k j l * bracket P i l * bracket_swap P j k

/-- Exchanging the points at `∞` and at `0`. -/
theorem param_symm (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k) (hjl : j ≠ l) : param P i j k l * param P j i k l = 1 := by
  refine (((bracket_isUnit hP hjk).mul (bracket_isUnit hP hil)).mul ((bracket_isUnit hP hik).mul (bracket_isUnit hP hjl))).mul_right_cancel ?_
  linear_combination param P j i k l * bracket P i k * bracket P j l * param_mul_bracket hP hjk hil +
    bracket P j l * bracket P i k * param_mul_bracket hP hik hjl

/-- **Around the axis** `{0, 3}` the product of the parameters of the three tetrahedra is `1`. -/
theorem param_axis : param P 0 3 1 2 * param P 0 3 2 4 * param P 0 3 4 1 = 1 := by
  rw [param_mul hP (by decide) (by decide) (by decide) (by decide), param_swap hP (by decide) (by decide) (by decide) (by decide)]

/-- **The nine other edges.** Let `a`, `b`, `c` be the points of the equator in some order. On the left are the two tetrahedra of one cut that meet at an edge,
on the right is the one tetrahedron of the other cut. The edge is `{a, b}` in the first line, `{0, a}` in the second and `{3, a}` in the third. -/
theorem param_outer {a b c : Fin 5} (ha : a ≠ 0) (ha' : a ≠ 3) (hb : b ≠ 0) (hb' : b ≠ 3) (hc : c ≠ 0) (hc' : c ≠ 3)
    (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) :
    param P a b 0 c * param P a b c 3 = param P a b 0 3 ∧
    param P 0 a b 3 * param P 0 a 3 c = param P 0 a b c ∧
    param P 3 a c 0 * param P 3 a 0 b = param P 3 a c b :=
  ⟨param_mul hP hb hac hbc ha', param_mul hP hab (by decide) ha' hc.symm, param_mul hP hac (by decide) ha hb'.symm⟩

/-- **The shapes of the five tetrahedra are the five arguments of Suslin's relation.** With `x` the shape of `{0, 1, 2, 3}` and `y` the shape of `{0, 1, 2, 4}`,
the pair is admissible. Then come the two other tetrahedra around the axis, and the second of the two that share a face. -/
theorem five_shapes : Admissible (param P 0 1 2 3) (param P 0 1 2 4) ∧
    param P 0 1 3 4 = param P 0 1 2 4 * Ring.inverse (param P 0 1 2 3) ∧
    param P 0 2 4 3 = (1 - param P 0 1 2 3) * Ring.inverse (1 - param P 0 1 2 4) ∧
    param P 1 2 4 3 = (1 - Ring.inverse (param P 0 1 2 3)) * Ring.inverse (1 - Ring.inverse (param P 0 1 2 4)) := by
  have u {i j k l : Fin 5} (a : i ≠ k) (b : i ≠ l) (c : j ≠ k) (d : j ≠ l) : IsUnit (param P i j k l) := param_isUnit hP a b c d
  have ux := u (i := 0) (j := 1) (k := 2) (l := 3) (by decide) (by decide) (by decide) (by decide)
  have uy := u (i := 0) (j := 1) (k := 2) (l := 4) (by decide) (by decide) (by decide) (by decide)
  have inv {a b : R} (h : a * b = 1) : Ring.inverse a = b := by
    rw [← mul_one (Ring.inverse a), ← h, ← mul_assoc, Ring.inverse_mul_cancel _ (.of_mul_eq_one _ h), one_mul]
  have div {a b c : R} (ha : IsUnit a) (h : a * b = c) : b = c * Ring.inverse a := by
    rw [← h, mul_comm a, mul_assoc, Ring.mul_inverse_cancel _ ha, mul_one]
  have cx : 1 - param P 0 1 2 3 = param P 0 2 1 3 := by linear_combination -param_add hP (i := 0) (j := 1) (k := 2) (l := 3) (by decide) (by decide)
  have cy : 1 - param P 0 1 2 4 = param P 0 2 1 4 := by linear_combination -param_add hP (i := 0) (j := 1) (k := 2) (l := 4) (by decide) (by decide)
  have ix := inv (param_symm hP (i := 0) (j := 1) (k := 2) (l := 3) (by decide) (by decide) (by decide) (by decide))
  have iy := inv (param_symm hP (i := 0) (j := 1) (k := 2) (l := 4) (by decide) (by decide) (by decide) (by decide))
  have dx : 1 - param P 1 0 2 3 = param P 1 2 0 3 := by linear_combination -param_add hP (i := 1) (j := 0) (k := 2) (l := 3) (by decide) (by decide)
  have dy : 1 - param P 1 0 2 4 = param P 1 2 0 4 := by linear_combination -param_add hP (i := 1) (j := 0) (k := 2) (l := 4) (by decide) (by decide)
  have m := param_mul hP (i := 0) (j := 1) (k := 2) (l := 3) (m := 4) (by decide) (by decide) (by decide) (by decide)
  have uc := u (i := 0) (j := 2) (k := 1) (l := 4) (by decide) (by decide) (by decide) (by decide)
  refine ⟨⟨ux, cx ▸ u (by decide) (by decide) (by decide) (by decide), uy, cy ▸ uc, ?_⟩, div ux m, ?_, ?_⟩
  · have h := param_add hP (i := 0) (j := 1) (k := 3) (l := 4) (by decide) (by decide)
    rw [show param P 0 1 2 3 - param P 0 1 2 4 = param P 0 1 2 3 * param P 0 3 1 4 by linear_combination m - param P 0 1 2 3 * h]
    exact ux.mul (u (by decide) (by decide) (by decide) (by decide))
  · rw [cx, cy]
    exact div uc (param_mul hP (by decide) (by decide) (by decide) (by decide))
  · rw [ix, iy, dx, dy]
    exact div (u (by decide) (by decide) (by decide) (by decide)) (param_mul hP (by decide) (by decide) (by decide) (by decide))

end

/-- **Every admissible pair comes from five points**: the points `∞`, `0`, `1`, `x`, `y`. They are in general position exactly when the pair is admissible. -/
theorem exists_five_points {x y : R} (h : Admissible x y) :
    ∃ P : Fin 5 → R × R, GeneralPosition P ∧ param P 0 1 2 3 = x ∧ param P 0 1 2 4 = y := by
  let P : Fin 5 → R × R := ![(1, 0), (0, 1), (1, 1), (x, 1), (y, 1)]
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  have hP : GeneralPosition P := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> first | exact absurd hij (by decide) | skip
    all_goals simp only [bracket, P]
    · simp
    · simp
    · simp
    · simp
    · simp
    · simpa using h1
    · simpa using h3
    · simpa using h2
    · simpa using h4
    · simpa using h5
  refine ⟨P, hP, ?_, ?_⟩
  · have := param_mul_bracket hP (i := 0) (j := 1) (k := 2) (l := 3) (by decide) (by decide)
    simpa [bracket, P] using this
  · have := param_mul_bracket hP (i := 0) (j := 1) (k := 2) (l := 4) (by decide) (by decide)
    simpa [bracket, P] using this

/-- **The 2–3 move keeps the Bloch class.** Let `z` be the shapes of the other tetrahedra. The sum of the classes of all shapes is the same for the three tetrahedra around the
axis and for the two that share a face. -/
theorem shapeClass_five_points [Nontrivial R] [DecidableEq R] {ι : Type*} [Fintype ι] (z : ι → R) {P : Fin 5 → R × R} (hP : GeneralPosition P) :
    shapeClass (Sum.elim z ![param P 0 1 2 3, param P 0 1 3 4, param P 0 2 4 3]) = shapeClass (Sum.elim z ![param P 0 1 2 4, param P 1 2 4 3]) := by
  obtain ⟨h, h1, h2, h3⟩ := five_shapes hP
  rw [h1, h2, h3]
  exact shapeClass_pachner23 z h

end QOU.ShapedPachnerMove
