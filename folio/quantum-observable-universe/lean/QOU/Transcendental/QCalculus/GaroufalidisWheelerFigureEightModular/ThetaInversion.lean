import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEight
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# `GaroufalidisWheelerFigureEightModular`, step 1 of 5: `th_S`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.7, eqs. (31)–(33).

`θ(e(x); e(τ))` is Mathlib's two-variable theta at `x + τ/2 + 1/2`, so its functional equation
gives the behaviour under `τ ↦ −1/τ`.

Archimedean step: T3 th_S
-/

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open QOU.QCalculus.GaroufalidisWheelerSlash Complex
open scoped MatrixGroups

noncomputable section

/-- `θ` in additive coordinates: `th x τ = θ(e(x); e(τ))`. -/
def th (x τ : ℂ) : ℂ := MathlibExt.QPochhammerTheta.jacobiTheta (e x) (e τ)

/-- The `S`-transformation of `θ`, from Mathlib's functional equation. -/
theorem th_S (x : ℂ) {j : ℂ} (hj : j ≠ 0) :
    th (x / j) (-1 / j) =
      (-I * j) ^ (1 / 2 : ℂ) * e ((x + (j - 1) / 2) ^ 2 / (2 * j)) * th x j := by
  have th_eq_jacobiTheta₂ : ∀ x τ : ℂ, th x τ = jacobiTheta₂ (x + τ / 2 + 1 / 2) τ := by
    intro x τ
    unfold th MathlibExt.QPochhammerTheta.jacobiTheta jacobiTheta₂
    refine tsum_congr fun k => ?_
    have htri : (MathlibExt.QPochhammerTheta.tri k : ℂ) * 2 = k * (k + 1) := by
      have := MathlibExt.QPochhammerTheta.two_mul_tri k
      have h2 : ((2 * MathlibExt.QPochhammerTheta.tri k : ℤ) : ℂ) = ((k * (k + 1) : ℤ) : ℂ) := by rw [this]
      push_cast at h2; linear_combination h2
    have hneg : (-1 : ℂ) = Complex.exp (Real.pi * I) := Complex.exp_pi_mul_I.symm
    unfold MathlibExt.QPochhammerTheta.jacobiThetaTerm jacobiTheta₂_term e
    rw [hneg, ← Complex.exp_int_mul, ← Complex.exp_int_mul, ← Complex.exp_int_mul,
      ← Complex.exp_add, ← Complex.exp_add]
    congr 1
    linear_combination (Real.pi * I * τ) * htri
  have hs : (-I * j) ^ (1 / 2 : ℂ) ≠ 0 := by simp [Complex.cpow_eq_zero_iff, hj]
  have h := jacobiTheta₂_functional_equation (x + (j - 1) / 2) j
  have h1 : th x j = jacobiTheta₂ (x + (j - 1) / 2) j := by
    rw [th_eq_jacobiTheta₂, ← jacobiTheta₂_add_left (x + (j - 1) / 2)]
    congr 1; ring
  have h2 : th (x / j) (-1 / j) = jacobiTheta₂ ((x + (j - 1) / 2) / j) (-1 / j) := by
    rw [th_eq_jacobiTheta₂]; congr 1; field_simp; ring
  have h3 : e ((x + (j - 1) / 2) ^ 2 / (2 * j)) *
      cexp (-Real.pi * I * (x + (j - 1) / 2) ^ 2 / j) = 1 := by
    unfold e; rw [← Complex.exp_add, ← Complex.exp_zero]; congr 1; field_simp; ring
  rw [h1, h, h2]
  generalize jacobiTheta₂ ((x + (j - 1) / 2) / j) (-1 / j) = J
  generalize e ((x + (j - 1) / 2) ^ 2 / (2 * j)) = E at h3 ⊢
  generalize cexp (-Real.pi * I * (x + (j - 1) / 2) ^ 2 / j) = F at h3 ⊢
  calc J = (E * F) * J := by rw [h3, one_mul]
    _ = _ := by field_simp

end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
