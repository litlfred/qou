import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.LinearAlgebra.Trace

/-!
# Flat triangulated surfaces

A closed surface made of Euclidean triangles, with total angle `2π` at every vertex. It is given by
the set `D` of sides of the triangles.

* `rot d` is the next side of the triangle of `d`, and `cross d` the same side in the triangle
  across it. The name `d` also stands for the corner opposite the side `d`, with angle `p d`.
* `r d` and `ν d` are the length and the direction of the side `d`, for a choice of coordinates in
  each triangle.
* `c d` is the rotation from the coordinates of the triangle of `d` to those of the triangle of
  `cross d`.
* `around e` is the next corner at the vertex of the corner `e`.

`Parallel g` says that `g` is a vector field that is constant in each triangle and is preserved by
the changes of coordinates.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

/-- A flat triangulated surface. -/
structure FlatLink (D : Type*) where
  /-- The next side. -/
  rot : D → D
  /-- The side from the other side. -/
  cross : D → D
  /-- The angle opposite a side. -/
  p : D → ℝ
  /-- The length of a side. -/
  r : D → ℝ
  /-- The direction of a side. -/
  ν : D → ℂ
  rot_rot_rot : ∀ d, rot (rot (rot d)) = d
  rot_ne : ∀ d, rot d ≠ d
  cross_cross : ∀ d, cross (cross d) = d
  cross_ne : ∀ d, cross d ≠ d
  p_pos : ∀ d, 0 < p d
  p_sum : ∀ d, p d + p (rot d) + p (rot (rot d)) = Real.pi
  r_pos : ∀ d, 0 < r d
  r_cross : ∀ d, r (cross d) = r d
  ν_norm : ∀ d, ‖ν d‖ = 1
  ν_rot : ∀ d, ν (rot d) = -(ν d * Complex.exp (-(p (rot (rot d)) * Complex.I)))
  closed : ∀ d, r d * ν d + r (rot d) * ν (rot d) + r (rot (rot d)) * ν (rot (rot d)) = 0
  angle : ∀ e, ∑ j ∈ Finset.range (Function.minimalPeriod (fun e => rot (cross (rot e))) e),
    p ((fun e => rot (cross (rot e)))^[j] e) = 2 * Real.pi

namespace FlatLink

variable {D : Type*} (F : FlatLink D)

/-- The next corner at the same vertex. -/
def around (e : D) : D := F.rot (F.cross (F.rot e))

/-- The change of coordinates across a side. -/
noncomputable def c (d : D) : ℂ := -(F.ν (F.cross d) / F.ν d)

/-- **A parallel vector field.** -/
def Parallel (g : D → ℂ) : Prop :=
  (∀ d, g (F.rot d) = g d) ∧ ∀ d, g (F.cross d) = F.c d * g d

theorem ν_ne (d : D) : F.ν d ≠ 0 := norm_ne_zero_iff.1 (by rw [F.ν_norm]; exact one_ne_zero)

theorem c_norm (d : D) : ‖F.c d‖ = 1 := by simp [c, F.ν_norm]

theorem c_ne (d : D) : F.c d ≠ 0 := norm_ne_zero_iff.1 (by rw [F.c_norm]; exact one_ne_zero)

theorem c_cross (d : D) : F.c (F.cross d) = (F.c d)⁻¹ := by
  simp [c, F.cross_cross, inv_neg]

theorem ν_cross (d : D) : F.ν (F.cross d) = -(F.c d * F.ν d) := by
  have := F.ν_ne d
  simp [c, this]

theorem p_lt (d : D) : F.p d < Real.pi := by
  linarith [F.p_sum d, F.p_pos (F.rot d), F.p_pos (F.rot (F.rot d))]

theorem around_injective : Function.Injective F.around := by
  have h1 : Function.Injective F.rot := fun a b h => by
    rw [← F.rot_rot_rot a, h, F.rot_rot_rot]
  have h2 : Function.Injective F.cross := fun a b h => by rw [← F.cross_cross a, h, F.cross_cross]
  exact h1.comp (h2.comp h1)

theorem sum_angle (e : D) :
    ∑ j ∈ Finset.range (Function.minimalPeriod F.around e), F.p (F.around^[j] e) = 2 * Real.pi :=
  F.angle e

/-- The direction of the side that starts at the corner `e`, seen in the next triangle. -/
theorem ν_around (e : D) : F.ν (F.rot (F.rot (F.around e))) =
    F.c (F.rot e) * F.ν (F.rot (F.rot e)) * Complex.exp (F.p e * Complex.I) := by
  have h := F.ν_rot (F.rot e)
  rw [F.rot_rot_rot] at h
  rw [around, F.rot_rot_rot, F.ν_cross, h, Complex.exp_neg]
  have := Complex.exp_ne_zero (F.p e * Complex.I)
  field_simp

end FlatLink

end QOU.HyperbolicVolume.Angled
