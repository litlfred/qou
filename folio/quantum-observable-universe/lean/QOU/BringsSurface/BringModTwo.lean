import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Bring's curve modulo two is the graph of Frobenius and its transpose

Let `B` be a commutative ring with `2 = 0` that contains `w` with `w² + w + 1 = 0`. Put
`x_c = (z - c)(t - c²)` for `c ∈ {0, 1, w, w²}` and `x_∞ = 1`. These five functions of two
parameters satisfy `e₁ = e₂ = 0`, and `e₃ = (t - z²)(z - t²)`. So on the quadric `e₁ = e₂ = 0`,
Bring's equation `e₃ = 0` is the union of the graph `t = z²` of Frobenius and its transpose
`z = t²`. The two graphs meet where `z⁴ = z`.
-/

set_option autoImplicit false

namespace QOU.BringModTwo

variable {B : Type*} [CommRing B] (w z t : B)

def e₁ (a b c d e : B) : B := a + b + c + d + e
def e₂ (a b c d e : B) : B :=
  a * b + a * c + a * d + a * e + b * c + b * d + b * e + c * d + c * e + d * e
def e₃ (a b c d e : B) : B :=
  a * b * c + a * b * d + a * b * e + a * c * d + a * c * e + a * d * e + b * c * d + b * c * e +
    b * d * e + c * d * e

variable {w}

theorem e₁_eq_zero (h2 : (2 : B) = 0) (hw : w ^ 2 + w + 1 = 0) :
    e₁ (z * t) ((z - 1) * (t - 1)) ((z - w) * (t - w ^ 2)) ((z - w ^ 2) * (t - w)) 1 = 0 := by
  unfold e₁
  linear_combination (-t + 2*w - z - 2) * hw + (2*t*z + 2) * h2

theorem e₂_eq_zero (h2 : (2 : B) = 0) (hw : w ^ 2 + w + 1 = 0) :
    e₂ (z * t) ((z - 1) * (t - 1)) ((z - w) * (t - w ^ 2)) ((z - w ^ 2) * (t - w)) 1 = 0 := by
  unfold e₂
  linear_combination (t^2*w - 3*t^2*z - t*w^3 + t*w^2*z + 5*t*w*z - t*w - 3*t*z^2 - 3*t*z - t + w^4 - w^3*z - w^3 + w*z^2 - w*z + 5*w - z - 5) * hw + (3*t^2*z^2 + 5*t*z + 3) * h2

/-- **The cubic is the product of the two graphs.** -/
theorem e₃_eq (h2 : (2 : B) = 0) (hw : w ^ 2 + w + 1 = 0) :
    e₃ (z * t) ((z - 1) * (t - 1)) ((z - w) * (t - w ^ 2)) ((z - w ^ 2) * (t - w)) 1 =
      (t - z ^ 2) * (z - t ^ 2) := by
  unfold e₃
  linear_combination (2*t^3*w*z - t^3*w - 3*t^3*z^2 + t^3 - 2*t^2*w^3*z + t^2*w^3 + 2*t^2*w^2*z^2 - t^2*w^2*z + 4*t^2*w*z^2 - 2*t^2*w*z + t^2*w - 3*t^2*z^3 - 3*t^2*z + 2*t*w^4*z - t*w^4 - 2*t*w^3*z^2 - t*w^3 - t*w^2*z^2 + 2*t*w^2*z + 2*t*w*z^3 - 2*t*w*z^2 + 8*t*w*z - t*w - 3*t*z^2 - 6*t*z - w^4*z + 2*w^4 + w^3*z^2 - w^3*z - 2*w^3 - w*z^3 + w*z^2 - w*z + 4*w + z^3 - 4) * hw + (2*t^3*z^3 + 4*t^2*z^2 + 4*t*z + 2) * h2

/-- On both graphs at once, `z` is fixed by the square of Frobenius. -/
theorem meet {z t : B} (h : t = z ^ 2) (h' : z = t ^ 2) : z ^ 4 = z := by
  subst h; linear_combination -h'

end QOU.BringModTwo
