/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# How a particle reads a photon

The photon is `γ = 1 + φ₀ σ₀ + φ₁ σ₁ + φ₀₁ σ₀ σ₁⁻¹`. This file works in the two-dimensional block of
the three-strand Hecke algebra, over a commutative ring with an invertible `q` (`q * qi = 1`). A
particle word with block matrix `P` reads the photon joined to its strands as `tr (γ P)`.

* `read_fourTerm`: the reading is the reading of nothing plus three weighted insertions.
* `representative_matters`: the electron reads two conjugate forms of one crossing differently.
* `unread_iff`: four test words detect every photon that is not the empty one.
* `least_reading_iff`, `least_on_simplex`: with free weights the reading has no minimum unless it
  ignores the photon, and with weights in the simplex a minimum sits at one of the four words. So
  minimising does not produce a photon with mixed weights.
-/

namespace QOU.PhotonReading

open Matrix

section Block

variable {R : Type*} [CommRing R]

/-- The first crossing on the two-dimensional block. -/
def s₀ (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 1; 0, -qi]

/-- The second crossing on the two-dimensional block. -/
def s₁ (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![-qi, 0; 1, q]

/-- The inverse of the second crossing. -/
def s₁inv (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![-q, 0; 1, qi]

/-- The photon on the block. -/
def photon (q qi φ₀ φ₁ φ₀₁ : R) : Matrix (Fin 2) (Fin 2) R :=
  1 + φ₀ • s₀ q qi + φ₁ • s₁ q qi + φ₀₁ • (s₀ q qi * s₁inv q qi)

theorem s₁_mul_inv {q qi : R} (h : q * qi = 1) : s₁ q qi * s₁inv q qi = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s₁, s₁inv]
  · linear_combination h
  · linear_combination h

theorem braid_rel {q qi : R} (h : q * qi = 1) :
    s₀ q qi * s₁ q qi * s₀ q qi = s₁ q qi * s₀ q qi * s₁ q qi := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s₀, s₁]
  · linear_combination (-(q + qi)) * h
  · linear_combination (-1 : R) * h
  · linear_combination h
  · linear_combination (q + qi) * h

theorem hecke₀ {q qi : R} (h : q * qi = 1) :
    s₀ q qi * s₀ q qi = (q - qi) • s₀ q qi + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s₀]
  · linear_combination h
  · ring
  · linear_combination h

/-- The reading of a photon by a particle word with block matrix `P`. -/
def reading (P γ : Matrix (Fin 2) (Fin 2) R) : R := trace (γ * P)

/-- **The reading is linear in the photon**: nothing inserted, plus three weighted insertions. -/
theorem read_fourTerm (q qi φ₀ φ₁ φ₀₁ : R) (P : Matrix (Fin 2) (Fin 2) R) :
    reading P (photon q qi φ₀ φ₁ φ₀₁)
      = trace P + φ₀ * trace (s₀ q qi * P) + φ₁ * trace (s₁ q qi * P)
        + φ₀₁ * trace (s₀ q qi * s₁inv q qi * P) := by
  simp [reading, photon, add_mul]

/-- The photon is the identity of the block only when its three weights vanish. -/
theorem photon_eq_one_iff {q qi : R} (h : q * qi = 1) (φ₀ φ₁ φ₀₁ : R) :
    photon q qi φ₀ φ₁ φ₀₁ = 1 ↔ φ₀ = 0 ∧ φ₁ = 0 ∧ φ₀₁ = 0 := by
  constructor
  · intro hp
    have e00 := congrFun (congrFun hp 0) 0
    have e01 := congrFun (congrFun hp 0) 1
    have e10 := congrFun (congrFun hp 1) 0
    have e11 := congrFun (congrFun hp 1) 1
    simp [photon, s₀, s₁, s₁inv] at e00 e01 e10 e11
    have h3 : φ₀₁ = 0 := by
      linear_combination e11 + qi * e01 - q * e10 - φ₀₁ * h
    subst h3
    refine ⟨by linear_combination e01, by linear_combination e10, rfl⟩
  · rintro ⟨rfl, rfl, rfl⟩; simp [photon]

/-- The trace form separates `2 × 2` matrices. -/
theorem trace_separates {A : Matrix (Fin 2) (Fin 2) R} (h : ∀ P, trace (A * P) = 0) : A = 0 := by
  have h1 := h !![1, 0; 0, 0]
  have h2 := h !![0, 0; 1, 0]
  have h3 := h !![0, 1; 0, 0]
  have h4 := h !![0, 0; 0, 1]
  simp [trace_fin_two, mul_apply, Fin.sum_univ_two] at h1 h2 h3 h4
  ext i j; fin_cases i <;> fin_cases j <;> simp [*]

/-- **Every particle reads the photon like nothing exactly when its three weights vanish.** -/
theorem unread_iff {q qi : R} (h : q * qi = 1) (φ₀ φ₁ φ₀₁ : R) :
    (∀ P, reading P (photon q qi φ₀ φ₁ φ₀₁) = reading P 1) ↔ φ₀ = 0 ∧ φ₁ = 0 ∧ φ₀₁ = 0 := by
  rw [← photon_eq_one_iff h]
  constructor
  · intro H
    refine sub_eq_zero.1 (trace_separates fun P => ?_)
    rw [sub_mul, trace_sub]; exact sub_eq_zero.2 (H P)
  · intro H P; rw [H]

/-- **The representative matters for a joined photon** (`ex:joined-photon-representative`). The
electron `Δ = σ₀ σ₁ σ₀` reads `σ₀` as `-1` and its conjugate `σ₁ σ₀ σ₁⁻¹` as `q² + q⁻²`. -/
theorem representative_matters {q qi : R} (h : q * qi = 1) :
    reading (s₀ q qi * s₁ q qi * s₀ q qi) (s₀ q qi) = -1 ∧
    reading (s₀ q qi * s₁ q qi * s₀ q qi) (s₁ q qi * s₀ q qi * s₁inv q qi) = q ^ 2 + qi ^ 2 := by
  constructor <;>
    simp only [reading, s₀, s₁, s₁inv, trace_fin_two, mul_apply, Fin.sum_univ_two, of_apply,
      cons_val', cons_val_zero, cons_val_one, cons_val_fin_one, empty_val']
  · linear_combination (-q ^ 2 - qi ^ 2 - 1) * h
  · linear_combination (-q ^ 3 * qi + 2 * q ^ 2 - q * qi ^ 3 + 3 * q * qi + 2 * qi ^ 2 - 1) * h

end Block

section Least

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Free weights have no least reading.** An affine reading `c + φ₀ x + φ₁ y + φ₀₁ z` has a least
value over all weights only when it does not depend on them. -/
theorem least_reading_iff (c x y z : K) :
    (∃ a b d : K, ∀ φ₀ φ₁ φ₀₁ : K,
      c + a * x + b * y + d * z ≤ c + φ₀ * x + φ₁ * y + φ₀₁ * z) ↔ x = 0 ∧ y = 0 ∧ z = 0 := by
  constructor
  · rintro ⟨a, b, d, H⟩
    have hx := H (a - x) b d
    have hy := H a (b - y) d
    have hz := H a b (d - z)
    refine ⟨?_, ?_, ?_⟩ <;> nlinarith [mul_self_nonneg x, mul_self_nonneg y, mul_self_nonneg z,
      mul_self_eq_zero (a := x), mul_self_eq_zero (a := y), mul_self_eq_zero (a := z)]
  · rintro ⟨rfl, rfl, rfl⟩; exact ⟨0, 0, 0, fun _ _ _ => by simp⟩

/-- **On a simplex of weights the least reading is at one word.** -/
theorem least_on_simplex (t w : Fin 4 → K) (hw : ∀ i, 0 ≤ w i) (h1 : ∑ i, w i = 1) :
    ∃ j, t j ≤ ∑ i, w i * t i := by
  obtain ⟨j, -, hj⟩ := Finset.exists_min_image Finset.univ t ⟨0, Finset.mem_univ 0⟩
  refine ⟨j, ?_⟩
  calc t j = ∑ i, w i * t j := by rw [← Finset.sum_mul, h1, one_mul]
    _ ≤ ∑ i, w i * t i :=
      Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (hj i (Finset.mem_univ i)) (hw i)

end Least

end QOU.PhotonReading
