import BraidKnotOctonion.ButruilleHomogeneousNearlyKahler
import MathlibExt.FlagFrame
import Mathlib.LinearAlgebra.Matrix.DotProduct

/-!
# BraidKnotOctonion.FlagSpecialUnitary — `SU(3)` on the flags of `ℂ³`

An element `g` of `SU(3)` acts on vectors by `lin g` and on covectors by `lin' g`, its complex
conjugate. The two maps exchange the cross product (`cross_lin`, `cross_lin'`), and the pairing
`x · y` is invariant (`dot_lin`). These are the hypotheses of `MathlibExt.FlagFrame`.

`mem_torus_of_col`: an element of `SU(3)` with two columns in the coordinate axes is diagonal.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open MathlibExt.FlagFrame

/-- The vectors of `ℂ³`. -/
abbrev C3 := Fin 3 → ℂ

/-- The linear map of an element of `SU(3)`. -/
def lin (g : SU 3) : C3 →ₗ[ℂ] C3 := g.1.mulVecLin

/-- The complex conjugate of `lin g`. -/
def lin' (g : SU 3) : C3 →ₗ[ℂ] C3 := (g.1.map star).mulVecLin

theorem lin_apply (g : SU 3) (x : C3) (i : Fin 3) :
    lin g x i = g.1 i 0 * x 0 + g.1 i 1 * x 1 + g.1 i 2 * x 2 :=
  Fin.sum_univ_three fun j => g.1 i j * x j

theorem lin'_apply (g : SU 3) (x : C3) (i : Fin 3) :
    lin' g x i = star (g.1 i 0) * x 0 + star (g.1 i 1) * x 1 + star (g.1 i 2) * x 2 :=
  Fin.sum_univ_three fun j => star (g.1 i j) * x j

theorem star_lin (g : SU 3) (x : C3) : star (lin g x) = lin' g (star x) := by
  funext i
  rw [Pi.star_apply, lin_apply, lin'_apply]
  simp only [star_add, star_mul', Pi.star_apply]

theorem lin_mul (g h : SU 3) (x : C3) : lin (g * h) x = lin g (lin h x) := by
  simp [lin]

theorem star_mul_self (g : SU 3) (i j : Fin 3) :
    star (g.1 0 i) * g.1 0 j + star (g.1 1 i) * g.1 1 j + star (g.1 2 i) * g.1 2 j =
      if i = j then 1 else 0 := by
  have h : star g.1 * g.1 = 1 := (unitary.mem_iff.1 g.2.1).1
  exact (Fin.sum_univ_three fun k => star (g.1 k i) * g.1 k j).symm.trans
    (congrFun (congrFun h i) j)

theorem dot_lin (g : SU 3) (x y : C3) : dotProduct (lin g x) (lin' g y) = dotProduct x y := by
  have h := star_mul_self g
  have h00 := h 0 0
  have h01 := h 0 1
  have h02 := h 0 2
  have h10 := h 1 0
  have h11 := h 1 1
  have h12 := h 1 2
  have h20 := h 2 0
  have h21 := h 2 1
  have h22 := h 2 2
  simp at h00 h01 h02 h10 h11 h12 h20 h21 h22
  rw [dot3, dot3]
  simp only [lin_apply, lin'_apply]
  simp
  linear_combination x 0 * y 0 * h00 + x 1 * y 0 * h01 + x 2 * y 0 * h02 + x 0 * y 1 * h10 +
    x 1 * y 1 * h11 + x 2 * y 1 * h12 + x 0 * y 2 * h20 + x 1 * y 2 * h21 + x 2 * y 2 * h22

theorem triple_lin (g : SU 3) (x y z : C3) :
    dotProduct (crossProduct (lin g x) (lin g y)) (lin g z) = dotProduct (crossProduct x y) z := by
  have h : g.1.det = 1 := g.2.2
  rw [g.1.det_fin_three] at h
  rw [dot3, dot3]
  simp only [cross0, cross1, cross2, lin_apply]
  linear_combination ((x 1 * y 2 - x 2 * y 1) * z 0 + (x 2 * y 0 - x 0 * y 2) * z 1 +
    (x 0 * y 1 - x 1 * y 0) * z 2) * h

theorem lin_inv (g : SU 3) (x : C3) : lin g (lin g⁻¹ x) = x := by
  rw [← lin_mul, mul_inv_cancel]; simp [lin]

theorem cross_lin (g : SU 3) (x y : C3) :
    crossProduct (lin g x) (lin g y) = lin' g (crossProduct x y) := by
  refine dotProduct_eq _ _ fun w => ?_
  have h1 := triple_lin g x y (lin g⁻¹ w)
  have h2 := dot_lin g (lin g⁻¹ w) (crossProduct x y)
  rw [lin_inv] at h1 h2
  rw [h1, dotProduct_comm (lin' g _), h2, dotProduct_comm]

theorem star_cross (x y : C3) :
    star (crossProduct x y) = crossProduct (star x) (star y) := by
  refine funext3 ?_ ?_ ?_ <;> simp [cross0, cross1, cross2]

theorem cross_lin' (g : SU 3) (x y : C3) :
    crossProduct (lin' g x) (lin' g y) = lin g (crossProduct x y) := by
  have h := congrArg star (cross_lin g (star x) (star y))
  rw [star_cross, star_lin, star_lin, star_star, star_star] at h
  rw [h, ← star_star (lin g (crossProduct x y)), star_lin, star_cross]

/-- An element of `SU(3)` with the first and the last column in the axes is diagonal. -/
theorem mem_torus_of_col (g : SU 3) (h1 : g.1 1 0 = 0) (h2 : g.1 2 0 = 0) (h3 : g.1 0 2 = 0)
    (h4 : g.1 1 2 = 0) : g ∈ torusSU3 := by
  have a := star_mul_self g 0 0
  have b := star_mul_self g 0 1
  have c := star_mul_self g 2 2
  have d := star_mul_self g 2 1
  simp [h1, h2, h3, h4] at a b c d
  have h5 : g.1 0 1 = 0 := b.resolve_left fun h => by rw [h] at a; simp at a
  have h6 : g.1 2 1 = 0 := d.resolve_left fun h => by rw [h] at c; simp at c
  intro i j hij
  fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | assumption

/-! ## The unitary frame of an orthogonal pair -/

/-- The rows of the unitary frame with first column `p` and last column `star q`. -/
def frameRows (p q : C3) : Fin 3 → Fin 3 → ℂ :=
  fun i => ![p i, crossProduct q (star p) i, star (q i)]

theorem mem_iff : ∀ A, A ∈ SU 3 ↔ star A * A = 1 ∧
    A 0 0 * A 1 1 * A 2 2 - A 0 0 * A 1 2 * A 2 1 - A 0 1 * A 1 0 * A 2 2 +
    A 0 1 * A 1 2 * A 2 0 + A 0 2 * A 1 0 * A 2 1 - A 0 2 * A 1 1 * A 2 0 = 1 := fun A =>
  and_congr ⟨fun h => (unitary.mem_iff.1 h).1, fun h =>
    unitary.mem_iff.2 ⟨h, (star A).mul_eq_one_comm.1 h⟩⟩ (by rw [← A.det_fin_three]; rfl)

theorem frameRows_mem {p q : C3} (hp : dotProduct p (star p) = 1)
    (hq : dotProduct q (star q) = 1) (h0 : dotProduct p q = 0) : frameRows p q ∈ SU 3 := by
  have h0' := congrArg star h0
  rw [dot3] at hp hq h0 h0'
  simp only [Pi.star_apply, star_add, star_mul', star_zero] at hp hq h0'
  have hm : star (crossProduct q (star p) 0) * crossProduct q (star p) 0 +
      star (crossProduct q (star p) 1) * crossProduct q (star p) 1 +
      star (crossProduct q (star p) 2) * crossProduct q (star p) 2 = 1 := by
    simp only [cross0, cross1, cross2, star_sub, star_mul', star_star, Pi.star_apply]
    linear_combination (q 0 * star (q 0) + q 1 * star (q 1) + q 2 * star (q 2)) * hp + hq -
      (p 0 * q 0 + p 1 * q 1 + p 2 * q 2) * h0'
  refine (mem_iff _).2 ⟨?_, ?_⟩
  · funext i j
    change ∑ k, star (frameRows p q k i) * frameRows p q k j = _
    rw [Fin.sum_univ_three]
    fin_cases i <;> fin_cases j <;>
      simp [frameRows, cross0, cross1, cross2] <;> simp [cross0, cross1, cross2] at hm hp hq h0' <;>
      first
        | ring1
        | linear_combination hp
        | linear_combination hq
        | linear_combination h0
        | linear_combination h0'
        | linear_combination hm
  · simp only [cross0, cross1, cross2, star_sub, star_mul', star_star, Pi.star_apply] at hm
    simp only [frameRows, cross0, cross1, cross2, Pi.star_apply]
    simp only [← starRingEnd_apply] at hm ⊢
    simp
    linear_combination hm

/-- The unitary frame of an orthogonal pair of unit vectors. -/
def frame (p q : C3) (hp : dotProduct p (star p) = 1) (hq : dotProduct q (star q) = 1)
    (h0 : dotProduct p q = 0) : SU 3 := ⟨frameRows p q, frameRows_mem hp hq h0⟩

end QOU.Eightfold.ButruilleNK.Flag
