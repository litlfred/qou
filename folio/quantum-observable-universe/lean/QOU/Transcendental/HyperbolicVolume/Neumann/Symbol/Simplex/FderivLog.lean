import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DiagAt
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DlogOfExp

/-!
# The derivative of the logarithm of a linear form

Archimedean step: T3 fderiv_log_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The derivative of a logarithm of a linear form, on any vector. -/
theorem fderiv_log_eq {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p) {x : Fin 2 → ℂ}
    (hx : columnForm x β p ≠ 0) {l : (Fin 3 → ℝ) → ℂ} (hl : DifferentiableAt ℝ l p)
    (h : ∀ᶠ q in nhds p, Complex.exp (2 * l q) = columnForm x β q ^ 2) (k : Fin 3) :
    fderiv ℝ l p (Pi.single k 1) = -diagAt β p (Pi.single k 1) + logDeriv β p k 1 * ((x 0 * β p 0 0 + x 1 * β p 1 0) / columnForm x β p) := by
  rw [← dlogForm_eq_fderiv hβ hx hl h, dlogForm, (partial_columnForm hβ x k).2]
  show _ = -logDeriv β p k 0 + _
  field_simp

end QOU.HyperbolicVolume.Neumann
