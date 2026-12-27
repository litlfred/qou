import Mathlib.Algebra.Quaternion
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The sphere of directions as the orbit of the Reeb axis

At `q = 1` the tangent space of `SU(2)` at the unit is the space of imaginary quaternions, and
the group acts on it by conjugation. The Reeb axis is the unit `i`. The map
`g ↦ g i g*` sends the group onto the sphere of directions, and it is constant on the cosets of the
circle that fixes the axis, so the sphere of directions is `SU(2)/U(1)`.

Proved over every commutative ring:

* `moment_mul`: the map carries left multiplication to conjugation.
* `moment_circle`: it does not change under right multiplication by an element `s + t i` of norm one.
* `moment_re`, `moment_norm`: the image is imaginary, and its norm is the square of the norm of `g`.
* `null_vector`: the pair (norm of `g`, image of `g`) is a null vector of the Minkowski form, so the
  same map sends a spinor to a light ray.

The converse, that elements with the same image differ by an element of the circle, is
`moment_eq_axis_iff` at the axis itself, for rings in which `2` is not a zero divisor.

That every unit vector is reached is a statement about the real numbers and is not made here. In the
paper it is the projector orbit theorem (`thm:fai-projector-coadjoint-orbit-full`).

The parity, phase and norm identities were first written in the unmerged pull
requests 2490 and 2491, for the Hopf map in real coordinates.

Bean: `qou-geok`, `qou-geor`.
-/

namespace QOU.BringsSurface.DirectionSphere

open Quaternion

variable {R : Type*} [CommRing R]

/-- The Reeb axis: the imaginary unit `i`. -/
def axis : ℍ[R] := ⟨0, 1, 0, 0⟩

/-- The direction attached to `g`: the Reeb axis turned by `g`. -/
def moment (g : ℍ[R]) : ℍ[R] := g * axis * star g

/-- Turning `g` by `h` turns its direction by `h`. -/
theorem moment_mul (h g : ℍ[R]) : moment (h * g) = h * moment g * star h := by
  simp [moment, mul_assoc]

/-- `g` and `-g` have the same direction. -/
theorem moment_neg (g : ℍ[R]) : moment (-g) = moment g := by
  simp [moment]

/-- The circle that fixes the Reeb axis does not change the direction. -/
theorem moment_circle (g : ℍ[R]) (s t : R) (h : s ^ 2 + t ^ 2 = 1) :
    moment (g * ⟨s, t, 0, 0⟩) = moment g := by
  have hu : moment (⟨s, t, 0, 0⟩ : ℍ[R]) = axis := by
    ext <;> simp [moment, axis]
    all_goals first | ring1 | linear_combination h
  rw [moment_mul, hu, moment]

/-- A direction is an imaginary quaternion. -/
theorem moment_re (g : ℍ[R]) : (moment g).re = 0 := by
  simp [moment, axis]; ring

/-- The norm of the direction is the square of the norm of `g`. -/
theorem moment_norm (g : ℍ[R]) :
    (moment g).imI ^ 2 + (moment g).imJ ^ 2 + (moment g).imK ^ 2
      = (g.re ^ 2 + g.imI ^ 2 + g.imJ ^ 2 + g.imK ^ 2) ^ 2 := by
  simp [moment, axis]; ring

/-- A spinor `g` gives a null vector: its norm in the time place, its direction in space. -/
theorem null_vector (g : ℍ[R]) :
    (g.re ^ 2 + g.imI ^ 2 + g.imJ ^ 2 + g.imK ^ 2) ^ 2
      - ((moment g).imI ^ 2 + (moment g).imJ ^ 2 + (moment g).imK ^ 2) = 0 := by
  rw [moment_norm]; ring

/-- If `2` is not a zero divisor, an element of norm one that fixes the Reeb axis lies on the circle
`s + t i`. With `moment_mul` this says that two elements of norm one with the same direction differ
by an element of that circle. -/
theorem moment_eq_axis_iff (h2 : ∀ x : R, 2 * x = 0 → x = 0) (g : ℍ[R])
    (hg : g.re ^ 2 + g.imI ^ 2 + g.imJ ^ 2 + g.imK ^ 2 = 1) :
    moment g = axis ↔ g.imJ = 0 ∧ g.imK = 0 := by
  constructor
  · intro h
    have hi := congrArg (fun p : ℍ[R] => p.imI) h
    have hj := congrArg (fun p : ℍ[R] => p.imJ) h
    have hk := congrArg (fun p : ℍ[R] => p.imK) h
    simp only [moment, axis, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
      Quaternion.re_mul, Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star,
      Quaternion.imK_star] at hi hj hk
    have hs : g.imJ ^ 2 + g.imK ^ 2 = 0 := h2 _ (by linear_combination hg - hi)
    have h1 : g.re * g.imK + g.imI * g.imJ = 0 := h2 _ (by linear_combination hj)
    have h3 : g.imI * g.imK - g.re * g.imJ = 0 := h2 _ (by linear_combination hk)
    exact ⟨by linear_combination (-g.imJ) * hg + g.imJ * hs + g.imI * h1 - g.re * h3,
      by linear_combination (-g.imK) * hg + g.imK * hs + g.re * h1 + g.imI * h3⟩
  · rintro ⟨hj, hk⟩
    ext <;> simp [moment, axis, hj, hk]
    all_goals first | ring1 | linear_combination hg - g.imJ * hj - g.imK * hk

end QOU.BringsSurface.DirectionSphere
