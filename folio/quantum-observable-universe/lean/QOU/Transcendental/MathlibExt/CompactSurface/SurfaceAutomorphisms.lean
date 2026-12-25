import QOU.Transcendental.MathlibExt.CompactSurface.Pullback
import QOU.Transcendental.MathlibExt.CompactSurface.PointMap
import QOU.Transcendental.MathlibExt.CompactSurface.ChartDerivative

/-!
# Biholomorphisms and field automorphisms

`exists_biholomorphism_iff`: a biholomorphism of `X` takes `P` to `Q` if and only if an
automorphism of the field of meromorphic functions over `ℂ` takes `ord P` to `ord Q`.

Archimedean step: T3 exists_biholomorphism_iff
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass

namespace CompactSurface

variable {X : CompactRiemannSurface}

/-- **The automorphisms of the function field are the biholomorphisms.** -/
theorem exists_biholomorphism_iff {P Q : X.X} :
    (∃ φ : X.X ≃ₜ X.X, IsBiholomorphism φ ∧ φ P = Q) ↔
      ∃ σ : Mero X.X ≃ₐ[ℂ] Mero X.X, (ord Q : Mero X.X → ℤ) = fun F => ord P (σ F) := by
  constructor
  · rintro ⟨φ, ⟨h1, h2⟩, rfl⟩
    exact ⟨pullEquiv φ h1 h2, funext fun F => (ord_pull φ h1 h2 F P).symm⟩
  · rintro ⟨σ, hσ⟩
    have key : ∀ τ : Mero X.X ≃ₐ[ℂ] Mero X.X, ∃ φ : X.X → X.X,
        ∀ x F, ord (φ x) F = ord x (τ F) := fun τ => by
      choose φ hφ using fun x : X.X =>
        mem_curvePoints_iff_ord.1 (comp_mem_curvePoints (ord_mem x) τ)
      exact ⟨φ, fun x F => (congrFun (hφ x) F).symm⟩
    obtain ⟨φ, hφ⟩ := key σ
    obtain ⟨ψ, hψ⟩ := key σ.symm
    have e1 : ∀ x, ψ (φ x) = x := fun x => ord_injective (funext fun F => by
      rw [hψ, hφ, σ.apply_symm_apply])
    have e2 : ∀ x, φ (ψ x) = x := fun x => ord_injective (funext fun F => by
      rw [hφ, hψ, σ.symm_apply_apply])
    refine ⟨⟨⟨φ, ψ, e1, e2⟩, continuous_pointMap hφ, continuous_pointMap hψ⟩,
      ⟨mdifferentiable_pointMap hφ, mdifferentiable_pointMap hψ⟩, ?_⟩
    refine ord_injective (funext fun F => ?_)
    rw [hσ]
    exact hφ P F

end CompactSurface
