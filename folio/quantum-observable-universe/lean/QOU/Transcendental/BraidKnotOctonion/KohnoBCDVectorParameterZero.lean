import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# The parameter of the `R`-matrix as a function of the KZ parameter

`s = e^{πiκ/2}`, so `q = s² = e^{πiκ}`, and `s = 1` at `κ = 0`.

Archimedean step: T1 `sPar_zero`
-/

namespace QOU.KohnoBCD.BMWTensor

/-- `s = e^{πiκ/2}`. -/
noncomputable def sPar (κ : ℂ) : ℂˣ :=
  Units.mk0 (Complex.exp (κ * (Real.pi * Complex.I / 2))) (Complex.exp_ne_zero _)

@[simp] lemma sPar_zero : sPar 0 = 1 := Units.ext (by simp [sPar])

end QOU.KohnoBCD.BMWTensor
