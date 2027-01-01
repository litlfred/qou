/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MfderivEqFderiv
import QOU.Transcendental.MathlibExt.CompactSurface.ChartDerivative.CoeffEq

set_option autoImplicit false

/-!
# The coefficient of the pullback of a form

Let `q : X → Y` be a holomorphic map of compact Riemann surfaces and `η` a form on `Y`. In charts of `X` and `Y` the map `q` is a
function `C`, and the coefficient of `q^* η` at `z` is the coefficient of `η` at `C z` times `C'(z)`.

Archimedean step: T3 `coeff_pullback`
-/

open Filter Topology

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace RiemannSurfaceField

variable {X Y : CompactRiemannSurface}

/-- The pullback `q^* η`. -/
noncomputable def pullback (q : X.X → Y.X) (η : ∀ y : Y.X, TangentSpace 𝓘(ℂ) y →L[ℂ] ℂ) (x : X.X) : TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ :=
  (η (q x)).comp (mfderiv 𝓘(ℂ) 𝓘(ℂ) q x)

theorem coeff_pullback {q : X.X → Y.X} (hq : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q) (η : ∀ y : Y.X, TangentSpace 𝓘(ℂ) y →L[ℂ] ℂ) {x₀ : X.X}
    {y₀ : Y.X} {z : ℂ} (hz : z ∈ (chartAt ℂ x₀).target) (hy : q ((chartAt ℂ x₀).symm z) ∈ (chartAt ℂ y₀).source) :
    DifferentiableAt ℂ (fun z => chartAt ℂ y₀ (q ((chartAt ℂ x₀).symm z))) z ∧
      coeff X (pullback q η) x₀ z = coeff Y η y₀ (chartAt ℂ y₀ (q ((chartAt ℂ x₀).symm z))) *
        deriv (fun z => chartAt ℂ y₀ (q ((chartAt ℂ x₀).symm z))) z := by
  have hS := (mdifferentiable_chart (I := 𝓘(ℂ)) x₀).mdifferentiableAt_symm hz
  have hqS := (hq _).comp z hS
  have hC : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (fun z => chartAt ℂ y₀ (q ((chartAt ℂ x₀).symm z))) z :=
    ((mdifferentiable_chart (I := 𝓘(ℂ)) y₀).mdifferentiableAt hy).comp z hqS
  have hC' := mdifferentiableAt_iff_differentiableAt.1 hC
  refine ⟨hC', ?_⟩
  set C : ℂ → ℂ := fun z => chartAt ℂ y₀ (q ((chartAt ℂ x₀).symm z)) with hCdef
  have hS' := (mdifferentiable_chart (I := 𝓘(ℂ)) y₀).mdifferentiableAt_symm ((chartAt ℂ y₀).map_source hy)
  have e : (chartAt ℂ y₀).symm ∘ C =ᶠ[𝓝 z] q ∘ (chartAt ℂ x₀).symm := by
    filter_upwards [hqS.continuousAt.eventually ((chartAt ℂ y₀).open_source.mem_nhds hy)] with w hw
    exact (chartAt ℂ y₀).left_inv hw
  have h1 := e.mfderiv_eq (I := 𝓘(ℂ)) (I' := 𝓘(ℂ))
  rw [mfderiv_comp z hS' hC, mfderiv_comp z (hq _) hS, mfderiv_eq_fderiv] at h1
  let A : ℂ →L[ℂ] ℂ := mfderiv 𝓘(ℂ) 𝓘(ℂ) q ((chartAt ℂ x₀).symm z)
  let S : ℂ →L[ℂ] ℂ := mfderiv 𝓘(ℂ) 𝓘(ℂ) (chartAt ℂ x₀).symm z
  let T : ℂ →L[ℂ] ℂ := mfderiv 𝓘(ℂ) 𝓘(ℂ) (chartAt ℂ y₀).symm (C z)
  let N : Y.X → ℂ →L[ℂ] ℂ := η
  have h3 : A (S 1) = deriv C z * T 1 := by
    have h2 : T (fderiv ℂ C z 1) = A (S 1) := congrArg (fun T : ℂ →L[ℂ] ℂ => T 1) h1
    rw [← h2]
    show T (deriv C z) = _
    have := T.map_smul (deriv C z) 1
    rwa [smul_eq_mul, mul_one, smul_eq_mul] at this
  have h4 : (chartAt ℂ y₀).symm (C z) = q ((chartAt ℂ x₀).symm z) := e.self_of_nhds
  show N (q ((chartAt ℂ x₀).symm z)) (A (S 1)) = N ((chartAt ℂ y₀).symm (C z)) (T 1) * deriv C z
  rw [h3, h4]
  have := (N (q ((chartAt ℂ x₀).symm z))).map_smul (deriv C z) (T 1)
  rw [smul_eq_mul, smul_eq_mul] at this
  rw [this, mul_comm]

end RiemannSurfaceField
