import QOU.Transcendental.MathlibExt.GrossKoblitz.ContinuousGammaZp

/-!
# Gross–Koblitz formula: `hasSum_gammaDiff`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 hasSum_gammaDiff
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- The function `z ↦ Γ_p(-a - p z)`. -/
noncomputable def gammaShift (hp2 : p ≠ 2) (a : ℕ) : C(ℤ_[p], ℤ_[p]) :=
  ⟨fun z => gammaZp hp2 (-(a : ℤ_[p]) - p * z), (continuous_gammaZp hp2).comp (by fun_prop)⟩

theorem hasSum_gammaDiff (hp2 : p ≠ 2) (a : ℕ) (z : ℤ_[p]) :
    HasSum (fun k => mahler k z * gammaDiff hp2 a k) (gammaZp hp2 (-(a : ℤ_[p]) - p * z)) := by
  have h := ContinuousMap.hasSum_apply (PadicInt.hasSum_mahler (gammaShift hp2 a)) z
  first | exact h | simpa [mahlerTerm_apply, smul_eq_mul, Function.comp_def] using h | (convert h using 2 <;> simp [mahlerTerm_apply, smul_eq_mul, Function.comp_def])

end MoritaGamma
