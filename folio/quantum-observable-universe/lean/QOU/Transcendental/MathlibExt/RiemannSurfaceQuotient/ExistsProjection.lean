/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.ExistsPullback
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.BiholoEquiv
import QOU.BringsSurface.ReyesCaroccaWeierstrass

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `exists_projection`

Archimedean step: T3 `exists_projection`
-/

open Filter Topology RiemannSurfaceField MulAction
open QOU.BringsSurface.QuotientRiemannSurface QOU.BringsSurface.QuotientProjection QOU.BringsSurface.ReyesCaroccaWeierstrass

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

/-- **The quotient of a compact Riemann surface by a finite group `H` of biholomorphic maps.** For every compact Riemann surface `X`, the
quotient is a compact Riemann surface `Y` with a holomorphic projection `π`. The fibres of `π` are the orbits. The meromorphic functions
on `Y` are the meromorphic functions `f` on `X` with `f ∘ φ = f` for all `φ ∈ H`, and the order at `p` is `|Stab p|` times the order at
`π p`. -/
theorem exists_projection (X : CompactRiemannSurface) (H : Subgroup (biholo X.X)) [Finite H] :
    ∃ (Y : CompactRiemannSurface) (π : X.X → Y.X) (Θ : MeroFun Y.X →ₐ[ℂ] MeroFun X.X),
      MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π ∧ Function.Surjective π ∧ (∀ p p', π p = π p' ↔ p ∈ orbit H p') ∧
      (∀ f, f ∈ Set.range Θ ↔ ∀ φ ∈ H, MeroFun.pull (biholoHomeo φ) φ.2.1 f = f) ∧
      ∀ p f, f ≠ 0 → MeroFun.ordAt p (Θ f) = Nat.card (stabilizer H p) * MeroFun.ordAt (π p) f := by
  haveI : IsManifold 𝓘(ℂ) 1 X.X := X.manifold.of_le (by exact_mod_cast le_top)
  haveI : FaithfulSMul H X.X := ⟨fun {a b} h => Subtype.ext (Subtype.ext (Equiv.ext h))⟩
  have hhol : ∀ φ : H, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : X.X => φ • x) := fun φ => φ.1.2.1
  letI := chartedSpace hhol
  haveI hM : IsManifold 𝓘(ℂ) ω (orbitRel.Quotient H X.X) := isManifold_quotient hhol
  haveI : IsManifold 𝓘(ℂ) ∞ (orbitRel.Quotient H X.X) := hM.of_le le_top
  haveI : IsManifold 𝓘(ℂ) 1 (orbitRel.Quotient H X.X) := hM.of_le le_top
  haveI := t2Space_quotient hhol
  haveI : CompactSpace (orbitRel.Quotient H X.X) := Quotient.compactSpace
  obtain ⟨Θ, h1, h2⟩ := exists_pullback hhol
  refine ⟨⟨orbitRel.Quotient H X.X⟩, Quotient.mk _, Θ, mdifferentiable_mk hhol, Quotient.mk_surjective,
    fun p p' => Quotient.eq.trans orbitRel_apply, fun f => ?_, fun p f hf => (h2 p f hf).2⟩
  obtain ⟨f, hf, rfl⟩ := f.exists_ofMap
  have h5 : ∀ φ : biholo X.X, MeroFun.pull (biholoHomeo φ) φ.2.1 (MeroFun.ofMap f hf) = MeroFun.ofMap f hf ↔
      ∀ p, (fun x => f (φ • x)) =ᶠ[𝓝[≠] p] f := fun φ => by
    refine (Eq.congr_left (MeroFun.pull_ofMap (biholoHomeo φ) φ.2.1 f hf)).trans ?_
    rw [MeroFun.ofMap_eq]; rfl
  rw [h1 f hf]
  exact ⟨fun h φ hφ => (h5 φ).2 (h ⟨φ, hφ⟩), fun h φ => (h5 φ.1).1 (h φ.1 φ.2)⟩

end RiemannSurfaceQuotient
