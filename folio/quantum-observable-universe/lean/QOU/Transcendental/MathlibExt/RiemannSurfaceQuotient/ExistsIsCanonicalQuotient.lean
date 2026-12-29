/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsCanonicalIff
import QOU.MathlibExt.RiemannHurwitz.BringQuotients
import QOU.MathlibExt.RiemannHurwitz.PointDivisors
import QOU.BringsSurface.ReyesCaroccaWeierstrass
import Mathlib.Analysis.Complex.Polynomial.Basic

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `exists_isCanonical_quotient`

Archimedean step: T3 `exists_isCanonical_quotient`
-/

set_option synthInstance.maxHeartbeats 400000

open Filter Topology RiemannSurfaceField MulAction RiemannRoch Polynomial
open QOU.BringsSurface.ReyesCaroccaWeierstrass

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

/-- **The genus of the quotient.** Let the functions on `X` be a finite separable extension of `ℂ(x)`, let `pt` identify the points of `X`
with the points of that field, and let `Ψ` be the action of the biholomorphic maps on the functions. Let `π : X → Y` be a surjection whose
fibres are the orbits of `H`, such that the functions on `Y` are the invariant functions on `X` and the order at `p` is `|Stab p|` times
the order at `π p`. The number `g'` of `IsQuotientGenus` is the genus of `Y`: the formula of Riemann and Roch holds on `Y` with `g'`. -/
theorem exists_isCanonical_quotient {X Y : CompactRiemannSurface} [Algebra ℂ[X] (MeroFun X.X)]
    [Algebra (RatFunc ℂ) (MeroFun X.X)] [IsScalarTower ℂ[X] (RatFunc ℂ) (MeroFun X.X)] [IsScalarTower ℂ ℂ[X] (MeroFun X.X)]
    [IsScalarTower ℂ (RatFunc ℂ) (MeroFun X.X)] [FiniteDimensional (RatFunc ℂ) (MeroFun X.X)]
    [Algebra.IsSeparable (RatFunc ℂ) (MeroFun X.X)]
    {pt : X.X ≃ curvePoints ℂ (MeroFun X.X)} (hpt : ∀ p, (pt p).1 = MeroFun.ordAt p)
    {Ψ : biholo X.X ≃* (MeroFun X.X ≃ₐ[ℂ] MeroFun X.X)} (hΨ : ∀ φ p, pt (φ • p) = Ψ φ • pt p)
    {H : Subgroup (biholo X.X)} [Finite H] {g' : ℕ} (hq : IsQuotientGenus ℂ (H.map Ψ.toMonoidHom) (genus ℂ (MeroFun X.X)) g')
    {π : X.X → Y.X} (hs : Function.Surjective π) (hπ : ∀ p p', π p = π p' ↔ p ∈ orbit H p') (Θ : MeroFun Y.X →ₐ[ℂ] MeroFun X.X)
    (hrange : ∀ f, f ∈ Set.range Θ ↔ ∀ φ ∈ H, Ψ φ f = f)
    (hΘ : ∀ p f, f ≠ 0 → MeroFun.ordAt p (Θ f) = Nat.card (stabilizer H p) * MeroFun.ordAt (π p) f) :
    ∃ W : Y.X →₀ ℤ, IsCanonical g' W := by
  letI : Algebra (MeroFun Y.X) (MeroFun X.X) := Θ.toRingHom.toAlgebra
  haveI : IsScalarTower ℂ (MeroFun Y.X) (MeroFun X.X) := IsScalarTower.of_algebraMap_eq fun c => (Θ.commutes c).symm
  haveI : Finite (H.map Ψ.toMonoidHom) := Finite.of_equiv H (H.equivMapOfInjective Ψ.toMonoidHom Ψ.injective).toEquiv
  obtain ⟨_, _, _, _, _, _, _, hq', β, hβ, hβo, hβv⟩ := exists_quotient_field (F := MeroFun Y.X) (H.map Ψ.toMonoidHom) fun f => by
    refine (hrange f).trans ⟨fun h σ hσ => ?_, fun h φ hφ => h _ ⟨φ, hφ, rfl⟩⟩
    obtain ⟨φ, hφ, rfl⟩ := hσ
    exact h φ hφ
  obtain ⟨W, hW⟩ := exists_isCanonicalDivisor ℂ (MeroFun Y.X)
  rw [← hq.unique hq'] at hW
  have hst : ∀ p, Nat.card (stabilizer (H.map Ψ.toMonoidHom) (pt p)) = Nat.card (stabilizer H p) := fun p => by
    refine (Nat.card_congr ((H.equivMapOfInjective Ψ.toMonoidHom Ψ.injective).toEquiv.subtypeEquiv fun φ => ?_)).symm
    rw [mem_stabilizer_iff, mem_stabilizer_iff]
    exact ⟨fun h => (hΨ φ.1 p).symm.trans (congrArg pt h), fun h => pt.injective ((hΨ φ.1 p).trans h)⟩
  have hβq : ∀ p, (β (pt p)).1 = MeroFun.ordAt (π p) := fun p => funext fun f => by
    by_cases hf : f = 0
    · rw [hf, MeroFun.ordAt_zero]; exact (β (pt p)).2.2.1
    · have h3 := hβv (pt p) f hf
      have h4 : (pt p).1 (Θ f) = _ := (congrFun (hpt p) _).trans (hΘ p f hf)
      rw [hst] at h3
      exact mul_left_cancel₀ (Nat.cast_ne_zero.2 Nat.card_pos.ne') (h3.symm.trans h4)
  have horb : ∀ p p', pt p ∈ orbit (H.map Ψ.toMonoidHom) (pt p') ↔ p ∈ orbit H p' := fun p p' => by
    constructor
    · rintro ⟨⟨_, φ, hφ, rfl⟩, h⟩
      exact ⟨⟨φ, hφ⟩, pt.injective ((hΨ φ p').trans h)⟩
    · rintro ⟨φ, rfl⟩
      exact ⟨⟨_, φ.1, φ.2, rfl⟩, (hΨ φ.1 p').symm⟩
  let pt' : Y.X → curvePoints ℂ (MeroFun Y.X) := fun q => ⟨MeroFun.ordAt q, by
    obtain ⟨p, rfl⟩ := hs q
    rw [← hβq]; exact (β (pt p)).2⟩
  have hpt' : ∀ p, pt' (π p) = β (pt p) := fun p => Subtype.ext (hβq p).symm
  have hbij : Function.Bijective pt' := by
    constructor
    · intro q q' h
      obtain ⟨p, rfl⟩ := hs q
      obtain ⟨p', rfl⟩ := hs q'
      rw [hpt', hpt', hβo, horb] at h
      exact (hπ p p').2 h
    · intro μ
      obtain ⟨ν, rfl⟩ := hβ μ
      obtain ⟨p, rfl⟩ := pt.surjective ν
      exact ⟨_, hpt' p⟩
  refine ⟨(Finsupp.domCongr (Equiv.ofBijective pt' hbij)).symm W, (isCanonical_iff (pt := Equiv.ofBijective pt' hbij) fun _ => rfl).2 ?_⟩
  rwa [AddEquiv.apply_symm_apply]

end RiemannSurfaceQuotient
