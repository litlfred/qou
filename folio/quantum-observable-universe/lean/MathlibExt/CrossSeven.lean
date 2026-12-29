import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
# The cross product of seven-dimensional space

Let `R` be a commutative ring. `cross7` is the bilinear product on `R⁷` of the imaginary octonions,
in the basis where the 3-form `(x × y) · z` is
`e¹²³ + e¹⁴⁵ + e¹⁶⁷ + e²⁴⁶ - e²⁵⁷ - e³⁴⁷ - e³⁵⁶`.

* `cross7_cross7`: `x × (x × y) = (x · y) x - (x · x) y`.
* `form7_swap`, `form7_cycle`: the 3-form is alternating.
* `turn7`: for `3 r² = a · a` the map `y ↦ -r² y + r (a × y) + (a · y) a` multiplies the scalar
  product by `4 r⁴`, and it is `2 r²` times an automorphism of the cross product. For the
  octonions it is conjugation with `r + a`, whose cube is a scalar.

There is no division in these statements.

## References

* R. L. Bryant, *Metrics with exceptional holonomy*, §2.
* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.
-/

namespace MathlibExt.CrossSeven

variable {R : Type*} [CommRing R]

/-- The space `R⁷`. -/
abbrev V7 (R : Type*) := Fin 7 → R

/-- The components of the cross product. -/
def crossFun (x y : V7 R) : V7 R := ![
  x 1 * y 2 - x 2 * y 1 + (x 3 * y 4 - x 4 * y 3) + (x 5 * y 6 - x 6 * y 5),
  x 2 * y 0 - x 0 * y 2 + (x 3 * y 5 - x 5 * y 3) - (x 4 * y 6 - x 6 * y 4),
  x 0 * y 1 - x 1 * y 0 - (x 3 * y 6 - x 6 * y 3) - (x 4 * y 5 - x 5 * y 4),
  x 4 * y 0 - x 0 * y 4 + (x 5 * y 1 - x 1 * y 5) - (x 6 * y 2 - x 2 * y 6),
  x 0 * y 3 - x 3 * y 0 - (x 6 * y 1 - x 1 * y 6) - (x 5 * y 2 - x 2 * y 5),
  x 6 * y 0 - x 0 * y 6 + (x 1 * y 3 - x 3 * y 1) - (x 2 * y 4 - x 4 * y 2),
  x 0 * y 5 - x 5 * y 0 - (x 1 * y 4 - x 4 * y 1) - (x 2 * y 3 - x 3 * y 2)]

/-- The cross product of `R⁷`. -/
def cross7 : V7 R →ₗ[R] V7 R →ₗ[R] V7 R :=
  LinearMap.mk₂ R crossFun
    (fun x x' y => by ext i; fin_cases i <;> simp [crossFun] <;> ring)
    (fun c x y => by ext i; fin_cases i <;> simp [crossFun] <;> ring)
    (fun x y y' => by ext i; fin_cases i <;> simp [crossFun] <;> ring)
    (fun c x y => by ext i; fin_cases i <;> simp [crossFun] <;> ring)

theorem cross7_apply (x y : V7 R) : cross7 x y = crossFun x y := rfl

theorem cross7_0 (x y : V7 R) : cross7 x y 0 =
    x 1 * y 2 - x 2 * y 1 + (x 3 * y 4 - x 4 * y 3) + (x 5 * y 6 - x 6 * y 5) := rfl

theorem cross7_1 (x y : V7 R) : cross7 x y 1 =
    x 2 * y 0 - x 0 * y 2 + (x 3 * y 5 - x 5 * y 3) - (x 4 * y 6 - x 6 * y 4) := rfl

theorem cross7_2 (x y : V7 R) : cross7 x y 2 =
    x 0 * y 1 - x 1 * y 0 - (x 3 * y 6 - x 6 * y 3) - (x 4 * y 5 - x 5 * y 4) := rfl

theorem cross7_3 (x y : V7 R) : cross7 x y 3 =
    x 4 * y 0 - x 0 * y 4 + (x 5 * y 1 - x 1 * y 5) - (x 6 * y 2 - x 2 * y 6) := rfl

theorem cross7_4 (x y : V7 R) : cross7 x y 4 =
    x 0 * y 3 - x 3 * y 0 - (x 6 * y 1 - x 1 * y 6) - (x 5 * y 2 - x 2 * y 5) := rfl

theorem cross7_5 (x y : V7 R) : cross7 x y 5 =
    x 6 * y 0 - x 0 * y 6 + (x 1 * y 3 - x 3 * y 1) - (x 2 * y 4 - x 4 * y 2) := rfl

theorem cross7_6 (x y : V7 R) : cross7 x y 6 =
    x 0 * y 5 - x 5 * y 0 - (x 1 * y 4 - x 4 * y 1) - (x 2 * y 3 - x 3 * y 2) := rfl

theorem dot7 (x y : V7 R) : x ⬝ᵥ y = x 0 * y 0 + x 1 * y 1 + x 2 * y 2 + x 3 * y 3 + x 4 * y 4 +
    x 5 * y 5 + x 6 * y 6 := Fin.sum_univ_seven _

theorem cross7_self (x : V7 R) : cross7 x x = 0 := by
  rw [cross7_apply]; ext i; fin_cases i <;> simp [crossFun] <;> ring

theorem cross7_swap (x y : V7 R) : cross7 y x = -cross7 x y := by
  rw [cross7_apply, cross7_apply]; ext i; fin_cases i <;> simp [crossFun] <;> ring

theorem form7_swap (x y z : V7 R) : cross7 x y ⬝ᵥ z = -(cross7 x z ⬝ᵥ y) := by
  simp only [dot7, cross7_0, cross7_1, cross7_2, cross7_3, cross7_4, cross7_5, cross7_6]; ring

theorem form7_cycle (x y z : V7 R) : cross7 x y ⬝ᵥ z = cross7 y z ⬝ᵥ x := by
  simp only [dot7, cross7_0, cross7_1, cross7_2, cross7_3, cross7_4, cross7_5, cross7_6]; ring

theorem cross7_dot_left (x y : V7 R) : cross7 x y ⬝ᵥ x = 0 := by
  simp only [dot7, cross7_0, cross7_1, cross7_2, cross7_3, cross7_4, cross7_5, cross7_6]; ring

theorem cross7_dot_right (x y : V7 R) : cross7 x y ⬝ᵥ y = 0 := by
  simp only [dot7, cross7_0, cross7_1, cross7_2, cross7_3, cross7_4, cross7_5, cross7_6]; ring

/-- The square of `x × ·`. -/
theorem cross7_cross7 (x y : V7 R) : cross7 x (cross7 x y) = (x ⬝ᵥ y) • x - (x ⬝ᵥ x) • y := by
  refine funext fun i => ?_
  simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, dot7]
  fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, cross7_0,
    cross7_1, cross7_2, cross7_3, cross7_4, cross7_5, cross7_6] <;> ring

theorem cross7_dot_cross7 (x y z : V7 R) : cross7 x y ⬝ᵥ cross7 x z =
    (x ⬝ᵥ x) * (y ⬝ᵥ z) - (x ⬝ᵥ y) * (x ⬝ᵥ z) := by
  rw [form7_swap, cross7_cross7, sub_dotProduct, smul_dotProduct, smul_dotProduct, smul_eq_mul,
    smul_eq_mul, dotProduct_comm z y]
  ring

/-- The map `y ↦ -r² y + r (a × y) + (a · y) a`. -/
def turn7 (r : R) (a : V7 R) : V7 R →ₗ[R] V7 R where
  toFun y := r • cross7 a y - (r * r) • y + (a ⬝ᵥ y) • a
  map_add' y z := by simp only [map_add, dotProduct_add]; module
  map_smul' c y := by
    simp only [map_smul, dotProduct_smul, smul_eq_mul, RingHom.id_apply]; module

theorem turn7_apply (r : R) (a y : V7 R) :
    turn7 r a y = r • cross7 a y - (r * r) • y + (a ⬝ᵥ y) • a := rfl

theorem cross7_polar (x y z : V7 R) : cross7 x (cross7 y z) =
    (x ⬝ᵥ z) • y + (y ⬝ᵥ z) • x - (2 * (x ⬝ᵥ y)) • z - cross7 y (cross7 x z) := by
  have h1 := cross7_cross7 (x + y) z
  have h2 := cross7_cross7 x z
  have h3 := cross7_cross7 y z
  simp only [map_add, LinearMap.add_apply, add_dotProduct, dotProduct_add,
    dotProduct_comm y x] at h1
  linear_combination (norm := module) h1 - h2 - h3

theorem cross7_cross7_left (x y z : V7 R) : cross7 (cross7 x y) z =
    (2 * (x ⬝ᵥ z)) • y - (y ⬝ᵥ z) • x - (x ⬝ᵥ y) • z - cross7 x (cross7 y z) := by
  have h1 := cross7_polar z x y
  have h2 := cross7_swap (cross7 x y) z
  have h3 : cross7 x (cross7 z y) = -cross7 x (cross7 y z) := by rw [cross7_swap y z, map_neg]
  rw [dotProduct_comm z y, dotProduct_comm z x] at h1
  linear_combination (norm := module) -h1 + h2 + h3

theorem cross7_turn_aux1 (a y z : V7 R) :
    (3 : R) • ((a ⬝ᵥ z) • y - (a ⬝ᵥ y) • z) - cross7 y (cross7 a z) - cross7 (cross7 a y) z =
      (2 : R) • cross7 a (cross7 y z) := by
  linear_combination (norm := module) -cross7_cross7_left a y z - cross7_polar a y z

theorem cross7_turn_aux2 (a y z : V7 R) :
    (a ⬝ᵥ a) • cross7 y z + (a ⬝ᵥ z) • cross7 a y - (a ⬝ᵥ y) • cross7 a z +
      cross7 (cross7 a y) (cross7 a z) = (2 * (a ⬝ᵥ cross7 y z)) • a := by
  have h1 := cross7_polar (cross7 a y) a z
  have h2 := congrArg (cross7 a) (cross7_cross7_left a y z)
  have h3 := cross7_cross7 a (cross7 y z)
  have h4 : cross7 a y ⬝ᵥ z = a ⬝ᵥ cross7 y z := by rw [form7_cycle, dotProduct_comm]
  simp only [map_sub, map_smul, cross7_self, h3] at h2
  rw [cross7_dot_left, h4] at h1
  linear_combination (norm := module) h1 - h2

variable {r : R} {a : V7 R} (h : 3 * (r * r) = a ⬝ᵥ a)

include h

/-- **`turn7 r a` is a multiple of an automorphism of the cross product.** -/
theorem cross7_turn7 (y z : V7 R) : cross7 (turn7 r a y) (turn7 r a z) =
    (2 * (r * r)) • turn7 r a (cross7 y z) := by
  have h1 := cross7_turn_aux1 a y z
  have h2 := cross7_turn_aux2 a y z
  have h3 : cross7 (cross7 a y) a = (a ⬝ᵥ a) • y - (a ⬝ᵥ y) • a := by
    rw [cross7_swap, cross7_cross7]; module
  have h4 : cross7 y a = -cross7 a y := cross7_swap a y
  simp only [turn7_apply, map_add, map_sub, map_smul, LinearMap.add_apply, LinearMap.sub_apply,
    LinearMap.smul_apply, cross7_cross7, cross7_self, h3, h4, ← h] at h1 h2 ⊢
  linear_combination (norm := module) (r * r * r) • h1 + (r * r) • h2

/-- `turn7 r a` multiplies the scalar product by `4 r⁴`. -/
theorem turn7_dot_turn7 (y z : V7 R) : turn7 r a y ⬝ᵥ turn7 r a z =
    (2 * (r * r)) * (2 * (r * r)) * (y ⬝ᵥ z) := by
  have h1 := cross7_dot_cross7 a y z
  have h2 : cross7 a y ⬝ᵥ a = 0 := cross7_dot_left a y
  have h3 : a ⬝ᵥ cross7 a z = 0 := by rw [dotProduct_comm]; exact cross7_dot_left a z
  have h4 : y ⬝ᵥ cross7 a z = -(cross7 a y ⬝ᵥ z) := by rw [dotProduct_comm, form7_swap]
  have h5 : y ⬝ᵥ a = a ⬝ᵥ y := dotProduct_comm y a
  simp only [turn7_apply, add_dotProduct, sub_dotProduct, smul_dotProduct, dotProduct_add,
    dotProduct_sub, dotProduct_smul, smul_eq_mul, h1, h2, h3, h4, h5, ← h]
  ring

theorem form7_turn7 (y z w : V7 R) :
    cross7 (turn7 r a y) (turn7 r a z) ⬝ᵥ turn7 r a w =
      (2 * (r * r)) ^ 3 * (cross7 y z ⬝ᵥ w) := by
  rw [cross7_turn7 h, smul_dotProduct, turn7_dot_turn7 h, smul_eq_mul]
  ring

omit h

/-- **Transitivity.** Let `p` and `q` be unit vectors, `r = 1 + p · q` and `s² = 1 + 2 (p · q)`.
Then the automorphism of `s (p + q) + p × q` moves `p` to `q`. -/
theorem exists_turn7 {p q : V7 R} (hp : p ⬝ᵥ p = 1) (hq : q ⬝ᵥ q = 1) {s : R}
    (hs : s * s = 1 + 2 * (p ⬝ᵥ q)) :
    3 * ((1 + p ⬝ᵥ q) * (1 + p ⬝ᵥ q)) =
        (s • (p + q) + cross7 p q) ⬝ᵥ (s • (p + q) + cross7 p q) ∧
      turn7 (1 + p ⬝ᵥ q) (s • (p + q) + cross7 p q) p =
        (2 * ((1 + p ⬝ᵥ q) * (1 + p ⬝ᵥ q))) • q := by
  have h1 := cross7_dot_cross7 p q q
  have h2 : p ⬝ᵥ cross7 p q = 0 := by rw [dotProduct_comm]; exact cross7_dot_left p q
  have h3 : q ⬝ᵥ cross7 p q = 0 := by rw [dotProduct_comm]; exact cross7_dot_right p q
  have h4 : q ⬝ᵥ p = p ⬝ᵥ q := dotProduct_comm q p
  have h5 : cross7 q p = -cross7 p q := cross7_swap p q
  have h6 : cross7 (cross7 p q) p = q - (p ⬝ᵥ q) • p := by
    rw [cross7_swap, cross7_cross7, hp]; module
  constructor
  · simp only [add_dotProduct, smul_dotProduct, dotProduct_add, dotProduct_smul, smul_eq_mul, h1,
      h2, h3, h4, hp, hq, cross7_dot_left, cross7_dot_right]
    linear_combination (-(2 + 2 * (p ⬝ᵥ q))) * hs
  · simp only [turn7_apply, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
      add_dotProduct, smul_dotProduct, smul_eq_mul, cross7_self, cross7_dot_left, h4, h5, h6, hp]
    linear_combination (norm := module) hs • ((1 + p ⬝ᵥ q) • (p + q))

end MathlibExt.CrossSeven
