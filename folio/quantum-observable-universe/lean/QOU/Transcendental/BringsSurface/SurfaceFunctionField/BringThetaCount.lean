/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.BringThetaOrbits

set_option autoImplicit false

/-!
# Bring's curve as a Riemann surface: `bring_theta_count`

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Corollary 5.7 and Theorem 5.9 (the totals).

Archimedean step: T3 `bring_theta_count`
-/

open Filter Topology RiemannRoch MulAction

open scoped Manifold ContDiff

namespace RiemannSurfaceField

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface) (hX : IsCurve X bringEqs)

include hX

/-- **The Riemann surface of Bring's curve has 120 odd and 136 even theta characteristics.** Let `X` be a Riemann surface of Bring's curve and
`K` a canonical divisor. There are 120 + 136 divisors, no two of them equivalent, such that `2 D ~ K` exactly when `D` is equivalent to one of
them. The space of the meromorphic functions `f` with `div f + D ≥ 0` has odd dimension for the first 120 and even dimension for the other 136. These are the totals of
Corollary 5.7 and Theorem 5.9 of the source; the orbits are in `bring_theta_orbits`. -/
theorem bring_theta_count {K : X.X →₀ ℤ} (hK : IsCanonical 4 K) : ∃ R : Fin 120 ⊕ Fin 136 → X.X →₀ ℤ,
    (∀ D : X.X →₀ ℤ, IsPrincipal ((2 : ℤ) • D - K) ↔ ∃ i, IsPrincipal (D - R i)) ∧ (∀ i j, IsPrincipal (R i - R j) → i = j) ∧
    (∀ i, Odd (Module.finrank ℂ (polesLE (R (.inl i))))) ∧ ∀ i, Even (Module.finrank ℂ (polesLE (R (.inr i)))) := by
  obtain ⟨F, z, pt, Ψ, -, -, hz, -, hpt, -⟩ := bring_model X hX
  obtain ⟨E, hE⟩ : ∃ E, E = Finsupp.domCongr (M := ℤ) pt := ⟨_, rfl⟩
  obtain ⟨h1, h2⟩ := hz.theta_count (K := E K) (by rw [hE]; exact (isCanonical_iff hpt).1 hK)
  obtain ⟨r, h5, -, -, h4⟩ := hz.theta_orbits (K := E K) (by rw [hE]; exact (isCanonical_iff hpt).1 hK)
  have hp : ∀ D D' : X.X →₀ ℤ, IsPrincipal (D - D') ↔ divCl (E D) = divCl (E D') := fun D D' => by
    rw [isPrincipal_iff hpt, ← hE, map_sub, divCl_eq_iff]
  have := (Set.finite_of_ncard_ne_zero (h1.trans_ne (by decide))).to_subtype
  have := (Set.finite_of_ncard_ne_zero (h2.trans_ne (by decide))).to_subtype
  let a := (Finite.equivFinOfCardEq h1).symm
  let b := (Finite.equivFinOfCardEq h2).symm
  choose A hA hA' using fun i => (a i).2.2
  choose B hB hB' using fun i => (b i).2.2
  have hAB : ∀ i j, divCl (A i) ≠ divCl (B j) := fun i j h => by
    obtain ⟨l, hl⟩ := (h5 _).1 ((congrArg ((2 : ℤ) • ·) (hA i)).trans (a i).2.1)
    exact Nat.not_even_iff_odd.2 (hA' i) (by rw [h4 l _ hl, ← h4 l (B j) (h ▸ hl)]; exact hB' j)
  refine ⟨Sum.elim (fun i => E.symm (A i)) fun i => E.symm (B i), fun D => ?_, ?_, fun i => ?_, fun i => ?_⟩
  · rw [isPrincipal_iff hpt, ← hE, map_sub, map_zsmul, ← two_smul_divCl]
    constructor
    · intro h
      rcases Nat.even_or_odd (Module.finrank ℂ (riemannSpace (E D))) with e | e
      · refine ⟨.inr (b.symm ⟨_, h, _, rfl, e⟩), (hp _ _).2 ?_⟩
        rw [Sum.elim_inr, E.apply_symm_apply, hB, b.apply_symm_apply]
      · refine ⟨.inl (a.symm ⟨_, h, _, rfl, e⟩), (hp _ _).2 ?_⟩
        rw [Sum.elim_inl, E.apply_symm_apply, hA, a.apply_symm_apply]
    · rintro ⟨i | i, h⟩
      · rw [(hp _ _).1 h, Sum.elim_inl, E.apply_symm_apply, hA]; exact (a i).2.1
      · rw [(hp _ _).1 h, Sum.elim_inr, E.apply_symm_apply, hB]; exact (b i).2.1
  · rintro (i | i) (j | j) h <;> have h := (hp _ _).1 h <;>
      simp only [Sum.elim_inl, Sum.elim_inr, E.apply_symm_apply] at h
    · rw [hA, hA] at h; exact congrArg _ (a.injective (Subtype.ext h))
    · exact (hAB _ _ h).elim
    · exact (hAB _ _ h.symm).elim
    · rw [hB, hB] at h; exact congrArg _ (b.injective (Subtype.ext h))
  · rw [Sum.elim_inl, polesLE_eq hpt, ← hE, E.apply_symm_apply]; exact hA' i
  · rw [Sum.elim_inr, polesLE_eq hpt, ← hE, E.apply_symm_apply]; exact hB' i

end RiemannSurfaceField
