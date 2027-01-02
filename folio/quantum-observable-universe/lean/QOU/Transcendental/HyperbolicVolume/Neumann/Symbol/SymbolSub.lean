import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.DensityEqDivSymbol

/-!
# Two linear forms on the second column

`h ∧ dlog f - h ∧ dlog g = dlog f ∧ dlog g`: the 2-form that compares two linear forms is a symbol of two functions.

Archimedean step: T3 symbolField_sub
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm QOU.Core.SlTwoColumnSymbol

/-- **The change of the linear form.** -/
theorem symbolField_sub {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p) {x y : Fin 2 → ℂ}
    (hx : columnForm x β p ≠ 0) (hy : columnForm y β p ≠ 0) :
    symbolField x β p - symbolField y β p = wedge (dlogForm x β p) (dlogForm y β p) := by
  have key : ∀ i j, diagForm β p i * dlogForm x β p j - diagForm β p j * dlogForm x β p i -
      (diagForm β p i * dlogForm y β p j - diagForm β p j * dlogForm y β p i) =
      dlogForm x β p i * dlogForm y β p j - dlogForm x β p j * dlogForm y β p i := fun i j => by
    have h := symbol_of_two_forms (a₁ := partialDeriv β p i 0 0) (b₁ := partialDeriv β p i 0 1) (c₁ := partialDeriv β p i 1 0)
      (d₁ := partialDeriv β p i 1 1) (a₂ := partialDeriv β p j 0 0) (b₂ := partialDeriv β p j 0 1) (c₂ := partialDeriv β p j 1 0)
      (d₂ := partialDeriv β p j 1 1) (sl_det (β p)) (by linear_combination trace_logDeriv hβ i)
      (by linear_combination trace_logDeriv hβ j) (x 0) (x 1) (y 0) (y 1)
    change diagForm β p i * (dColumnForm x β p j * columnForm y β p - dColumnForm y β p j * columnForm x β p) -
      diagForm β p j * (dColumnForm x β p i * columnForm y β p - dColumnForm y β p i * columnForm x β p) =
      dColumnForm x β p i * dColumnForm y β p j - dColumnForm x β p j * dColumnForm y β p i at h
    simp only [dlogForm]
    field_simp
    linear_combination h
  funext i
  fin_cases i
  exacts [key 1 2, key 2 0, key 0 1]

end QOU.HyperbolicVolume.Neumann
