import QOU.Core.HyperbolicVolume.HermAct
import Mathlib.Tactic.Positivity

set_option autoImplicit false

/-!
# Reflections in the Hermitian model

Let `N = (a w; w̄ c)` be a Hermitian matrix with `det N < 0`, `w = w₁ + i w₂`, and `s² = -1 / det N`. The
automorphism `reflE = i s N J` of `ℂ²`, `J = (0 1; -1 0)`, has determinant `1` and maps the complex conjugate of every
Hermitian matrix orthogonal to `N` to the matrix itself (`hermAct_reflE`). A vector orthogonal to a
timelike vector is spacelike (`spacelike_of_orthogonal`), so such an `N` exists for any three timelike vectors.
-/

noncomputable section

namespace QOU.HyperbolicVolume

open Complex

/-- A vector orthogonal to a timelike vector is spacelike. -/
theorem spacelike_of_orthogonal {a c w₁ w₂ A x y : ℝ} (hA : 0 < A - (x ^ 2 + y ^ 2))
    (h : c * A + a = 2 * (w₁ * x + w₂ * y)) (hN : ¬ (a = 0 ∧ c = 0 ∧ w₁ = 0 ∧ w₂ = 0)) :
    a * c < w₁ ^ 2 + w₂ ^ 2 := by
  -- `|w|² - ac = |w - c z|² + c² (A - |z|²)`
  have e : w₁ ^ 2 + w₂ ^ 2 - a * c =
      (w₁ - c * x) ^ 2 + (w₂ - c * y) ^ 2 + c ^ 2 * (A - (x ^ 2 + y ^ 2)) := by
    linear_combination -c * h
  by_contra hle
  have h0 : (w₁ - c * x) ^ 2 + (w₂ - c * y) ^ 2 + c ^ 2 * (A - (x ^ 2 + y ^ 2)) ≤ 0 := by
    rw [← e]; linarith
  have h3 : 0 ≤ c ^ 2 * (A - (x ^ 2 + y ^ 2)) := mul_nonneg (sq_nonneg _) hA.le
  have hc : c = 0 := by
    have : c ^ 2 * (A - (x ^ 2 + y ^ 2)) = 0 :=
      le_antisymm (by nlinarith [sq_nonneg (w₁ - c * x), sq_nonneg (w₂ - c * y)]) h3
    exact pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 this).resolve_right hA.ne')
  subst hc
  have h1 : w₁ = 0 := by nlinarith [sq_nonneg w₁, sq_nonneg w₂]
  have h2 : w₂ = 0 := by nlinarith [sq_nonneg w₁, sq_nonneg w₂]
  subst h1 h2
  exact hN ⟨by linarith, rfl, rfl, rfl⟩

/-- The matrix `i s N J` for `N = (a w; w̄ c)`. -/
def reflE (a c w₁ w₂ s : ℝ) : Module.End ℂ C2 :=
  ofE (-(I * s * (w₁ + w₂ * I))) (I * s * a) (-(I * s * c)) (I * s * (w₁ - w₂ * I))

theorem det_reflE {a c w₁ w₂ s : ℝ} (hs : s ^ 2 * (w₁ ^ 2 + w₂ ^ 2 - a * c) = 1) :
    detE (reflE a c w₁ w₂ s) = 1 := by
  have h : ((s : ℂ) ^ 2 * (w₁ ^ 2 + w₂ ^ 2 - a * c)) = 1 := by exact_mod_cast hs
  rw [reflE, detE, e00_ofE, e01_ofE, e10_ofE, e11_ofE]
  linear_combination h + (s : ℂ) ^ 2 * (a * c - w₁ ^ 2 + (I ^ 2 - 1) * w₂ ^ 2) * I_sq

theorem hermAct_reflE {a c w₁ w₂ s A x y : ℝ} (hs : s ^ 2 * (w₁ ^ 2 + w₂ ^ 2 - a * c) = 1)
    (h : c * A + a = 2 * (w₁ * x + w₂ * y)) :
    hermAct (reflE a c w₁ w₂ s) (A, x - y * I, 1) = (A, x + y * I, 1) := by
  refine Prod.ext ?_ (Prod.ext (Complex.ext ?_ ?_) ?_)
  · simp [hermAct, A00, reflE]
    linear_combination A * hs + s ^ 2 * a * h
  · simp [hermAct, A01, reflE]
    linear_combination x * hs + s ^ 2 * w₁ * h
  · simp [hermAct, A01, reflE]
    linear_combination y * hs + s ^ 2 * w₂ * h
  · simp [hermAct, A11, reflE]
    linear_combination hs + s ^ 2 * c * h

end QOU.HyperbolicVolume
