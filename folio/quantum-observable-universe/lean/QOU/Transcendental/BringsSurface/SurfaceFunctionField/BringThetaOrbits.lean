/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.BringTheta
import QOU.MathlibExt.RiemannHurwitz.BringThetaOrbits

set_option autoImplicit false

/-!
# Bring's curve as a Riemann surface: `bring_theta_orbits`

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Corollary 5.7 and Theorem 5.9.

Archimedean step: T3 `bring_theta_orbits`
-/

open Filter Topology RiemannRoch MulAction

open scoped Manifold ContDiff

namespace RiemannSurfaceField

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface) (hX : IsCurve X bringEqs)

include hX

/-- **The orbits of the theta characteristics on the Riemann surface of Bring's curve.** Let `X` be a Riemann surface of Bring's curve and `K` a
canonical divisor. (`IsCanonical` states the Riemann-Roch equation, which determines the class; `bring_unique_theta` shows that one exists.)
The group of biholomorphic maps has order 120. There are fourteen divisors `R i` with the following properties.

* A divisor `D` has `2 D ~ K` exactly when `D ~ φ (R i)` for some `i` and some biholomorphic map `φ`.
* The classes of the divisors `R i` are in different orbits.
* The orbit of the class of `R i` has size 1, 5, 5, 5, 10, 10, 10, 30, 30, 30 for the first ten, and 20, 20, 20, 60 for the last four. The size
  is the index of the group of the maps `φ` with `φ (R i) ~ R i`.
* If `D ~ φ (R i)` then the space of the meromorphic functions `f` with `div f + D ≥ 0` has dimension 0 for the first ten, and 1 for
  the last four. So the first ten orbits are the 136 even theta characteristics and the last four are the 120 odd ones.

Cited result: s40879-023-00706-0#corollary:5.7

Cited result: s40879-023-00706-0#theorem:5.9 -/
theorem bring_theta_orbits {K : X.X →₀ ℤ} (hK : IsCanonical 4 K) : Nat.card (biholo X.X) = 120 ∧ ∃ R : Fin 14 → X.X →₀ ℤ,
    (∀ D : X.X →₀ ℤ, IsPrincipal ((2 : ℤ) • D - K) ↔ ∃ i, ∃ φ : biholo X.X, IsPrincipal (D - (R i).mapDomain (φ • ·))) ∧
    (∀ i j, ∀ φ : biholo X.X, IsPrincipal (R i - (R j).mapDomain (φ • ·)) → i = j) ∧
    (∀ i, (![1, 5, 5, 5, 10, 10, 10, 30, 30, 30, 20, 20, 20, 60] : Fin 14 → ℕ) i *
      {φ : biholo X.X | IsPrincipal ((R i).mapDomain (φ • ·) - R i)}.ncard = 120) ∧
    ∀ i, ∀ φ : biholo X.X, ∀ D : X.X →₀ ℤ, IsPrincipal (D - (R i).mapDomain (φ • ·)) →
      Module.finrank ℂ (polesLE D) = if i.1 < 10 then 0 else 1 := by
  obtain ⟨F, z, pt, Ψ, -, -, hz, -, hpt, h⟩ := bring_model X hX
  obtain ⟨E, hE⟩ : ∃ E, E = Finsupp.domCongr (M := ℤ) pt := ⟨_, rfl⟩
  have hm : ∀ (φ : biholo X.X) (D : X.X →₀ ℤ), E (D.mapDomain (φ • ·)) = move (Ψ φ) (E D) := fun φ D => by
    rw [hE]
    change Finsupp.equivMapDomain pt _ = Finsupp.mapDomain _ (Finsupp.equivMapDomain pt D)
    rw [Finsupp.equivMapDomain_eq_mapDomain, Finsupp.equivMapDomain_eq_mapDomain, ← Finsupp.mapDomain_comp, ← Finsupp.mapDomain_comp]
    exact congrArg (Finsupp.mapDomain · D) (funext fun p => h φ p)
  obtain ⟨r, h1, h2, h3, h4⟩ := hz.theta_orbits (K := E K) (by rw [hE]; exact (isCanonical_iff hpt).1 hK)
  have hA : Nat.card (MeroFun X.X ≃ₐ[ℂ] MeroFun X.X) = 120 := hz.orbits_and_quotients.1.1
  choose r' hr' using fun i => QuotientAddGroup.mk_surjective (r i)
  have hp : ∀ D D' : X.X →₀ ℤ, IsPrincipal (D - D') ↔ divCl (E D) = divCl (E D') := fun D D' => by
    rw [isPrincipal_iff hpt, ← hE, map_sub, divCl_eq_iff]
  have hR : ∀ i, divCl (E (E.symm (r' i))) = r i := fun i => by rw [E.apply_symm_apply]; exact hr' i
  have hmR : ∀ i (φ : biholo X.X), divCl (E ((E.symm (r' i)).mapDomain (φ • ·))) = Ψ φ • r i := fun i φ => by
    rw [hm, ← hR i]; rfl
  refine ⟨by rw [Nat.card_congr Ψ.toEquiv, hA], fun i => E.symm (r' i), fun D => ?_, fun i j φ hij => ?_, fun i => ?_, fun i φ D hD => ?_⟩
  · rw [isPrincipal_iff hpt, ← hE, map_sub, map_zsmul, ← two_smul_divCl, h1]
    constructor
    · rintro ⟨i, σ, hσ⟩
      exact ⟨i, Ψ.symm σ, (hp _ _).2 (by rw [hmR, Ψ.apply_symm_apply]; exact hσ.symm)⟩
    · rintro ⟨i, φ, hφ⟩
      exact ⟨i, Ψ φ, ((hp _ _).1 hφ |>.trans (hmR i φ)).symm⟩
  · have := (hp _ _).1 hij
    rw [hR, hmR] at this
    exact h2 i j ⟨Ψ φ, this.symm⟩
  · have e : {φ : biholo X.X | IsPrincipal ((E.symm (r' i)).mapDomain (φ • ·) - E.symm (r' i))} =
        Ψ ⁻¹' (stabilizer (MeroFun X.X ≃ₐ[ℂ] MeroFun X.X) (r i) : Set (MeroFun X.X ≃ₐ[ℂ] MeroFun X.X)) := by
      ext φ
      rw [Set.mem_setOf_eq, hp, hR, hmR]; rfl
    rw [e, ← h3, ← index_stabilizer, Set.ncard_preimage_of_injective_subset_range Ψ.injective (by
      rw [Ψ.surjective.range_eq]; exact Set.subset_univ _), ← hA]
    exact (stabilizer (MeroFun X.X ≃ₐ[ℂ] MeroFun X.X) (r i)).index_mul_card
  · rw [polesLE_eq hpt, ← hE]
    exact h4 i _ ⟨Ψ φ, ((hp _ _).1 hD |>.trans (hmR i φ)).symm⟩

end RiemannSurfaceField
