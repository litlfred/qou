/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.Basic
import QOU.Core.ChernSimonsVariation

/-!
# The derivative of the density of the Chern–Simons form

Archimedean step: T3 `hasDerivAt_density`
-/

set_option autoImplicit false

open QOU.Core.ChernSimonsVariation

namespace MathlibExt.ChernSimonsForm

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℂ 𝔸]

/-- The derivative of the density along a curve of connections is its variation. -/
theorem hasDerivAt_density (τ : 𝔸 →L[ℂ] ℂ) {A : ℝ → Fin 3 → 𝔸} {D : ℝ → Fin 3 → Fin 3 → 𝔸}
    {B : Fin 3 → 𝔸} {E : Fin 3 → Fin 3 → 𝔸} {t : ℝ} (hA : ∀ i, HasDerivAt (fun s => A s i) (B i) t)
    (hD : ∀ i j, HasDerivAt (fun s => D s i j) (E i j) t) :
    HasDerivAt (fun s => density τ.toLinearMap.toAddMonoidHom (A s) (D s))
      (variation τ.toLinearMap.toAddMonoidHom (A t) B (D t) E) t := by
  have hτ : ∀ {f : ℝ → 𝔸} {f' : 𝔸}, HasDerivAt f f' t →
      HasDerivAt (fun s => τ.toLinearMap.toAddMonoidHom (f s)) (τ.toLinearMap.toAddMonoidHom f')
          t := fun h =>
    (τ.restrictScalars ℝ).hasFDerivAt.comp_hasDerivAt t h
  exact (((hτ ((hA 0).mul ((hD 1 2).sub (hD 2 1)))).add
    (hτ ((hA 1).mul ((hD 2 0).sub (hD 0 2))))).add
    (hτ ((hA 2).mul ((hD 0 1).sub (hD 1 0))))).add
    ((hτ ((hA 0).mul (((hA 1).mul (hA 2)).sub ((hA 2).mul (hA 1))))).const_mul 2)

end MathlibExt.ChernSimonsForm
