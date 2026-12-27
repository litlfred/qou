import QOU.Core.SlTwoForm
import Mathlib.Tactic.Ring

/-!
# The volume form of the unit quaternions: algebra over a commutative ring

A unit quaternion is `x = (x₀, x₁, x₂, x₃)` with `x₀² + x₁² + x₂² + x₃² = 1`. Let `a, b, c` be tangent vectors at `x`, so
`x ⬝ a = x ⬝ b = x ⬝ c = 0`. The volume form is `sig x a b c`, the determinant of the four vectors.

* `tri_tail`: the form `dx₁ ∧ dx₂ ∧ dx₃` is `x₀` times the volume form.
* `div_radial`: the exterior derivative of `ψ(x₀) (x₁ dx₂∧dx₃ + x₂ dx₃∧dx₁ + x₃ dx₁∧dx₂)` is `3 x₀ ψ - (1 - x₀²) ψ'` times the volume form.
* `tri_gnomonic`: the form in the coordinates `xᵢ / x₀`.
* `tri_left`: the invariant form `h ∧ e ∧ f` of `SL₂`, restricted to the unit quaternions, is `-2` times the volume form.
-/

set_option autoImplicit false

namespace QOU.Core.SphereForm

open QOU.Core.SlTwoForm

variable {R : Type*} [CommRing R]

/-- The imaginary part. -/
def tail (x : Fin 4 → R) : Fin 3 → R := ![x 1, x 2, x 3]

/-- The determinant of four vectors. -/
def sig (x a b c : Fin 4 → R) : R := x 0 * tri (tail a) (tail b) (tail c) -
  (a 0 * tri (tail x) (tail b) (tail c) - b 0 * tri (tail x) (tail a) (tail c) + c 0 * tri (tail x) (tail a) (tail b))

/-- The scalar product. -/
def dot (x y : Fin 4 → R) : R := x 0 * y 0 + x 1 * y 1 + x 2 * y 2 + x 3 * y 3

theorem tri_tail {x a b c : Fin 4 → R} (h : dot x x = 1) (ha : dot x a = 0) (hb : dot x b = 0) (hc : dot x c = 0) :
    tri (tail a) (tail b) (tail c) = x 0 * sig x a b c := by
  have e : x 0 * sig x a b c = dot x x * tri (tail a) (tail b) (tail c) - dot x a * tri (tail x) (tail b) (tail c) +
      dot x b * tri (tail x) (tail a) (tail c) - dot x c * tri (tail x) (tail a) (tail b) := by
    simp only [sig, tri, tail, dot, vec_zero, vec_one, vec_two]; ring
  rw [e, h, ha, hb, hc]; ring

theorem div_radial {x a b c : Fin 4 → R} (h : dot x x = 1) (ha : dot x a = 0) (hb : dot x b = 0) (hc : dot x c = 0) (s t : R) :
    3 * s * tri (tail a) (tail b) (tail c) +
      t * (a 0 * tri (tail x) (tail b) (tail c) - b 0 * tri (tail x) (tail a) (tail c) + c 0 * tri (tail x) (tail a) (tail b)) =
        (3 * x 0 * s - (1 - x 0 ^ 2) * t) * sig x a b c := by
  have e := tri_tail h ha hb hc
  have e2 : a 0 * tri (tail x) (tail b) (tail c) - b 0 * tri (tail x) (tail a) (tail c) + c 0 * tri (tail x) (tail a) (tail b) =
      x 0 * tri (tail a) (tail b) (tail c) - sig x a b c := by rw [sig]; ring
  rw [e2, e]; ring

theorem tri_gnomonic (x a b c : Fin 4 → R) :
    tri (fun i => x 0 * tail a i - a 0 * tail x i) (fun i => x 0 * tail b i - b 0 * tail x i) (fun i => x 0 * tail c i - c 0 * tail x i) =
      x 0 ^ 2 * sig x a b c := by
  simp only [sig, tri, tail, vec_zero, vec_one, vec_two]; ring

theorem sig_neg (x a b c : Fin 4 → R) : sig (-x) (-a) (-b) (-c) = sig x a b c := by
  simp only [sig, tri, tail, vec_zero, vec_one, vec_two, Pi.neg_apply]; ring

/-- The entries `h, e, f` of `g⁻¹ y` for `g` with the rows `x₀ + i x₁, x₂ + i x₃` and `-x₂ + i x₃, x₀ - i x₁`. -/
def quatLeft (i : R) (x y : Fin 4 → R) : Fin 3 → R :=
  left (x 0 + x 1 * i) (x 2 + x 3 * i) (-x 2 + x 3 * i) (x 0 - x 1 * i) (y 0 + y 1 * i) (y 2 + y 3 * i) (-y 2 + y 3 * i) (y 0 - y 1 * i)

theorem tri_quatLeft {i : R} (hi : i ^ 2 = -1) {x a b c : Fin 4 → R} (h : dot x x = 1) (ha : dot x a = 0) (hb : dot x b = 0)
    (hc : dot x c = 0) : tri (quatLeft i x a) (quatLeft i x b) (quatLeft i x c) = -2 * sig x a b c := by
  have e : ∀ y, dot x y = 0 → quatLeft i x y = ![i * (x 0 * y 1 - x 1 * y 0 + x 3 * y 2 - x 2 * y 3),
      (x 0 * y 2 - x 2 * y 0 + x 1 * y 3 - x 3 * y 1) + i * (x 0 * y 3 - x 3 * y 0 + x 2 * y 1 - x 1 * y 2),
      -(x 0 * y 2 - x 2 * y 0 + x 1 * y 3 - x 3 * y 1) + i * (x 0 * y 3 - x 3 * y 0 + x 2 * y 1 - x 1 * y 2)] := fun y hy => by
    simp only [dot] at hy
    simp only [quatLeft, left]
    funext k
    fin_cases k
    · show (x 0 - x 1 * i) * (y 0 + y 1 * i) - (x 2 + x 3 * i) * (-y 2 + y 3 * i) = _
      show _ = i * (x 0 * y 1 - x 1 * y 0 + x 3 * y 2 - x 2 * y 3)
      linear_combination hy - (x 1 * y 1 + x 3 * y 3) * hi
    · show (x 0 - x 1 * i) * (y 2 + y 3 * i) - (x 2 + x 3 * i) * (y 0 - y 1 * i) = 
        (x 0 * y 2 - x 2 * y 0 + x 1 * y 3 - x 3 * y 1) + i * (x 0 * y 3 - x 3 * y 0 + x 2 * y 1 - x 1 * y 2)
      linear_combination (x 3 * y 1 - x 1 * y 3) * hi
    · show (x 0 + x 1 * i) * (-y 2 + y 3 * i) - (-x 2 + x 3 * i) * (y 0 + y 1 * i) =
        -(x 0 * y 2 - x 2 * y 0 + x 1 * y 3 - x 3 * y 1) + i * (x 0 * y 3 - x 3 * y 0 + x 2 * y 1 - x 1 * y 2)
      linear_combination (x 1 * y 3 - x 3 * y 1) * hi
  -- left translation has the determinant `1`
  let m : (Fin 4 → R) → Fin 3 → R := fun y => ![x 0 * y 1 - x 1 * y 0 + x 3 * y 2 - x 2 * y 3,
    x 0 * y 2 - x 2 * y 0 + x 1 * y 3 - x 3 * y 1, x 0 * y 3 - x 3 * y 0 + x 2 * y 1 - x 1 * y 2]
  have e1 : tri (quatLeft i x a) (quatLeft i x b) (quatLeft i x c) = 2 * i ^ 2 * tri (m a) (m b) (m c) := by
    rw [e a ha, e b hb, e c hc]
    simp only [tri, m, vec_zero, vec_one, vec_two]; ring
  have e2 : tri (m a) (m b) (m c) = dot x x * sig x a b c := by
    simp only [tri, m, sig, tail, dot, vec_zero, vec_one, vec_two]; ring
  rw [e1, e2, h, hi]; ring

end QOU.Core.SphereForm
