/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Module.Prod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The clock version of Huygens: the `q`-spiral is its own evolute up to a similarity

Huygens's pendulum clock rests on one fact: the evolute of a cycloid is the same cycloid,
moved by a translation (`QOU.Core.cycloid_evolute_is_shifted_cycloid`). This module proves the
similarity analogue for the equiangular spiral (Jakob Bernoulli's *spira mirabilis*, 1692):
its evolute is the same spiral, turned and rescaled about the pole.

Everything here is a ring identity in the plane `R × R` over an arbitrary commutative ring `R`.
No division, no square root, no ordering, no transcendental function is used.

## Set-up

* `J (x, y) = (-y, x)` is the quarter turn about the pole.
* For a parameter `a : R`, the **spiral generator** is `A = a·I + J`. Its integral curves are the
  equiangular spirals `e^{a t}(cos t, sin t)`: one full turn multiplies the distance to the pole by
  `q = e^{2π a}`. That archimedean reading is not used here; only `A` is.
* Along the flow, a point `p` has velocity `v = A p` and acceleration `A v`.

## Results

1. `spiral_dot` / `spiral_cross` / `spiral_speed_sq`: `p · v = a |p|²`, `p × v = |p|²`,
   `|v|² = (1 + a²)|p|²`. So the angle between radius and tangent is constant (cotangent `a`).
2. `spiral_curvature_cross`: `v × (A v) = |v|²`.
3. `spiral_centre_of_curvature`: the point `e = a·J p` satisfies the cleared centre-of-curvature
   equation `(v × A v)·(e − p) = |v|²·J v`. When `|v|²` is not a zero divisor, `e` is the centre of curvature at
   `p` (see `spiral_centre_unique`).
   `spiral_centre_unique`: when `|v|²` is not a zero divisor, `a·J p` is the only such point.
4. `spiral_generator_comm_similarity`: `A (a·J p) = a·J (A p)`. The evolute point is the image of
   `p` under the similarity `a·J`, and that similarity commutes with the flow, so the evolute is
   again an integral curve of the same generator: the same spiral, with the same `q`.
5. `spiral_evolute_is_similar_spiral`: the packaged statement of 3 and 4.
6. `circle_evolute_is_pole`: at `a = 0` the spiral is a circle and its evolute is the pole.

-- Ref: [huygens1673] C. Huygens, Horologium Oscillatorium (1673), Pars III, Prop. V–VI.
-- Ref: [bernoulli1692] Jac. Bernoulli, Acta Eruditorum (May 1692), 207–213.
-/

set_option autoImplicit false

namespace QOU.Core.QSpiralClock

variable {R : Type*} [CommRing R]

/-- The quarter turn `J (x, y) = (-y, x)` about the pole. -/
def J (p : R × R) : R × R := (-p.2, p.1)

/-- The spiral generator `A = a·I + J`. -/
def gen (a : R) (p : R × R) : R × R := (a * p.1 - p.2, a * p.2 + p.1)

/-- The similarity `p ↦ a·J p` (turn by a quarter, scale by `a`). -/
def sim (a : R) (p : R × R) : R × R := (-(a * p.2), a * p.1)

/-- Dot product in `R × R`. -/
def dot (u v : R × R) : R := u.1 * v.1 + u.2 * v.2

/-- Cross product (signed area) in `R × R`. -/
def cross (u v : R × R) : R := u.1 * v.2 - u.2 * v.1

/-- Radius and velocity: `p · A p = a |p|²`. -/
theorem spiral_dot (a : R) (p : R × R) : dot p (gen a p) = a * dot p p := by
  simp only [dot, gen]; ring

/-- Radius and velocity: `p × A p = |p|²`. -/
theorem spiral_cross (a : R) (p : R × R) : cross p (gen a p) = dot p p := by
  simp only [cross, dot, gen]; ring

/-- Speed: `|A p|² = (1 + a²)|p|²`. -/
theorem spiral_speed_sq (a : R) (p : R × R) :
    dot (gen a p) (gen a p) = (1 + a ^ 2) * dot p p := by
  simp only [dot, gen]; ring

/-- Curvature numerator: `v × A v = |v|²` for `v = A p`. -/
theorem spiral_curvature_cross (a : R) (p : R × R) :
    cross (gen a p) (gen a (gen a p)) = dot (gen a p) (gen a p) := by
  simp only [cross, dot, gen]; ring

/-- The point `a·J p` is the centre of curvature at `p`, in cleared form:
`(v × A v)·(e − p) = |v|²·J v` with `v = A p`, `e = a·J p`. -/
theorem spiral_centre_of_curvature (a : R) (p : R × R) :
    cross (gen a p) (gen a (gen a p)) • (sim a p - p) =
      dot (gen a p) (gen a p) • J (gen a p) := by
  ext <;> simp only [cross, dot, gen, sim, J, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub,
    Prod.snd_sub, smul_eq_mul] <;> ring

/-- Also `e = p + J v`: the centre lies one velocity-length off `p`, along the normal. -/
theorem spiral_centre_eq_add_normal (a : R) (p : R × R) :
    sim a p = p + J (gen a p) := by
  ext <;> simp only [sim, J, gen, Prod.fst_add, Prod.snd_add] <;> ring

/-- Uniqueness of the centre: if `|v|²` is not a zero divisor (`v = A p`), the only point `e`
with `(v × A v)·(e − p) = |v|²·J v` is `e = a·J p`. -/
theorem spiral_centre_unique (a : R) (p e : R × R)
    (hreg : IsLeftRegular (dot (gen a p) (gen a p)))
    (he : cross (gen a p) (gen a (gen a p)) • (e - p) =
      dot (gen a p) (gen a p) • J (gen a p)) :
    e = sim a p := by
  rw [spiral_curvature_cross] at he
  have h2 := spiral_centre_of_curvature a p
  rw [spiral_curvature_cross, ← he] at h2
  have h3 : e - p = sim a p - p := by
    ext
    · exact hreg (by simpa using congrArg Prod.fst h2.symm)
    · exact hreg (by simpa using congrArg Prod.snd h2.symm)
  simpa using h3

/-- The similarity `a·J` commutes with the spiral generator. -/
theorem spiral_generator_comm_similarity (a : R) (p : R × R) :
    gen a (sim a p) = sim a (gen a p) := by
  ext <;> simp only [gen, sim] <;> ring

/-- **Clock version of Huygens for the `q`-spiral.** At every point `p` of an integral curve of
`A = a·I + J`, the centre of curvature is `a·J p`, and the curve of these centres is again an
integral curve of the same generator `A`. So the evolute of the spiral is the same spiral, carried
by the similarity `a·J`; it keeps the same angle and the same turn ratio `q`. -/
theorem spiral_evolute_is_similar_spiral (a : R) (p : R × R) :
    cross (gen a p) (gen a (gen a p)) • (sim a p - p) =
        dot (gen a p) (gen a p) • J (gen a p) ∧
      gen a (sim a p) = sim a (gen a p) :=
  ⟨spiral_centre_of_curvature a p, spiral_generator_comm_similarity a p⟩

/-- At `a = 0` the spiral is a circle about the pole and every centre of curvature is the pole. -/
theorem circle_evolute_is_pole (p : R × R) : sim 0 p = 0 := by
  ext <;> simp [sim]

end QOU.Core.QSpiralClock
