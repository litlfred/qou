import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# A loop value on Bring's surface whose quadratic extension is a symmetric double cover

Bring's surface is `e₁ = e₂ = e₃ = 0` in five coordinates, so the coordinates of a point are the roots
of `x⁵ + a x + b` with `a = e₄`, `b = -e₅`. Let `D = 256 a⁵ + 3125 b⁴` and let `W` satisfy `W² = -5 a`.
Put `X = 125 b² + 16 a² W` and `Y = 125 b² - 16 a² W`, exchanged by `W ↦ -W`.

Proved over every commutative ring:

* `vandermonde_sq`: on Bring's surface `b Δ² = b D`, with `Δ` the product of the differences of the
  coordinates. Where `b` is not a zero divisor, `D = Δ²` (`vandermonde_sq_of_regular`).
* `norm_eq`, `trace_eq`: `X Y = 5 D` and `X² + Y² = 10 (3125 b⁴ - 256 a⁵)`.
* `loop_value`: if `5 D` is invertible, `q = X² / (5 D)` is a unit with inverse `Y² / (5 D)`, so
  `q + q⁻¹ = δ` with `D δ = 2 (3125 b⁴ - 256 a⁵)`, which does not contain `W`.
* `different_sq`: `D² (δ² - 4) = (-5 a) (1600 a² b²)²`. So `δ² - 4` is `-5 a` times a square, and the
  extension by a root of `x² - δ x + 1` is the extension by `W`.
* `crossing_inverse`, `crossing_sum`: for a cup-cap `e` with `e² = δ e`, the crossings `q - e` and
  `q⁻¹ - e` are inverse to each other, they are exchanged with `q` and `q⁻¹`, and their sum is
  `δ - 2 e`.

The zeros of `a` on Bring's surface are the 24 points with stabiliser of order five, each of
multiplicity one by Bézout; that count is not formalised here.
-/

namespace QOU.BringsSurface.BringLoopValue

variable {R : Type*} [CommRing R]

/-- The difference product of five elements. -/
def diffProd (x₁ x₂ x₃ x₄ x₅ : R) : R :=
  (x₁ - x₂) * (x₁ - x₃) * (x₁ - x₄) * (x₁ - x₅) * (x₂ - x₃) * (x₂ - x₄) * (x₂ - x₅) *
    (x₃ - x₄) * (x₃ - x₅) * (x₄ - x₅)

/-- At a root `x` whose four partners have elementary symmetric functions `s₁, …, s₄`, the product of the
differences times `x` is `-(4 a x + 5 b)`. -/
theorem root_diff (x y z u v a b : R)
    (h1 : x + y + z + u + v = 0)
    (h2 : x * y + x * z + x * u + x * v + y * z + y * u + y * v + z * u + z * v + u * v = 0)
    (h3 : x * y * z + x * y * u + x * y * v + x * z * u + x * z * v + x * u * v + y * z * u +
      y * z * v + y * u * v + z * u * v = 0)
    (h4 : x * y * z * u + x * y * z * v + x * y * u * v + x * z * u * v + y * z * u * v = a)
    (h5 : x * y * z * u * v = -b) :
    x * ((x - y) * (x - z) * (x - u) * (x - v)) = -(4 * a * x + 5 * b) := by
  linear_combination x ^ 4 * h1 - 2 * x ^ 3 * h2 + 3 * x ^ 2 * h3 - 4 * x * h4 + 5 * h5

/-- The product over ordered pairs is the square of the product over unordered pairs. -/
theorem pair_product (x₁ x₂ x₃ x₄ x₅ d₁₂ d₁₃ d₁₄ d₁₅ d₂₃ d₂₄ d₂₅ d₃₄ d₃₅ d₄₅ : R) :
    (x₁ * x₂ * x₃ * x₄ * x₅) * (d₁₂ * d₁₃ * d₁₄ * d₁₅ * d₂₃ * d₂₄ * d₂₅ * d₃₄ * d₃₅ * d₄₅) ^ 2 =
      (x₁ * (d₁₂ * d₁₃ * d₁₄ * d₁₅)) * (x₂ * (-d₁₂ * d₂₃ * d₂₄ * d₂₅)) *
      (x₃ * (-d₁₃ * -d₂₃ * d₃₄ * d₃₅)) * (x₄ * (-d₁₄ * -d₂₄ * -d₃₄ * d₄₅)) *
      (x₅ * (-d₁₅ * -d₂₅ * -d₃₅ * -d₄₅)) := by
  ring

theorem neg_five (p₁ p₂ p₃ p₄ p₅ : R) :
    -p₁ * -p₂ * -p₃ * -p₄ * -p₅ = -(p₁ * p₂ * p₃ * p₄ * p₅) := by
  ring

theorem vandermonde_sq (x₁ x₂ x₃ x₄ x₅ a b : R)
    (h1 : x₁ + x₂ + x₃ + x₄ + x₅ = 0)
    (h2 : x₁ * x₂ + x₁ * x₃ + x₁ * x₄ + x₁ * x₅ + x₂ * x₃ + x₂ * x₄ + x₂ * x₅ + x₃ * x₄ + x₃ * x₅ +
      x₄ * x₅ = 0)
    (h3 : x₁ * x₂ * x₃ + x₁ * x₂ * x₄ + x₁ * x₂ * x₅ + x₁ * x₃ * x₄ + x₁ * x₃ * x₅ + x₁ * x₄ * x₅ +
      x₂ * x₃ * x₄ + x₂ * x₃ * x₅ + x₂ * x₄ * x₅ + x₃ * x₄ * x₅ = 0)
    (h4 : x₁ * x₂ * x₃ * x₄ + x₁ * x₂ * x₃ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅ +
      x₂ * x₃ * x₄ * x₅ = a)
    (h5 : x₁ * x₂ * x₃ * x₄ * x₅ = -b) :
    b * diffProd x₁ x₂ x₃ x₄ x₅ ^ 2 = b * (256 * a ^ 5 + 3125 * b ^ 4) := by
  have r1 := root_diff x₁ x₂ x₃ x₄ x₅ a b h1 h2 h3 h4 h5
  have r2 := root_diff x₂ x₁ x₃ x₄ x₅ a b (by linear_combination h1) (by linear_combination h2)
    (by linear_combination h3) (by linear_combination h4) (by linear_combination h5)
  have r3 := root_diff x₃ x₁ x₂ x₄ x₅ a b (by linear_combination h1) (by linear_combination h2)
    (by linear_combination h3) (by linear_combination h4) (by linear_combination h5)
  have r4 := root_diff x₄ x₁ x₂ x₃ x₅ a b (by linear_combination h1) (by linear_combination h2)
    (by linear_combination h3) (by linear_combination h4) (by linear_combination h5)
  have r5 := root_diff x₅ x₁ x₂ x₃ x₄ a b (by linear_combination h1) (by linear_combination h2)
    (by linear_combination h3) (by linear_combination h4) (by linear_combination h5)
  -- the product of the five left sides is `e₅ Δ²`
  have hL : (x₁ * x₂ * x₃ * x₄ * x₅) * diffProd x₁ x₂ x₃ x₄ x₅ ^ 2 =
      (x₁ * ((x₁ - x₂) * (x₁ - x₃) * (x₁ - x₄) * (x₁ - x₅))) *
      (x₂ * ((x₂ - x₁) * (x₂ - x₃) * (x₂ - x₄) * (x₂ - x₅))) *
      (x₃ * ((x₃ - x₁) * (x₃ - x₂) * (x₃ - x₄) * (x₃ - x₅))) *
      (x₄ * ((x₄ - x₁) * (x₄ - x₂) * (x₄ - x₃) * (x₄ - x₅))) *
      (x₅ * ((x₅ - x₁) * (x₅ - x₂) * (x₅ - x₃) * (x₅ - x₄))) := by
    have h := pair_product x₁ x₂ x₃ x₄ x₅ (x₁ - x₂) (x₁ - x₃) (x₁ - x₄) (x₁ - x₅) (x₂ - x₃)
      (x₂ - x₄) (x₂ - x₅) (x₃ - x₄) (x₃ - x₅) (x₄ - x₅)
    simpa only [neg_sub, diffProd] using h
  rw [r1, r2, r3, r4, r5, h5, neg_five] at hL
  -- the product of the five right sides, by the symmetric functions
  have hR : (4 * a * x₁ + 5 * b) * (4 * a * x₂ + 5 * b) * (4 * a * x₃ + 5 * b) *
      (4 * a * x₄ + 5 * b) * (4 * a * x₅ + 5 * b) = b * (256 * a ^ 5 + 3125 * b ^ 4) := by
    linear_combination (4 * a) ^ 5 * h5 + (4 * a) ^ 4 * (5 * b) * h4 + (4 * a) ^ 3 * (5 * b) ^ 2 * h3 +
      (4 * a) ^ 2 * (5 * b) ^ 3 * h2 + (4 * a) * (5 * b) ^ 4 * h1
  rw [hR, neg_mul] at hL
  exact neg_injective hL

/-- Where `e₅` is not a zero divisor, the discriminant is the square of the difference product. -/
theorem vandermonde_sq_of_regular (x₁ x₂ x₃ x₄ x₅ a b : R)
    (h1 : x₁ + x₂ + x₃ + x₄ + x₅ = 0)
    (h2 : x₁ * x₂ + x₁ * x₃ + x₁ * x₄ + x₁ * x₅ + x₂ * x₃ + x₂ * x₄ + x₂ * x₅ + x₃ * x₄ + x₃ * x₅ +
      x₄ * x₅ = 0)
    (h3 : x₁ * x₂ * x₃ + x₁ * x₂ * x₄ + x₁ * x₂ * x₅ + x₁ * x₃ * x₄ + x₁ * x₃ * x₅ + x₁ * x₄ * x₅ +
      x₂ * x₃ * x₄ + x₂ * x₃ * x₅ + x₂ * x₄ * x₅ + x₃ * x₄ * x₅ = 0)
    (h4 : x₁ * x₂ * x₃ * x₄ + x₁ * x₂ * x₃ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅ +
      x₂ * x₃ * x₄ * x₅ = a)
    (h5 : x₁ * x₂ * x₃ * x₄ * x₅ = -b) (hb : ∀ y : R, b * y = 0 → y = 0) :
    diffProd x₁ x₂ x₃ x₄ x₅ ^ 2 = 256 * a ^ 5 + 3125 * b ^ 4 :=
  sub_eq_zero.1 (hb _ (by
    linear_combination vandermonde_sq x₁ x₂ x₃ x₄ x₅ a b h1 h2 h3 h4 h5))

variable {a b W : R} (hW : W ^ 2 = -5 * a)
include hW

theorem norm_eq :
    (125 * b ^ 2 + 16 * a ^ 2 * W) * (125 * b ^ 2 - 16 * a ^ 2 * W) =
      5 * (256 * a ^ 5 + 3125 * b ^ 4) := by
  linear_combination (-256 * a ^ 4) * hW

theorem trace_eq :
    (125 * b ^ 2 + 16 * a ^ 2 * W) ^ 2 + (125 * b ^ 2 - 16 * a ^ 2 * W) ^ 2 =
      10 * (3125 * b ^ 4 - 256 * a ^ 5) := by
  linear_combination (512 * a ^ 4) * hW

/-- With `i` an inverse of `5 D`, the elements `X² i` and `Y² i` are inverse units with sum `δ`, and
`δ` does not contain `W`. -/
theorem loop_value (i : R) (hi : 5 * (256 * a ^ 5 + 3125 * b ^ 4) * i = 1) :
    ((125 * b ^ 2 + 16 * a ^ 2 * W) ^ 2 * i) * ((125 * b ^ 2 - 16 * a ^ 2 * W) ^ 2 * i) = 1 ∧
    (125 * b ^ 2 + 16 * a ^ 2 * W) ^ 2 * i + (125 * b ^ 2 - 16 * a ^ 2 * W) ^ 2 * i =
      10 * (3125 * b ^ 4 - 256 * a ^ 5) * i := by
  constructor
  · have h := norm_eq (b := b) hW
    calc _ = (((125 * b ^ 2 + 16 * a ^ 2 * W) * (125 * b ^ 2 - 16 * a ^ 2 * W)) * i) ^ 2 := by ring
      _ = 1 := by rw [h, hi, one_pow]
  · linear_combination i * trace_eq (b := b) hW

omit hW in
/-- `δ² - 4` is `-5 a` times a square. -/
theorem different_sq (δ : R)
    (hδ : (256 * a ^ 5 + 3125 * b ^ 4) * δ = 2 * (3125 * b ^ 4 - 256 * a ^ 5)) :
    (256 * a ^ 5 + 3125 * b ^ 4) ^ 2 * (δ ^ 2 - 4) = (-5 * a) * (1600 * a ^ 2 * b ^ 2) ^ 2 := by
  linear_combination ((256 * a ^ 5 + 3125 * b ^ 4) * δ + 2 * (3125 * b ^ 4 - 256 * a ^ 5)) * hδ

omit hW in
/-- The two crossings are inverse to each other. -/
theorem crossing_inverse {A : Type*} [Ring A] [Algebra R A] (q q' : R) (e : A)
    (hq : q * q' = 1) (he : e * e = (q + q') • e) :
    (algebraMap R A q - e) * (algebraMap R A q' - e) = 1 := by
  have h : (algebraMap R A q - e) * (algebraMap R A q' - e) =
      algebraMap R A (q * q') - (q + q') • e + e * e := by
    simp only [sub_mul, mul_sub, map_mul, Algebra.smul_def, map_add, add_mul,
      Algebra.commutes q' e]
    abel
  rw [h, he, hq, map_one]; abel

omit hW in
/-- The sum of the two crossings lies over the ring of `δ = q + q'`. -/
theorem crossing_sum {A : Type*} [Ring A] [Algebra R A] (q q' : R) (e : A) :
    (algebraMap R A q - e) + (algebraMap R A q' - e) = algebraMap R A (q + q') - (e + e) := by
  rw [map_add]; abel

end QOU.BringsSurface.BringLoopValue
