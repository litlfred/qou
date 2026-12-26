/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.ExistsPullback
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.FixesIff
import QOU.MathlibExt.RiemannHurwitz.BringQuotients
import QOU.MathlibExt.RiemannHurwitz.PointDivisors
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsCanonicalIff
import QOU.BringsSurface.ReyesCaroccaWeierstrass

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `exists_quotient_surface`

Archimedean step: T3 `exists_quotient_surface`
-/

set_option synthInstance.maxHeartbeats 400000

open Filter Topology RiemannSurfaceField MulAction RiemannRoch Polynomial
open QOU.BringsSurface.QuotientRiemannSurface QOU.BringsSurface.QuotientProjection QOU.BringsSurface.ReyesCaroccaWeierstrass

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

/-- **The quotient of a compact Riemann surface by a finite group `H` of biholomorphic maps.** It is a compact Riemann surface `Y` with a
holomorphic projection `π`. The fibres of `π` are the orbits. The meromorphic functions on `Y` are the meromorphic functions on `X` that
`H` leaves invariant, and the order at `p` is `|Stab p|` times the order at `π p`. The number `g'` of `IsQuotientGenus` is the genus of
`Y`: the formula of Riemann and Roch holds on `Y` with `g'`. -/
theorem exists_quotient_surface (X : CompactRiemannSurface) [Algebra ℂ[X] (MeroFun X.X)]
    [Algebra (RatFunc ℂ) (MeroFun X.X)] [IsScalarTower ℂ[X] (RatFunc ℂ) (MeroFun X.X)] [IsScalarTower ℂ ℂ[X] (MeroFun X.X)]
    [IsScalarTower ℂ (RatFunc ℂ) (MeroFun X.X)] [FiniteDimensional (RatFunc ℂ) (MeroFun X.X)]
    [Algebra.IsSeparable (RatFunc ℂ) (MeroFun X.X)]
    {pt : X.X ≃ curvePoints ℂ (MeroFun X.X)} (hpt : ∀ p, (pt p).1 = MeroFun.ordAt p)
    {Ψ : biholo X.X ≃* (MeroFun X.X ≃ₐ[ℂ] MeroFun X.X)} (hΨ : ∀ φ p, pt (φ • p) = Ψ φ • pt p)
    (H : Subgroup (biholo X.X)) [Finite H] {g' : ℕ} (hq : IsQuotientGenus ℂ (H.map Ψ.toMonoidHom) (genus ℂ (MeroFun X.X)) g') :
    ∃ (Y : CompactRiemannSurface) (π : X.X → Y.X) (Θ : MeroFun Y.X →ₐ[ℂ] MeroFun X.X),
      MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π ∧ Function.Surjective π ∧ (∀ p p', π p = π p' ↔ p ∈ orbit H p') ∧
      (∀ f, f ∈ Set.range Θ ↔ ∀ φ ∈ H, Ψ φ f = f) ∧
      (∀ p f, f ≠ 0 → MeroFun.ordAt p (Θ f) = Nat.card (stabilizer H p) * MeroFun.ordAt (π p) f) ∧
      ∃ W : Y.X →₀ ℤ, IsCanonical g' W := by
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
  have hord : ∀ (φ : biholo X.X) p f, MeroFun.ordAt (φ • p) (Ψ φ f) = MeroFun.ordAt p f := fun φ p f => by
    rw [← hpt, ← hpt, hΨ, smul_apply, AlgEquiv.symm_apply_apply]
  have hrange : ∀ f, f ∈ Set.range Θ ↔ ∀ φ ∈ H, Ψ φ f = f := fun f => by
    obtain ⟨f, hf, rfl⟩ := f.exists_ofMap
    rw [h1 f hf]
    exact ⟨fun h φ hφ => (fixes_iff φ (Ψ φ) (hord φ) hf).2 (h ⟨φ, hφ⟩), fun h φ => (fixes_iff φ.1 (Ψ φ.1) (hord φ.1) hf).1 (h φ.1 φ.2)⟩
  refine ⟨⟨orbitRel.Quotient H X.X⟩, Quotient.mk _, Θ, mdifferentiable_mk hhol, Quotient.mk_surjective,
    fun p p' => Quotient.eq.trans orbitRel_apply, hrange, fun p f hf => (h2 p f hf).2, ?_⟩
  letI : Algebra (MeroFun (orbitRel.Quotient H X.X)) (MeroFun X.X) := Θ.toRingHom.toAlgebra
  haveI : IsScalarTower ℂ (MeroFun (orbitRel.Quotient H X.X)) (MeroFun X.X) := IsScalarTower.of_algebraMap_eq fun c => (Θ.commutes c).symm
  haveI : Finite (H.map Ψ.toMonoidHom) := Finite.of_equiv H (H.equivMapOfInjective Ψ.toMonoidHom Ψ.injective).toEquiv
  obtain ⟨_, _, _, _, _, _, _, hq', β, hβ, hβo, hβv⟩ := exists_quotient_field (F := MeroFun (orbitRel.Quotient H X.X)) (H.map Ψ.toMonoidHom) fun f => by
    refine (hrange f).trans ⟨fun h σ hσ => ?_, fun h φ hφ => h _ ⟨φ, hφ, rfl⟩⟩
    obtain ⟨φ, hφ, rfl⟩ := hσ
    exact h φ hφ
  obtain ⟨W, hW⟩ := exists_isCanonicalDivisor ℂ (MeroFun (orbitRel.Quotient H X.X))
  rw [← hq.unique hq'] at hW
  have hst : ∀ p, Nat.card (stabilizer (H.map Ψ.toMonoidHom) (pt p)) = Nat.card (stabilizer H p) := fun p => by
    refine (Nat.card_congr ((H.equivMapOfInjective Ψ.toMonoidHom Ψ.injective).toEquiv.subtypeEquiv fun φ => ?_)).symm
    rw [mem_stabilizer_iff, mem_stabilizer_iff]
    exact ⟨fun h => (hΨ φ.1 p).symm.trans (congrArg pt h), fun h => pt.injective ((hΨ φ.1 p).trans h)⟩
  have hβq : ∀ p, (β (pt p)).1 = MeroFun.ordAt (Quotient.mk (orbitRel H X.X) p) := fun p => funext fun f => by
    by_cases hf : f = 0
    · rw [hf, MeroFun.ordAt_zero]; exact (β (pt p)).2.2.1
    · have h3 := hβv (pt p) f hf
      have h4 : (pt p).1 (Θ f) = _ := (congrFun (hpt p) _).trans (h2 p f hf).2
      rw [hst] at h3
      exact mul_left_cancel₀ (Nat.cast_ne_zero.2 Nat.card_pos.ne') (h3.symm.trans h4)
  have horb : ∀ p p', pt p ∈ orbit (H.map Ψ.toMonoidHom) (pt p') ↔ p ∈ orbit H p' := fun p p' => by
    constructor
    · rintro ⟨⟨_, φ, hφ, rfl⟩, h⟩
      exact ⟨⟨φ, hφ⟩, pt.injective ((hΨ φ p').trans h)⟩
    · rintro ⟨φ, rfl⟩
      exact ⟨⟨_, φ.1, φ.2, rfl⟩, (hΨ φ.1 p').symm⟩
  let pt' : orbitRel.Quotient H X.X → curvePoints ℂ (MeroFun (orbitRel.Quotient H X.X)) := fun q => ⟨MeroFun.ordAt q, by
    obtain ⟨p, rfl⟩ := Quotient.mk_surjective q
    rw [← hβq]; exact (β (pt p)).2⟩
  have hpt' : ∀ p, pt' (Quotient.mk (orbitRel H X.X) p) = β (pt p) := fun p => Subtype.ext (hβq p).symm
  have hbij : Function.Bijective pt' := by
    constructor
    · intro q q' h
      obtain ⟨p, rfl⟩ := Quotient.mk_surjective q
      obtain ⟨p', rfl⟩ := Quotient.mk_surjective q'
      rw [hpt', hpt', hβo, horb] at h
      exact Quotient.sound (orbitRel_apply.2 h)
    · intro μ
      obtain ⟨ν, rfl⟩ := hβ μ
      obtain ⟨p, rfl⟩ := pt.surjective ν
      exact ⟨_, hpt' p⟩
  refine ⟨(Finsupp.domCongr (Equiv.ofBijective pt' hbij)).symm W, (isCanonical_iff (pt := Equiv.ofBijective pt' hbij) fun _ => rfl).2 ?_⟩
  rwa [AddEquiv.apply_symm_apply]

end RiemannSurfaceQuotient
