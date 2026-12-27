import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases

/-!
# The figure-eight knot group in Bring's quaternion algebra, and √5 against a real q

Over a commutative ring `R` with `φ² = φ + 1`, the quaternion algebra `ℍ[R, -1, 0, φ]`
(`i² = -1`, `j² = φ`, `k = ij`) is Bring's algebra `A = (-1, φ)`.

* `fig8_relation`: `a = φ + i + j` and `b = φ + φi + j + k` satisfy the figure-eight
  relation `b w = w a` with `w = ā b a b̄` (`ā` the conjugate, so `ā = 2 a⁻¹`).
* `fig8_slope_two`: `ā ā · (b̄ a b ā ā b a b̄) = 32`, a scalar. So the representation kills
  a slope ±2 peripheral element in `PGL₂`.
* `x_pow_four`, `y_pow_five`, `xy_sq`: `x = a a b ā b̄`, `y = a b ā b̄` have `x⁴`, `y⁵`, `(xy)²`
  scalar: the (2,4,5) relations in `A^×` modulo scalars.
* `canonical_component_bring_point`, `canonical_component_holonomy_point`: the points
  `(z, y) = (φ, ·)` with `y² = 2` and `(2 + ω, 2 + 2ω)` with `ω² + ω + 1 = 0` lie on
  `y² = z³ - 2z + 1`.
* `delta_ge_two`, `delta_ne_golden`: in an ordered commutative ring, `q > 0` with inverse `u`
  has `q + u ≥ 2`, so `q + q⁻¹ = φ` (with `φ² = φ + 1`) is impossible.
* `golden_delta`: `φ + (φ - 1) = 2φ - 1` squares to `5`; `φ - 1` is the inverse of `φ`.
* `no_sqrt_five`: no polynomial over `ℤ` squares to `5`.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace QOU.BringsSurface.BringFigureEight

open QuaternionAlgebra

variable {R : Type*} [CommRing R] {φ : R}

/-- Bring's algebra `(-1, φ)`: `i² = -1`, `j² = φ`. -/
abbrev Bq (φ : R) := QuaternionAlgebra R (-1) 0 φ

def a (φ : R) : Bq φ := ⟨φ, 1, 1, 0⟩
def ab (φ : R) : Bq φ := ⟨φ, -1, -1, 0⟩
def b (φ : R) : Bq φ := ⟨φ, φ, 1, 1⟩
def bb (φ : R) : Bq φ := ⟨φ, -φ, -1, -1⟩

theorem first_bA (h : φ ^ 2 = φ + 1) :
    b φ * ab φ = (⟨φ + 1, 1 - φ, -1, 1⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (1) * h
  · simp [a, ab, b, bb] <;> linear_combination (1) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step0 (h : φ ^ 2 = φ + 1) :
    (⟨φ + 1, 1 - φ, -1, 1⟩ : Bq φ) * b φ = (⟨2*φ + 2, 4*φ, 2*φ, 2*φ + 2⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (2) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step1 (h : φ ^ 2 = φ + 1) :
    (⟨2*φ + 2, 4*φ, 2*φ, 2*φ + 2⟩ : Bq φ) * a φ = (⟨2*φ + 4, 10*φ + 8, 6*φ + 6, 6*φ + 2⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (4) * h
  · simp [a, ab, b, bb] <;> linear_combination (6) * h
  · simp [a, ab, b, bb] <;> linear_combination (2) * h
  · simp [a, ab, b, bb] <;> linear_combination (2) * h

theorem step2 (h : φ ^ 2 = φ + 1) :
    (⟨2*φ + 4, 10*φ + 8, 6*φ + 6, 6*φ + 2⟩ : Bq φ) * bb φ = (⟨4*φ, 16*φ + 8, 12*φ + 4, 8*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (8) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (12) * h

theorem first_Ab (h : φ ^ 2 = φ + 1) :
    ab φ * b φ = (⟨φ + 1, φ + 1, 1, 2*φ - 1⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (1) * h
  · simp [a, ab, b, bb] <;> linear_combination (1) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step3 (h : φ ^ 2 = φ + 1) :
    (⟨φ + 1, φ + 1, 1, 2*φ - 1⟩ : Bq φ) * a φ = (⟨2*φ, 4*φ + 4, 4*φ, 2*φ + 2⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (1) * h
  · simp [a, ab, b, bb] <;> linear_combination (3) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (2) * h

theorem step4 (h : φ ^ 2 = φ + 1) :
    (⟨2*φ, 4*φ + 4, 4*φ, 2*φ + 2⟩ : Bq φ) * bb φ = (⟨2*φ, 6*φ + 4, 2*φ + 6, 2*φ + 2⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (4) * h
  · simp [a, ab, b, bb] <;> linear_combination (2) * h
  · simp [a, ab, b, bb] <;> linear_combination (6) * h

theorem step5 (h : φ ^ 2 = φ + 1) :
    (⟨2*φ, 6*φ + 4, 2*φ + 6, 2*φ + 2⟩ : Bq φ) * a φ = (⟨4*φ, 16*φ + 8, 12*φ + 4, 8*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (4) * h
  · simp [a, ab, b, bb] <;> linear_combination (8) * h
  · simp [a, ab, b, bb] <;> linear_combination (2) * h
  · simp [a, ab, b, bb] <;> linear_combination (2) * h

theorem first_AA (h : φ ^ 2 = φ + 1) :
    ab φ * ab φ = (⟨2*φ, -2*φ, -2*φ, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (1) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step6 (h : φ ^ 2 = φ + 1) :
    (⟨2*φ, -2*φ, -2*φ, 0⟩ : Bq φ) * bb φ = (⟨2*φ + 2, -6*φ - 6, -6*φ - 2, -2*φ - 2⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (2) * h
  · simp [a, ab, b, bb] <;> linear_combination (-6) * h
  · simp [a, ab, b, bb] <;> linear_combination (-2) * h
  · simp [a, ab, b, bb] <;> linear_combination (-2) * h

theorem step7 (h : φ ^ 2 = φ + 1) :
    (⟨2*φ + 2, -6*φ - 6, -6*φ - 2, -2*φ - 2⟩ : Bq φ) * a φ = (⟨2*φ + 2, -14*φ - 6, -8*φ - 6, -4*φ - 6⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-4) * h
  · simp [a, ab, b, bb] <;> linear_combination (-8) * h
  · simp [a, ab, b, bb] <;> linear_combination (-6) * h
  · simp [a, ab, b, bb] <;> linear_combination (-2) * h

theorem step8 (h : φ ^ 2 = φ + 1) :
    (⟨2*φ + 2, -14*φ - 6, -8*φ - 6, -4*φ - 6⟩ : Bq φ) * b φ = (⟨4, -12*φ - 8, -8*φ - 4, -8*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (4) * h
  · simp [a, ab, b, bb] <;> linear_combination (-8) * h
  · simp [a, ab, b, bb] <;> linear_combination (-12) * h
  · simp [a, ab, b, bb] <;> linear_combination (4) * h

theorem step9 (h : φ ^ 2 = φ + 1) :
    (⟨4, -12*φ - 8, -8*φ - 4, -8*φ⟩ : Bq φ) * ab φ = (⟨4*φ, -12*φ - 8, -4*φ - 12, -4*φ - 4⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (8) * h
  · simp [a, ab, b, bb] <;> linear_combination (-4) * h
  · simp [a, ab, b, bb] <;> linear_combination (-8) * h
  · simp [a, ab, b, bb] <;> linear_combination (-8) * h

theorem step10 (h : φ ^ 2 = φ + 1) :
    (⟨4*φ, -12*φ - 8, -4*φ - 12, -4*φ - 4⟩ : Bq φ) * ab φ = (⟨8*φ, -16*φ - 8, -16*φ, -8⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (8) * h
  · simp [a, ab, b, bb] <;> linear_combination (-8) * h
  · simp [a, ab, b, bb] <;> linear_combination (-4) * h
  · simp [a, ab, b, bb] <;> linear_combination (-4) * h

theorem step11 (h : φ ^ 2 = φ + 1) :
    (⟨8*φ, -16*φ - 8, -16*φ, -8⟩ : Bq φ) * b φ = (⟨8*φ + 8, 8 - 8*φ, -8, 8⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (8) * h
  · simp [a, ab, b, bb] <;> linear_combination (8) * h
  · simp [a, ab, b, bb] <;> linear_combination (-16) * h
  · simp [a, ab, b, bb] <;> linear_combination (16) * h

theorem step12 (h : φ ^ 2 = φ + 1) :
    (⟨8*φ + 8, 8 - 8*φ, -8, 8⟩ : Bq φ) * a φ = (⟨16*φ, 16*φ, 16, 16⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (8) * h
  · simp [a, ab, b, bb] <;> linear_combination (-8) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step13 (h : φ ^ 2 = φ + 1) :
    (⟨16*φ, 16*φ, 16, 16⟩ : Bq φ) * bb φ = (⟨32, 0, 0, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (32) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem first_aa (h : φ ^ 2 = φ + 1) :
    a φ * a φ = (⟨2*φ, 2*φ, 2*φ, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (1) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step14 (h : φ ^ 2 = φ + 1) :
    (⟨2*φ, 2*φ, 2*φ, 0⟩ : Bq φ) * b φ = (⟨2*φ + 2, 2*φ + 2, 2*φ + 2, 2*φ - 2⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (2) * h
  · simp [a, ab, b, bb] <;> linear_combination (2) * h
  · simp [a, ab, b, bb] <;> linear_combination (2) * h
  · simp [a, ab, b, bb] <;> linear_combination (-2) * h

theorem step15 (h : φ ^ 2 = φ + 1) :
    (⟨2*φ + 2, 2*φ + 2, 2*φ + 2, 2*φ - 2⟩ : Bq φ) * ab φ = (⟨2*φ + 2, 2*φ - 2, 2, 2⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (2) * h
  · simp [a, ab, b, bb] <;> linear_combination (2) * h

theorem step16 (h : φ ^ 2 = φ + 1) :
    (⟨2*φ + 2, 2*φ - 2, 2, 2⟩ : Bq φ) * bb φ = (⟨4, -4*φ, -4, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (4) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step17 (h : φ ^ 2 = φ + 1) :
    (⟨4, -4*φ, -4, 0⟩ : Bq φ) * a φ = (⟨4*φ, -4*φ, 4 - 4*φ, 4 - 4*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-4) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step18 (h : φ ^ 2 = φ + 1) :
    (⟨4*φ, -4*φ, 4 - 4*φ, 4 - 4*φ⟩ : Bq φ) * a φ = (⟨8*φ, -8, 0, -8⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-8) * h
  · simp [a, ab, b, bb] <;> linear_combination (-4) * h
  · simp [a, ab, b, bb] <;> linear_combination (-4) * h

theorem step19 (h : φ ^ 2 = φ + 1) :
    (⟨8*φ, -8, 0, -8⟩ : Bq φ) * b φ = (⟨8*φ + 8, 8 - 8*φ, 8, -8⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (8) * h
  · simp [a, ab, b, bb] <;> linear_combination (8) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step20 (h : φ ^ 2 = φ + 1) :
    (⟨8*φ + 8, 8 - 8*φ, 8, -8⟩ : Bq φ) * ab φ = (⟨16, -16, 0, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (8) * h
  · simp [a, ab, b, bb] <;> linear_combination (-8) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step21 (h : φ ^ 2 = φ + 1) :
    (⟨16, -16, 0, 0⟩ : Bq φ) * bb φ = (⟨0, -32*φ, -32, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step22 (h : φ ^ 2 = φ + 1) :
    (⟨0, -32*φ, -32, 0⟩ : Bq φ) * a φ = (⟨0, -32*φ - 32, -32*φ, 32 - 32*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step23 (h : φ ^ 2 = φ + 1) :
    (⟨0, -32*φ - 32, -32*φ, 32 - 32*φ⟩ : Bq φ) * a φ = (⟨0, -64*φ - 64, -64*φ, -64⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h

theorem step24 (h : φ ^ 2 = φ + 1) :
    (⟨0, -64*φ - 64, -64*φ, -64⟩ : Bq φ) * b φ = (⟨0, -128*φ, -64*φ, -64*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h
  · simp [a, ab, b, bb] <;> linear_combination (64) * h

theorem step25 (h : φ ^ 2 = φ + 1) :
    (⟨0, -128*φ, -64*φ, -64*φ⟩ : Bq φ) * ab φ = (⟨64 - 64*φ, -64*φ - 64, -64, -64⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (64) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h

theorem step26 (h : φ ^ 2 = φ + 1) :
    (⟨64 - 64*φ, -64*φ - 64, -64, -64⟩ : Bq φ) * bb φ = (⟨-128, -128*φ, -128, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step27 (h : φ ^ 2 = φ + 1) :
    (⟨-128, -128*φ, -128, 0⟩ : Bq φ) * a φ = (⟨-128*φ, -128*φ - 256, -128*φ - 128, 128 - 128*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step28 (h : φ ^ 2 = φ + 1) :
    (⟨-128*φ, -128*φ - 256, -128*φ - 128, 128 - 128*φ⟩ : Bq φ) * a φ = (⟨-256*φ, -512*φ - 256, -512*φ, -256⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-256) * h
  · simp [a, ab, b, bb] <;> linear_combination (-256) * h
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h

theorem step29 (h : φ ^ 2 = φ + 1) :
    (⟨-256*φ, -512*φ - 256, -512*φ, -256⟩ : Bq φ) * b φ = (⟨-256*φ - 256, -768*φ - 256, -512*φ - 256, 256 - 512*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-256) * h
  · simp [a, ab, b, bb] <;> linear_combination (-256) * h
  · simp [a, ab, b, bb] <;> linear_combination (-512) * h
  · simp [a, ab, b, bb] <;> linear_combination (512) * h

theorem step30 (h : φ ^ 2 = φ + 1) :
    (⟨-256*φ - 256, -768*φ - 256, -512*φ - 256, 256 - 512*φ⟩ : Bq φ) * ab φ = (⟨-512*φ, -512*φ, -512, -512⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (256) * h
  · simp [a, ab, b, bb] <;> linear_combination (-256) * h
  · simp [a, ab, b, bb] <;> linear_combination (-512) * h
  · simp [a, ab, b, bb] <;> linear_combination (-512) * h

theorem step31 (h : φ ^ 2 = φ + 1) :
    (⟨-512*φ, -512*φ, -512, -512⟩ : Bq φ) * bb φ = (⟨-1024, 0, 0, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-1024) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem first_ab (h : φ ^ 2 = φ + 1) :
    a φ * b φ = (⟨φ + 1, φ + 1, 2*φ - 1, 1⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (1) * h
  · simp [a, ab, b, bb] <;> linear_combination (1) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step32 (h : φ ^ 2 = φ + 1) :
    (⟨φ + 1, φ + 1, 2*φ - 1, 1⟩ : Bq φ) * ab φ = (⟨2*φ, 0, 0, 2*φ - 2⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-1) * h
  · simp [a, ab, b, bb] <;> linear_combination (1) * h
  · simp [a, ab, b, bb] <;> linear_combination (2) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step33 (h : φ ^ 2 = φ + 1) :
    (⟨2*φ, 0, 0, 2*φ - 2⟩ : Bq φ) * bb φ = (⟨2*φ, -2*φ - 4, -2*φ - 2, 2 - 2*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-4) * h
  · simp [a, ab, b, bb] <;> linear_combination (-2) * h
  · simp [a, ab, b, bb] <;> linear_combination (2) * h

theorem step34 (h : φ ^ 2 = φ + 1) :
    (⟨2*φ, -2*φ - 4, -2*φ - 2, 2 - 2*φ⟩ : Bq φ) * a φ = (⟨4, -4*φ - 4, -4*φ, -4⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-4) * h
  · simp [a, ab, b, bb] <;> linear_combination (-2) * h
  · simp [a, ab, b, bb] <;> linear_combination (-2) * h

theorem step35 (h : φ ^ 2 = φ + 1) :
    (⟨4, -4*φ - 4, -4*φ, -4⟩ : Bq φ) * b φ = (⟨4*φ, -4*φ, 4 - 4*φ, 4 - 4*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-4) * h
  · simp [a, ab, b, bb] <;> linear_combination (4) * h

theorem step36 (h : φ ^ 2 = φ + 1) :
    (⟨4*φ, -4*φ, 4 - 4*φ, 4 - 4*φ⟩ : Bq φ) * ab φ = (⟨8, -8*φ, -8, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (8) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-4) * h
  · simp [a, ab, b, bb] <;> linear_combination (-4) * h

theorem step37 (h : φ ^ 2 = φ + 1) :
    (⟨8, -8*φ, -8, 0⟩ : Bq φ) * bb φ = (⟨8*φ - 8, -24*φ - 8, -16*φ - 8, -8⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-8) * h
  · simp [a, ab, b, bb] <;> linear_combination (-8) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step38 (h : φ ^ 2 = φ + 1) :
    (⟨8*φ - 8, -24*φ - 8, -16*φ - 8, -8⟩ : Bq φ) * a φ = (⟨0, -32*φ - 32, -16*φ - 32, -16*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-8) * h
  · simp [a, ab, b, bb] <;> linear_combination (-24) * h
  · simp [a, ab, b, bb] <;> linear_combination (-16) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step39 (h : φ ^ 2 = φ + 1) :
    (⟨0, -32*φ - 32, -16*φ - 32, -16*φ⟩ : Bq φ) * b φ = (⟨0, -32*φ - 32, -32*φ, -32⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step40 (h : φ ^ 2 = φ + 1) :
    (⟨0, -32*φ - 32, -32*φ, -32⟩ : Bq φ) * ab φ = (⟨0, -32*φ - 32, -32*φ, 32 - 32*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (32) * h
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step41 (h : φ ^ 2 = φ + 1) :
    (⟨0, -32*φ - 32, -32*φ, 32 - 32*φ⟩ : Bq φ) * bb φ = (⟨32 - 32*φ, -96*φ - 32, -64*φ - 32, -32⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (32) * h
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h

theorem step42 (h : φ ^ 2 = φ + 1) :
    (⟨32 - 32*φ, -96*φ - 32, -64*φ - 32, -32⟩ : Bq φ) * a φ = (⟨-64, -192*φ - 64, -128*φ - 64, -64*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-96) * h
  · simp [a, ab, b, bb] <;> linear_combination (-96) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step43 (h : φ ^ 2 = φ + 1) :
    (⟨-64, -192*φ - 64, -128*φ - 64, -64*φ⟩ : Bq φ) * b φ = (⟨-64*φ, -192*φ - 128, -64*φ - 192, -64*φ - 64⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h
  · simp [a, ab, b, bb] <;> linear_combination (-192) * h
  · simp [a, ab, b, bb] <;> linear_combination (64) * h

theorem step44 (h : φ ^ 2 = φ + 1) :
    (⟨-64*φ, -192*φ - 128, -64*φ - 192, -64*φ - 64⟩ : Bq φ) * ab φ = (⟨-128, -128*φ - 128, -128*φ, -128⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h

theorem step45 (h : φ ^ 2 = φ + 1) :
    (⟨-128, -128*φ - 128, -128*φ, -128⟩ : Bq φ) * bb φ = (⟨-128*φ, -128*φ - 256, -128*φ - 128, 128 - 128*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-256) * h
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h

theorem step46 (h : φ ^ 2 = φ + 1) :
    (⟨4*φ, -4*φ, 4 - 4*φ, 4 - 4*φ⟩ : Bq φ) * b φ = (⟨8*φ, 0, 8*φ - 8, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-8) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step47 (h : φ ^ 2 = φ + 1) :
    (⟨8*φ, 0, 8*φ - 8, 0⟩ : Bq φ) * ab φ = (⟨8*φ, -8*φ, 8 - 8*φ, 8*φ - 8⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (8) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step48 (h : φ ^ 2 = φ + 1) :
    (⟨8*φ, -8*φ, 8 - 8*φ, 8*φ - 8⟩ : Bq φ) * bb φ = (⟨0, -16*φ - 32, -16*φ - 16, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h
  · simp [a, ab, b, bb] <;> linear_combination (-16) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step49 (h : φ ^ 2 = φ + 1) :
    (⟨0, -16*φ - 32, -16*φ - 16, 0⟩ : Bq φ) * a φ = (⟨16 - 16*φ, -48*φ - 16, -32*φ - 16, -16⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-16) * h
  · simp [a, ab, b, bb] <;> linear_combination (-16) * h
  · simp [a, ab, b, bb] <;> linear_combination (-16) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step50 (h : φ ^ 2 = φ + 1) :
    (⟨16 - 16*φ, -48*φ - 16, -32*φ - 16, -16⟩ : Bq φ) * a φ = (⟨-32, -96*φ - 32, -64*φ - 32, -32*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-48) * h
  · simp [a, ab, b, bb] <;> linear_combination (-48) * h
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem step51 (h : φ ^ 2 = φ + 1) :
    (⟨-32, -96*φ - 32, -64*φ - 32, -32*φ⟩ : Bq φ) * b φ = (⟨-32*φ, -96*φ - 64, -32*φ - 96, -32*φ - 32⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h
  · simp [a, ab, b, bb] <;> linear_combination (-96) * h
  · simp [a, ab, b, bb] <;> linear_combination (32) * h

theorem step52 (h : φ ^ 2 = φ + 1) :
    (⟨-32*φ, -96*φ - 64, -32*φ - 96, -32*φ - 32⟩ : Bq φ) * ab φ = (⟨-64, -64*φ - 64, -64*φ, -64⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h
  · simp [a, ab, b, bb] <;> linear_combination (-32) * h

theorem step53 (h : φ ^ 2 = φ + 1) :
    (⟨-64, -64*φ - 64, -64*φ, -64⟩ : Bq φ) * bb φ = (⟨-64*φ, -64*φ - 128, -64*φ - 64, 64 - 64*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h

theorem step54 (h : φ ^ 2 = φ + 1) :
    (⟨-64*φ, -64*φ - 128, -64*φ - 64, 64 - 64*φ⟩ : Bq φ) * a φ = (⟨-128*φ, -256*φ - 128, -256*φ, -128⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h
  · simp [a, ab, b, bb] <;> linear_combination (-64) * h

theorem step55 (h : φ ^ 2 = φ + 1) :
    (⟨-128*φ, -256*φ - 128, -256*φ, -128⟩ : Bq φ) * b φ = (⟨-128*φ - 128, -384*φ - 128, -256*φ - 128, 128 - 256*φ⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h
  · simp [a, ab, b, bb] <;> linear_combination (-256) * h
  · simp [a, ab, b, bb] <;> linear_combination (256) * h

theorem step56 (h : φ ^ 2 = φ + 1) :
    (⟨-128*φ - 128, -384*φ - 128, -256*φ - 128, 128 - 256*φ⟩ : Bq φ) * ab φ = (⟨-256*φ, -256*φ, -256, -256⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (128) * h
  · simp [a, ab, b, bb] <;> linear_combination (-128) * h
  · simp [a, ab, b, bb] <;> linear_combination (-256) * h
  · simp [a, ab, b, bb] <;> linear_combination (-256) * h

theorem step57 (h : φ ^ 2 = φ + 1) :
    (⟨-256*φ, -256*φ, -256, -256⟩ : Bq φ) * bb φ = (⟨-512, 0, 0, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (-512) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem first_aA (h : φ ^ 2 = φ + 1) :
    a φ * ab φ = (⟨2, 0, 0, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (1) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

theorem first_bB (h : φ ^ 2 = φ + 1) :
    b φ * bb φ = (⟨2, 0, 0, 0⟩ : Bq φ) := by
  ext
  · simp [a, ab, b, bb] <;> linear_combination (2) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h
  · simp [a, ab, b, bb] <;> linear_combination (0) * h

/-- The figure-eight relation `b w = w a`, `w = ā b a b̄`. -/
theorem fig8_relation (h : φ ^ 2 = φ + 1) :
    b φ * ab φ * b φ * a φ * bb φ = ab φ * b φ * a φ * bb φ * a φ := by
  rw [first_bA h, step0 h, step1 h, step2 h, first_Ab h, step3 h, step4 h, step5 h]

/-- Slope ±2: `ā ā ℓ` is the scalar 32, `ℓ = b̄ a b ā ā b a b̄`. -/
theorem fig8_slope_two (h : φ ^ 2 = φ + 1) :
    ab φ * ab φ * bb φ * a φ * b φ * ab φ * ab φ * b φ * a φ * bb φ = (⟨32, 0, 0, 0⟩ : Bq φ) := by
  rw [first_AA h, step6 h, step7 h, step8 h, step9 h, step10 h, step11 h, step12 h, step13 h]

/-- `x⁴` is the scalar −1024, `x = a a b ā b̄`. -/
theorem x_pow_four (h : φ ^ 2 = φ + 1) :
    a φ * a φ * b φ * ab φ * bb φ * a φ * a φ * b φ * ab φ * bb φ * a φ * a φ * b φ * ab φ * bb φ * a φ * a φ * b φ * ab φ * bb φ = (⟨-1024, 0, 0, 0⟩ : Bq φ) := by
  rw [first_aa h, step14 h, step15 h, step16 h, step17 h, step18 h, step19 h, step20 h, step21 h, step22 h, step23 h, step24 h, step25 h, step26 h, step27 h, step28 h, step29 h, step30 h, step31 h]

/-- `y⁵` is the scalar −1024, `y = a b ā b̄`. -/
theorem y_pow_five (h : φ ^ 2 = φ + 1) :
    a φ * b φ * ab φ * bb φ * a φ * b φ * ab φ * bb φ * a φ * b φ * ab φ * bb φ * a φ * b φ * ab φ * bb φ * a φ * b φ * ab φ * bb φ = (⟨-1024, 0, 0, 0⟩ : Bq φ) := by
  rw [first_ab h, step32 h, step33 h, step34 h, step35 h, step36 h, step37 h, step38 h, step39 h, step40 h, step41 h, step42 h, step43 h, step44 h, step45 h, step28 h, step29 h, step30 h, step31 h]

/-- `(xy)²` is the scalar −512. -/
theorem xy_sq (h : φ ^ 2 = φ + 1) :
    a φ * a φ * b φ * ab φ * bb φ * a φ * b φ * ab φ * bb φ * a φ * a φ * b φ * ab φ * bb φ * a φ * b φ * ab φ * bb φ = (⟨-512, 0, 0, 0⟩ : Bq φ) := by
  rw [first_aa h, step14 h, step15 h, step16 h, step17 h, step46 h, step47 h, step48 h, step49 h, step50 h, step51 h, step52 h, step53 h, step54 h, step55 h, step56 h, step57 h]

/-- `a ā = 2`. -/
theorem a_conj (h : φ ^ 2 = φ + 1) :
    a φ * ab φ = (⟨2, 0, 0, 0⟩ : Bq φ) := by
  rw [first_aA h]

/-- `b b̄ = 2`. -/
theorem b_conj (h : φ ^ 2 = φ + 1) :
    b φ * bb φ = (⟨2, 0, 0, 0⟩ : Bq φ) := by
  rw [first_bB h]


/-! ## The character curve of the figure-eight knot, `y² = z³ - 2z + 1` -/

/-- The Bring point: `z = φ`, `y² = 2`. -/
theorem canonical_component_bring_point (h : φ ^ 2 = φ + 1) {y : R} (hy : y ^ 2 = 2) :
    y ^ 2 = φ ^ 3 - 2 * φ + 1 := by
  linear_combination hy - (φ + 1) * h

/-- The holonomy point: `z = 2 + ω`, `y = 2 + 2ω`, `ω² + ω + 1 = 0` (so `z = (3 + √-3)/2`). -/
theorem canonical_component_holonomy_point {ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    (2 + 2 * ω) ^ 2 = (2 + ω) ^ 3 - 2 * (2 + ω) + 1 := by
  linear_combination (-ω - 1) * hω

/-! ## √5 and a real `q` -/

/-- `q + q⁻¹ ≥ 2` for `q > 0`, in an ordered commutative ring. -/
theorem delta_ge_two {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {q u : S} (hq : 0 < q) (hu : q * u = 1) : 2 ≤ q + u := by
  have hu0 : 0 < u := by
    by_contra hneg
    push_neg at hneg
    nlinarith
  nlinarith [mul_nonneg hu0.le (sq_nonneg (q - 1))]

/-- For real `q` of either sign, `q + q⁻¹ = φ` with `φ² = φ + 1` is impossible. -/
theorem delta_ne_golden {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {q u g : S} (hq : q ≠ 0) (hu : q * u = 1) (hg : g ^ 2 = g + 1) : q + u ≠ g := by
  intro hd
  rcases lt_or_gt_of_ne hq with hneg | hpos
  · have h2 := delta_ge_two (q := -q) (u := -u) (by linarith) (by linear_combination hu)
    nlinarith
  · have h2 := delta_ge_two hpos hu
    nlinarith

/-- At `q = φ` (real, `φ⁻¹ = φ - 1`), `q + q⁻¹ = 2φ - 1`, whose square is `5`. -/
theorem golden_delta (h : φ ^ 2 = φ + 1) :
    φ * (φ - 1) = 1 ∧ (φ + (φ - 1)) ^ 2 = 5 := by
  constructor
  · linear_combination h
  · linear_combination 4 * h

/-- At a primitive tenth root of unity, `δ = q + q⁻¹` satisfies `δ² = δ + 1`. -/
theorem delta_at_phi10 {q u : R} (hu : q * u = 1)
    (h10 : q ^ 4 - q ^ 3 + q ^ 2 - q + 1 = 0) : (q + u) ^ 2 = (q + u) + 1 := by
  linear_combination u ^ 2 * h10 + (-q ^ 3 * u + q ^ 2 * u - q ^ 2 - q * u + q + u + 1) * hu

/-- No polynomial over `ℤ` (for instance no expression in an indeterminate `q`) squares to `5`. -/
theorem no_sqrt_five (f : Polynomial ℤ) : f ^ 2 ≠ 5 := by
  intro hf
  have hdeg : f.natDegree = 0 := by
    have := congrArg Polynomial.natDegree hf
    rw [Polynomial.natDegree_pow] at this
    have h5 : (5 : Polynomial ℤ).natDegree = 0 := by
      simp
    omega
  rw [Polynomial.eq_C_of_natDegree_eq_zero hdeg, ← Polynomial.C_pow] at hf
  generalize f.coeff 0 = c at hf
  have hc : c ^ 2 = 5 := Polynomial.C_injective (by rw [hf]; simp)
  have h1 : c ≤ 2 := by nlinarith
  have h2 : -2 ≤ c := by nlinarith
  interval_cases c <;> norm_num at hc

end QOU.BringsSurface.BringFigureEight
