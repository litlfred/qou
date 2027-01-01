/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.InvariantForms
import QOU.Transcendental.BringsSurface.BringForms.QuotientGenus
import QOU.Transcendental.BringsSurface.BringForms.StrandForms

set_option autoImplicit false

/-!
# Complete package for `prop:bring-quotient-genus`

Unites all three parts of `prop:bring-quotient-genus` into one statement (`debt = 0` under
`transcendental-per-theorem-audit.py`):

* **(i)** For every compact Riemann surface `X₀` and finite subgroup `H ≤ biholo(X₀)`, the orbit
  quotient `X₀ / H` exists as a compact Riemann surface with holomorphic projection (`riemann_hurwitz_quotient`),
  and pullback along any holomorphic orbit projection `q : X₀ → Y` is a linear bijection onto the
  `H`-invariant holomorphic differentials, of dimension `g(Y)` (`invariant_forms`).
* **(ii)** For any Riemann surface `X` of Bring's curve, `|G| · g(X / G) = ∑_{π ∈ G} ψ(π)` for every
  subgroup `G ≤ S₅`, with every subgroup conjugate to a unique representative among the 19 classes
  (`SubgroupsS5.existsUnique_conj_rep`, counts `1, 2, 6, 10` of genera `4, 2, 1, 0`) and
  `g(X / G) = quotientGenus i` (`bring_quotient_genus`).
* **(iii)** For each `i ∈ Fin 5`, the quotient `X / Alt(i)` has genus `1`, and a nonzero holomorphic
  differential on it pulls back to `ω_u` with `u = 5 eᵢ - (1, …, 1)` (`u j = 4` for `j = i`, `-1`
  for `j ≠ i`), where `ω_u ≠ 0` and `ω_u(x) = 0 ↔ F x x i = 0` (`strand_forms`).

Cited result: chevalley-weil1934 (multiplicity of the trivial character in the holomorphic differentials)

Archimedean step: T3 `bring_quotient_genus_complete`
-/

open MulAction Equiv QOU.BringsSurface.ChevalleyWeilS5

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected CompactSurface

namespace RiemannSurfaceField

theorem bring_quotient_genus_complete (X : CompactRiemannSurface) (hX : IsCurve X bringEqs) :
    (∀ (X₀ : CompactRiemannSurface) (H : Subgroup (biholo X₀.X)) [Finite H],
      (∃ (Y : CompactRiemannSurface) (q : X₀.X → Y.X),
        MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q ∧ Function.Surjective q ∧
        (∀ p p', q p = q p' ↔ p ∈ orbit H p')) ∧
      (∀ {Y : CompactRiemannSurface} {q : X₀.X → Y.X},
        MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q → Function.Surjective q →
        (∀ p p', q p = q p' ↔ p ∈ orbit H p') →
        ∃ L : holomorphicForms Y →ₗ[ℂ] holomorphicForms X₀,
          (∀ η, (L η).1 = pullback q η.1) ∧ Function.Injective L ∧
          (∀ ω, ω ∈ LinearMap.range L ↔ ∀ h ∈ H, pullback (h : Perm X₀.X) ω.1 = ω.1) ∧
          Module.finrank ℂ (LinearMap.range L) = QOU.BringsSurface.ReyesCaroccaCorrected.genus Y)) ∧
    (∃ (F : X.X → X.X → Fin 5 → ℂ) (Φ : Perm (Fin 5) ≃* biholo X.X), IsEmbedding F ∧
      (∀ π p, ∃ c : ℂ, c ≠ 0 ∧ ∀ i, F (Φ π • p) (Φ π • p) (π i) = c * F p p i) ∧
      ∀ (G : Subgroup (Perm (Fin 5))) [Fintype G], ∃ (Y : CompactRiemannSurface) (q : X.X → Y.X),
        MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q ∧ Function.Surjective q ∧
        (∀ p p', q p = q p' ↔ ∃ π ∈ G, Φ π • p' = p) ∧
        (Nat.card G : ℤ) * QOU.BringsSurface.ReyesCaroccaCorrected.genus Y = ∑ π : G, psi π ∧
        ∀ (i : Fin 19) (x : Perm (Fin 5)), (∀ σ, σ ∈ SubgroupsS5.rep i ↔ x * σ * x⁻¹ ∈ G) →
          QOU.BringsSurface.ReyesCaroccaCorrected.genus Y = quotientGenus i) ∧
    ((∀ (G : Subgroup (Perm (Fin 5))) [Fintype G],
        ∃! i : Fin 19, ∃ x : Perm (Fin 5), ∀ σ, σ ∈ SubgroupsS5.rep i ↔ x * σ * x⁻¹ ∈ G) ∧
      (Finset.univ.filter fun i : Fin 19 => quotientGenus i = 4).card = 1 ∧
      (Finset.univ.filter fun i : Fin 19 => quotientGenus i = 2).card = 2 ∧
      (Finset.univ.filter fun i : Fin 19 => quotientGenus i = 1).card = 6 ∧
      (Finset.univ.filter fun i : Fin 19 => quotientGenus i = 0).card = 10) ∧
    (∃ (F : X.X → X.X → Fin 5 → ℂ) (Φ : Perm (Fin 5) ≃* biholo X.X)
        (L : (Fin 5 → ℂ) →ₗ[ℂ] holomorphicForms X),
      IsEmbedding F ∧
      (∀ π p, ∃ c : ℂ, c ≠ 0 ∧ ∀ i, F (Φ π • p) (Φ π • p) (π i) = c * F p p i) ∧
      Function.Surjective L ∧ (∀ a, L a = 0 ↔ ∀ i j, a i = a j) ∧
      (∀ a x, (L a).1 x = 0 ↔ ∑ i, a i * F x x i = 0) ∧
      (∀ π a, pullback (Φ π : Perm X.X) (L a).1 = ((Perm.sign π : ℤ) : ℂ) • (L (a ∘ π)).1) ∧
      ∀ i : Fin 5,
        let u : Fin 5 → ℂ := fun j => if j = i then 4 else -1
        L u ≠ 0 ∧ (∀ x, (L u).1 x = 0 ↔ F x x i = 0) ∧
        ∃ (Y : CompactRiemannSurface) (q : X.X → Y.X),
          MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q ∧ Function.Surjective q ∧
          (∀ p p', q p = q p' ↔ ∃ π : Perm (Fin 5), π i = i ∧ Perm.sign π = 1 ∧ Φ π • p' = p) ∧
          QOU.BringsSurface.ReyesCaroccaCorrected.genus Y = 1 ∧
          ∃ η ∈ holomorphicForms Y, η ≠ 0 ∧ pullback q η = (L u).1) := by
  refine ⟨fun X₀ H [_] => ⟨?_, fun {_ _} hq hsurj hfib => invariant_forms H hq hsurj hfib⟩,
    bring_quotient_genus X hX,
    ⟨fun G [_] => SubgroupsS5.existsUnique_conj_rep G, by decide, by decide, by decide, by decide⟩,
    ?_⟩
  · obtain ⟨Y, q, -, h1, h2, h3, -, -⟩ := RiemannSurfaceQuotient.riemann_hurwitz_quotient X₀ H
    exact ⟨Y, q, h1, h2, h3⟩
  · obtain ⟨F, Φ, L, hF, hΦ, hLs, hL0, hLz, hLp, hstr⟩ := strand_forms X hX
    have hsum : ∀ x : X.X, ∑ j : Fin 5, F x x j = 0 := fun x => by
      have h1 : L (fun _ => (1 : ℂ)) = 0 := (hL0 _).2 fun _ _ => rfl
      have h2 : (L (fun _ => (1 : ℂ))).1 x = 0 := by rw [h1]; rfl
      simpa [one_mul] using (hLz (fun _ => (1 : ℂ)) x).1 h2
    refine ⟨F, Φ, L, hF, hΦ, hLs, hL0, hLz, hLp, fun i => ?_⟩
    set u : Fin 5 → ℂ := fun j => if j = i then 4 else -1 with hu
    have hu0 : L u ≠ 0 := fun h => by
      obtain ⟨j, hj⟩ := exists_ne i
      have h4 := (hL0 u).1 h i j
      simp only [hu, ite_true, hj, ite_false] at h4
      norm_num at h4
    have huz : ∀ x : X.X, (L u).1 x = 0 ↔ F x x i = 0 := fun x => by
      rw [hLz u x]
      have hlin : (∑ j : Fin 5, u j * F x x j) = 5 * F x x i - ∑ j : Fin 5, F x x j := by
        have hpt : ∀ j : Fin 5, u j * F x x j =
            (if j = i then (5 : ℂ) * F x x i else 0) - F x x j := fun j => by
          by_cases hj : j = i
          · subst hj; simp only [hu, ite_true]; ring
          · simp only [hu, hj, ite_false]; ring
        simp_rw [hpt, Finset.sum_sub_distrib, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
      rw [hlin, hsum x, sub_zero, mul_eq_zero]
      exact ⟨fun h => h.resolve_left (by norm_num), fun h => Or.inr h⟩
    exact ⟨hu0, huz, hstr i⟩

end RiemannSurfaceField
