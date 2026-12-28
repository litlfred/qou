import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivComp

/-!
# The logarithmic derivative from the derivatives of the entries

Archimedean step: T1 logDeriv_of_entries
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.QuaternionPoincare (SL2C)

/-- **The logarithmic derivative**, when the derivatives `T i j` of the entries are known. -/
theorem logDeriv_of_entries {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} {T : Fin 2 → Fin 2 → (Fin 3 → ℝ) →L[ℝ] ℂ}
    (h : ∀ i j, HasFDerivAt (fun q => β q i j) (T i j) p) (k : Fin 3) :
    logDeriv β p k = ![formH (β p) fun i j => T i j (Pi.single k 1), formE (β p) fun i j => T i j (Pi.single k 1),
      formF (β p) fun i j => T i j (Pi.single k 1)] := by
  have e : partialDeriv β p k = fun i j => T i j (Pi.single k 1) := funext fun i => funext fun j => by rw [partialDeriv, (h i j).fderiv]
  rw [logDeriv, e]

end QOU.HyperbolicVolume.Neumann
