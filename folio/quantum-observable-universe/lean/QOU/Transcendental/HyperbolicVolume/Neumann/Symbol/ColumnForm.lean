import QOU.Transcendental.HyperbolicVolume.Neumann.MaurerCartan
import QOU.Transcendental.HyperbolicVolume.Neumann.DivergenceQuotient
import QOU.Core.SlTwoColumnSymbol

/-!
# A linear form on the second column of a frame

For a map `β` to `SL(2, ℂ)` and a vector `x` in `ℂ²`, `columnForm x β = x₀ b + x₁ d`, where `(b, d)` is the second column of `β`. Its
derivative is `-h f + e (x₀ a + x₁ c)`, where `h` and `e` are entries of `β⁻¹dβ`.

Archimedean step: T3 partial_columnForm
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm QOU.Core.SlTwoColumnSymbol

/-- The value of the linear form `x` on the second column of `β`. -/
noncomputable def columnForm (x : Fin 2 → ℂ) (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) : ℂ := x 0 * β p 0 1 + x 1 * β p 1 1

/-- The derivative of `columnForm` in the direction of the `k`-th coordinate. -/
noncomputable def dColumnForm (x : Fin 2 → ℂ) (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) (k : Fin 3) : ℂ :=
  x 0 * partialDeriv β p k 0 1 + x 1 * partialDeriv β p k 1 1

/-- **The derivative of a linear form on the second column.** -/
theorem partial_columnForm {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p) (x : Fin 2 → ℂ) (k : Fin 3) :
    fderiv ℝ (columnForm x β) p (Pi.single k 1) = dColumnForm x β p k ∧
      dColumnForm x β p k = -logDeriv β p k 0 * columnForm x β p + logDeriv β p k 1 * (x 0 * β p 0 0 + x 1 * β p 1 0) := by
  constructor
  · have h := ((hβ 0 1).hasFDerivAt.const_mul (x 0)).add ((hβ 1 1).hasFDerivAt.const_mul (x 1))
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) h.fderiv).trans ?_
    simp [dColumnForm, partialDeriv]
  · have h1 := trace_logDeriv hβ k
    have := deriv_add_diag (a₁ := partialDeriv β p k 0 0) (b₁ := partialDeriv β p k 0 1) (c₁ := partialDeriv β p k 1 0)
      (d₁ := partialDeriv β p k 1 1) (sl_det (β p)) (by linear_combination h1) (x 0) (x 1)
    simp only [dColumnForm, columnForm, logDeriv, formH, formE, Matrix.cons_val_zero, Matrix.cons_val_one]
    linear_combination this

end QOU.HyperbolicVolume.Neumann
