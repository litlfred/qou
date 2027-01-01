import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# `lem:mi-sw-abelianisation-cartan` — weight split of the connection form

LaTeX label: `lem:mi-sw-abelianisation-cartan`

`mi_sw_cartan_weight_split` (2026-12-11): in a fixed trivialisation the connection is a
matrix-valued `1`-form, and its value on each tangent vector is a traceless `2 × 2` matrix.
Such a matrix is uniquely `a H + b E₊ + c E₋`; when it lies in `𝔰𝔲(2)` (skew-Hermitian),
`a` is purely imaginary and `c = −conj b`. The triviality of the bundle and the
identification of the Cartan coefficient with `X dz` are not here (see
`rem:mi-sw-cartan-seiberg-witten`).
-/

set_option autoImplicit false

namespace QOU.ArchimedeanUniverse.CartanSplit

open Matrix

/-- The standard generators of `𝔰𝔩₂(ℂ)`. -/
def H : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]
def Ep : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 0, 0]
def Em : Matrix (Fin 2) (Fin 2) ℂ := !![0, 0; 1, 0]

/-- **Item 2, weight-space split.** Every traceless `M` is uniquely
`a H + b E₊ + c E₋`. -/
theorem weight_split (M : Matrix (Fin 2) (Fin 2) ℂ) (hM : M.trace = 0) :
    ∃! abc : ℂ × ℂ × ℂ, M = abc.1 • H + abc.2.1 • Ep + abc.2.2 • Em := by
  have h11 : M 1 1 = -M 0 0 := by
    rw [Matrix.trace_fin_two] at hM; linear_combination hM
  refine ⟨(M 0 0, M 0 1, M 1 0), ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [H, Ep, Em, h11]
  · rintro ⟨a, b, c⟩ h
    have e00 := congrFun (congrFun h 0) 0
    have e01 := congrFun (congrFun h 0) 1
    have e10 := congrFun (congrFun h 1) 0
    simp [H, Ep, Em] at e00 e01 e10
    simp [e00, e01, e10]

/-- **Item 2, the `𝔰𝔲(2)` case.** For `M` skew-Hermitian and traceless, the Cartan
coefficient `a = M₀₀` is purely imaginary and `c = −conj b`. -/
theorem su2_coeffs (M : Matrix (Fin 2) (Fin 2) ℂ) (hM : M.trace = 0) (hs : Mᴴ = -M) :
    M = M 0 0 • H + M 0 1 • Ep + M 1 0 • Em ∧ (M 0 0).re = 0 ∧
      M 1 0 = -(starRingEnd ℂ) (M 0 1) := by
  have h11 : M 1 1 = -M 0 0 := by
    rw [Matrix.trace_fin_two] at hM; linear_combination hM
  have s00 := congrFun (congrFun hs 0) 0
  have s01 := congrFun (congrFun hs 0) 1
  simp [Matrix.conjTranspose_apply] at s00 s01
  refine ⟨?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [H, Ep, Em, h11]
  · have := congrArg Complex.re s00
    simp only [Complex.conj_re, Complex.neg_re] at this
    have h2 : 2 * (M 0 0).re = 0 := by rw [two_mul]; nth_rewrite 1 [this]; ring
    simpa using h2
  · have := congrArg (starRingEnd ℂ) s01
    rw [Complex.conj_conj, map_neg] at this
    exact this

/-- **`lem:mi-sw-abelianisation-cartan`** (pointwise form, applied to the value of the
connection form on each tangent vector in a fixed trivialisation): the unique weight split
of a traceless matrix, and for an `𝔰𝔲(2)` value an imaginary Cartan coefficient and
`A⁻ = −conj A⁺`. -/
theorem mi_sw_cartan_weight_split (M : Matrix (Fin 2) (Fin 2) ℂ) (hM : M.trace = 0) :
    (∃! abc : ℂ × ℂ × ℂ, M = abc.1 • H + abc.2.1 • Ep + abc.2.2 • Em) ∧
      (Mᴴ = -M → (M 0 0).re = 0 ∧ M 1 0 = -(starRingEnd ℂ) (M 0 1)) :=
  ⟨weight_split M hM, fun hs => (su2_coeffs M hM hs).2⟩

end QOU.ArchimedeanUniverse.CartanSplit
