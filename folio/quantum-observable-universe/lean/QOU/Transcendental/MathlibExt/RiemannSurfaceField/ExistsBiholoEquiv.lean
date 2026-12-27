/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.CompactSurface.PointMap
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.ExistsFunctionFieldAndPoints
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.OrdAtPull
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.FixesIff

set_option autoImplicit false

/-!
# Every compact Riemann surface and its function field: `exists_biholo_equiv`

Archimedean step: T3 `exists_biholo_equiv`
-/

open Filter Topology RiemannSurfaceField RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X] [CompactSpace X] [ConnectedSpace X]

/-- **The automorphisms of every compact Riemann surface are the automorphisms of its function field:** `φ` corresponds to
`f ↦ f ∘ φ⁻¹`. -/
theorem exists_biholo_equiv : ∃ Ψ : biholo X ≃* (MeroFun X ≃ₐ[ℂ] MeroFun X),
    (∀ φ f, Ψ φ f = MeroFun.pull (biholoHomeo φ).symm φ.2.2 f) ∧
      ∀ φ p f, MeroFun.ordAt (φ • p) (Ψ φ f) = MeroFun.ordAt p f := by
  obtain ⟨e, -, he⟩ := exists_mero_equiv X
  obtain ⟨_, _, _, _, _, _, _, pt, hpt⟩ := exists_functionField_and_points X
  have hinj : ∀ {p q : X}, (∀ f, MeroFun.ordAt p f = MeroFun.ordAt q f) → p = q := fun {p q} h =>
    pt.injective (Subtype.ext ((hpt p).trans ((funext h).trans (hpt q).symm)))
  let T : biholo X → (MeroFun X ≃ₐ[ℂ] MeroFun X) := fun φ => MeroFun.pullEquiv (biholoHomeo φ).symm φ.2.2 φ.2.1
  have hT : ∀ (φ : biholo X) p f, MeroFun.ordAt (φ • p) (T φ f) = MeroFun.ordAt p f := fun φ p f => by
    refine (ordAt_pull X (biholoHomeo φ).symm φ.2.2 φ.2.1 (φ • p) f).trans ?_
    exact congrArg (fun q => MeroFun.ordAt q f) (φ.1.symm_apply_apply p)
  let T' : biholo X →* (MeroFun X ≃ₐ[ℂ] MeroFun X) :=
    { toFun := T
      map_one' := AlgEquiv.ext fun g => by
        obtain ⟨f, hf, rfl⟩ := g.exists_ofMap
        rfl
      map_mul' := fun a b => AlgEquiv.ext fun g => by
        obtain ⟨f, hf, rfl⟩ := g.exists_ofMap
        rfl }
  have hTi : Function.Injective T' := fun a b hab => by
    refine Subtype.ext (Equiv.ext fun p => hinj fun f => ?_)
    have h1 := hT a p ((T a).symm f)
    have h2 := hT b p ((T a).symm f)
    rw [show T b = T a from hab.symm] at h2
    rw [AlgEquiv.apply_symm_apply] at h1 h2
    exact h1.trans h2.symm
  refine ⟨MulEquiv.ofBijective T' ⟨hTi, fun σ => ?_⟩, fun _ _ => rfl, hT⟩
  have key : ∀ τ : MeroFun X ≃ₐ[ℂ] MeroFun X, ∃ φ : X → X, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ ∧
      ∀ x f, MeroFun.ordAt (φ x) f = MeroFun.ordAt x (τ f) := fun τ => by
    choose φ hφ using fun x : X => pt.surjective ⟨_, comp_mem_curvePoints (pt x).2 τ⟩
    have h1 : ∀ x f, MeroFun.ordAt (φ x) f = MeroFun.ordAt x (τ f) := fun x f => by
      rw [← hpt, ← hpt, hφ]
    refine ⟨φ, CompactSurface.mdifferentiable_pointMap (σ := (e.trans τ).trans e.symm) fun x F => ?_, h1⟩
    rw [← he, ← he, h1]
    exact congrArg _ (e.apply_symm_apply _).symm
  obtain ⟨φ, d1, h1⟩ := key σ.symm
  obtain ⟨ψ, d2, h2⟩ := key σ
  have e1 : ∀ x, ψ (φ x) = x := fun x => hinj fun f => by rw [h2, h1, σ.symm_apply_apply]
  have e2 : ∀ x, φ (ψ x) = x := fun x => hinj fun f => by rw [h1, h2, σ.apply_symm_apply]
  refine ⟨⟨⟨φ, ψ, e1, e2⟩, d1, d2⟩, AlgEquiv.ext fun f => ?_⟩
  set a : biholo X := ⟨⟨φ, ψ, e1, e2⟩, d1, d2⟩
  have h3 : ∀ q g, MeroFun.ordAt q (T a g) = MeroFun.ordAt (ψ q) g := fun q g => by
    rw [← hT a (ψ q) g]
    exact congrArg (fun p => MeroFun.ordAt p (T a g)) (e2 q).symm
  refine eq_of_hasValue fun q c hc => ?_
  have h4 := (hasValue_map (e := (T a : MeroFun X →ₐ[ℂ] MeroFun X)) h3).1 hc
  exact (hasValue_map (e := (σ : MeroFun X →ₐ[ℂ] MeroFun X)) fun q g => (h2 q g).symm).2 h4

end RiemannSurfaceField
