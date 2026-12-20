import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Core.FiveTwoSaddleCubic — the algebra of the 5₂ saddle cubic

Algebraic lemmas extracted from `QOU/Transcendental/QCalculus/FiveTwoComplexPentagon.lean`
(per-theorem transcendental strangler, polylog batch 3, bean `qou-tnz8`; §7e of
`skills/local/qou-lean-rules.md`). In the source file they were stated over `ℂ`. Nothing in
them uses analysis, so each is proved here over a commutative ring `R`. Every denominator
`d` is replaced by an explicit inverse `e` with `d · e = 1`; a `ℂ` caller reads the field
form back with `div_eq_mul_inv` and `mul_inv_cancel₀`. The source file re-exports every
name, so `FiveTwoComplexPentagon.saddle_arg_cube'` and the rest still resolve.

The saddle cubic is `X³ − 2X² + 3X − 1`. What the lemmas say, in words:

* **Vieta.** Three elements with `a+b+c = 2`, `ab+ac+bc = 3`, `abc = 1` are each roots
  of the saddle cubic (`cubic_of_vieta`).
* **The plastic transport.** `y ↦ 1 − 1/y` carries the saddle cubic to `X³ − X + 1`
  (whose roots are the negatives of the plastic numbers), and `x ↦ 1/(1−x)` carries it
  back (`saddle_to_plastic`, `plastic_of_saddle`, `saddle_of_plastic`).
* **The pentagon arguments at the saddle are reciprocal.** For two roots `a, b`,
  `(1−a)(1−b) = (1−ab)²`, so `a₅ = 1/a₃` (`pentagon_arg_reciprocal`).
* **The angle identity's core.** `a₃³ · y₁ = −y₃` (`saddle_arg_cube`, `saddle_arg_cube'`).
* **`a₃` and its partner sum to `1`** (`saddle_argThree_add_eq_one`). Over `ℂ`, with the
  partner the complex conjugate, this is `Re a₃ = 1/2`.
* **`y² = (1−y)³` is the cubic** (`saddle_sq_eq_one_sub_cube`).

The analytic statements they serve (the complex five-term identity for the Rogers
dilogarithm and the 5₂ saddle sum rule) stay in `QOU/Transcendental/`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.FiveTwoSaddleCubic

variable {R : Type*} [CommRing R]

/-- The `5₂` saddle cubic `y³ − 2y² + 3y − 1`. -/
def fiveTwoSaddleCubic (y : R) : R :=
  y ^ 3 - 2 * y ^ 2 + 3 * y - 1

/-- The `5₂` shape cubic `z³ − z² + 1`, the Landen image of the saddle cubic. -/
def fiveTwoShapeCubic (z : R) : R :=
  z ^ 3 - z ^ 2 + 1

/-- **Vieta for the saddle cubic.** If `a + b + c = 2`, `ab + ac + bc = 3` and
`abc = 1`, then `a` is a root of `X³ − 2X² + 3X − 1`. -/
theorem cubic_of_vieta {a b c : R} (hsum : a + b + c = 2)
    (hp2 : a * b + a * c + b * c = 3) (hprod : a * b * c = 1) :
    a ^ 3 - 2 * a ^ 2 + 3 * a - 1 = 0 := by
  linear_combination a ^ 2 * hsum - a * hp2 + hprod

/-- **The 5₂ saddle cubic is the plastic cubic, transported by `y ↦ 1 − 1/y`.**
With `e = 1/y`: `((y−1)e)³ − (y−1)e + 1 = (y³ − 2y² + 3y − 1)·e³`. An identity, with
nothing reduced modulo the cubic. -/
theorem saddle_to_plastic {y e : R} (he : y * e = 1) :
    ((y - 1) * e) ^ 3 - (y - 1) * e + 1 = (y ^ 3 - 2 * y ^ 2 + 3 * y - 1) * e ^ 3 := by
  linear_combination (-(y * e + 1) * e - 1) * he

/-- A root of the saddle cubic maps to a root of `X³ − X + 1` under `y ↦ (y−1)/y`. -/
theorem plastic_of_saddle {y e : R} (he : y * e = 1)
    (h : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) :
    ((y - 1) * e) ^ 3 - (y - 1) * e + 1 = 0 := by
  linear_combination saddle_to_plastic he + e ^ 3 * h

/-- The inverse transport: with `e = 1/(1−x)`, a root `x` of `X³ − X + 1` gives a root
`e` of the saddle cubic. -/
theorem saddle_of_plastic {x e : R} (he : (1 - x) * e = 1) (h : x ^ 3 - x + 1 = 0) :
    e ^ 3 - 2 * e ^ 2 + 3 * e - 1 = 0 := by
  linear_combination e ^ 3 * h
    + (2 * e ^ 2 - 3 * e * (1 + (1 - x) * e) + (1 + (1 - x) * e + ((1 - x) * e) ^ 2)) * he

/-- **The two composite pentagon arguments at the saddle are reciprocal.**
`(1−a)(1−b) = (1−ab)²` for two roots `a, b` of the saddle cubic: with `c` the third
root (`a+b+c = 2`, `abc = 1`), the identity is the cubic at `c`. Here `e` is an inverse
of `c`. -/
theorem pentagon_arg_reciprocal {a b c e : R} (hsum : a + b + c = 2) (hprod : a * b * c = 1)
    (hcube : c ^ 3 - 2 * c ^ 2 + 3 * c - 1 = 0) (hc : c * e = 1) :
    (1 - a) * (1 - b) = (1 - a * b) ^ 2 := by
  linear_combination e ^ 2 * ((3 * c - a * b * c - 1) * hprod + (-c ^ 2) * hsum + hcube)
    - ((1 - a) * (1 - b) - (1 - a * b) ^ 2) * (1 + c * e) * hc

/-- **The angle identity's algebraic core.** For two roots `a`, `c` of the saddle
cubic (`hR` says the third root is `1/(ac)`), `(1−c)³·a + c·(1−ca)³ = 0`. -/
theorem saddle_arg_cube {a c : R}
    (hR : a ^ 2 * c + a * c ^ 2 - 2 * (a * c) + 1 = 0)
    (hC : c ^ 3 - 2 * c ^ 2 + 3 * c - 1 = 0) :
    (1 - c) ^ 3 * a + c * (1 - c * a) ^ 3 = 0 := by
  linear_combination (-(a * c ^ 3) + c ^ 4 - 2 * c ^ 3 + 3 * c ^ 2) * hR
    + (-(a * c ^ 3) + 2 * a * c ^ 2 - a - c) * hC

/-- The same in the form the pentagon uses, with `e = 1/(1−ca)`: the cube of the
composite argument `(1−c)e` times the other root is minus the real root. -/
theorem saddle_arg_cube' {a c e : R}
    (hR : a ^ 2 * c + a * c ^ 2 - 2 * (a * c) + 1 = 0)
    (hC : c ^ 3 - 2 * c ^ 2 + 3 * c - 1 = 0) (he : (1 - c * a) * e = 1) :
    ((1 - c) * e) ^ 3 * a = -c := by
  linear_combination e ^ 3 * saddle_arg_cube hR hC
    - c * (((1 - c * a) * e) ^ 2 + (1 - c * a) * e + 1) * he

/-- The pair relation `a²c + ac² − 2ac + 1 = 0` ("the third root is `1/(ac)` and the
three sum to `2`") from the symmetric functions. -/
theorem saddle_pair_rel {a b c : R} (hsum : a + b + c = 2) (hprod : a * b * c = 1) :
    a ^ 2 * c + a * c ^ 2 - 2 * (a * c) + 1 = 0 := by
  linear_combination (a * c) * hsum - hprod

/-- `1 − cb = (a−1)/a`, since `cb = 1/a`; here `e` is an inverse of `a`. -/
theorem one_sub_mul_third {a b c e : R} (hprod : a * b * c = 1) (he : a * e = 1) :
    1 - c * b = (a - 1) * e := by
  linear_combination (c * b - 1) * he - e * hprod

/-- The cleared form of `saddle_argThree_add_eq_one`:
`(1−c)·((1−cb) + (1−ca)) = (1−ca)(1−cb)` for the three roots. -/
theorem saddle_argThree_cleared {a b c : R} (hsum : a + b + c = 2)
    (hprod : a * b * c = 1) (hC : c ^ 3 - 2 * c ^ 2 + 3 * c - 1 = 0) :
    (1 - c) * ((1 - c * b) + (1 - c * a)) = (1 - c * a) * (1 - c * b) := by
  linear_combination c ^ 2 * hsum - c * hprod - hC

/-- **`a₃` and its partner sum to `1`.** With `e₁ = 1/(1−ca)` and `e₂ = 1/(1−cb)`,
`(1−c)e₁ + (1−c)e₂ = 1` for the three roots. Over `ℂ`, with `b = conj a` and `c` real,
this says `Re a₃ = 1/2`. -/
theorem saddle_argThree_add_eq_one {a b c e₁ e₂ : R} (hsum : a + b + c = 2)
    (hprod : a * b * c = 1) (hC : c ^ 3 - 2 * c ^ 2 + 3 * c - 1 = 0)
    (h₁ : e₁ * (1 - c * a) = 1) (h₂ : e₂ * (1 - c * b) = 1) :
    (1 - c) * e₁ + (1 - c) * e₂ = 1 := by
  linear_combination e₁ * e₂ * saddle_argThree_cleared hsum hprod hC
    + (e₂ * (1 - c * b) - (1 - c) * e₂) * h₁ + (1 - (1 - c) * e₁) * h₂

/-- **`y² = (1−y)³` is the saddle cubic.** `(1−y)³ − y² = −(y³ − 2y² + 3y − 1)`
identically. -/
theorem saddle_sq_eq_one_sub_cube {y : R} (h : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) :
    y ^ 2 = (1 - y) ^ 3 := by
  linear_combination h

end QOU.Core.FiveTwoSaddleCubic
