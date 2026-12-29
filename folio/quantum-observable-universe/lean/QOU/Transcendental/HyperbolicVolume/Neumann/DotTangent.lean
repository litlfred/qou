import QOU.Core.SphereForm
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pi
import Mathlib.Analysis.Calculus.Deriv.Basic

/-!
# A derivative of a map to the unit quaternions is a tangent vector

Archimedean step: T3 dot_dX
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.SlTwoForm

/-- The derivative of `X` in the direction of the `k`-th coordinate. -/
noncomputable def dX (X : (Fin 3 → ℝ) → Fin 4 → ℝ) (p : Fin 3 → ℝ) (k : Fin 3) : Fin 4 → ℝ :=
  fun i => fderiv ℝ (fun q => X q i) p (Pi.single k 1)

/-- **The derivative is orthogonal to the value.** -/
theorem dot_dX {X : (Fin 3 → ℝ) → Fin 4 → ℝ} {p : Fin 3 → ℝ} (hX : ∀ i, DifferentiableAt ℝ (fun q => X q i) p)
    (h1 : ∀ᶠ q in 𝓝 p, dot (X q) (X q) = 1) (k : Fin 3) : dot (X p) (dX X p k) = 0 := by
  have d1 : ∀ i, HasFDerivAt (fun q => X q i) (fderiv ℝ (fun q => X q i) p) p := fun i => (hX i).hasFDerivAt
  have e1 : HasFDerivAt (fun q => dot (X q) (X q)) _ p :=
    ((((d1 0).mul (d1 0)).add ((d1 1).mul (d1 1))).add ((d1 2).mul (d1 2))).add ((d1 3).mul (d1 3))
  have e2 := (e1.congr_of_eventuallyEq (h1.mono fun q hq => hq.symm)).unique (hasFDerivAt_const (1 : ℝ) p)
  have e3 := congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℝ => T (Pi.single k 1)) e2
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, ContinuousLinearMap.zero_apply, smul_eq_mul] at e3
  simp only [dot, dX]
  linear_combination e3 / 2

end QOU.HyperbolicVolume.Neumann
