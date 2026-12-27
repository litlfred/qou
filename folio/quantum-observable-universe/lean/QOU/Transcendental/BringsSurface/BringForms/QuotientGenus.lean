/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.PsiOfCycleType
import QOU.Transcendental.BringsSurface.BringForms.Representation
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.RiemannHurwitzQuotient

set_option autoImplicit false

/-!
# The genus of every quotient of Bring's curve

Let `X` be a Riemann surface of Bring's curve and `G` a subgroup of `S₅`, acting by permutations of the coordinates. The quotient
`Y = X / G` is a compact Riemann surface, and `|G| g(Y) = ∑ ψ(π)`, where `π` runs over `G` and `ψ(π) = sgn(π) (#fixed symbols - 1)` is the
character of the holomorphic differentials.

**Why.** A permutation `π ≠ 1` has `2 - 2 ψ(π)` fixed points on the curve. Put this in the formula of Riemann and Hurwitz.

Every subgroup is conjugate to exactly one of 19 subgroups (`SubgroupsS5.existsUnique_conj_rep`), so the formula gives the genus of every
quotient: `quotientGenus`.

Cited result: chevalley-weil1934 (the dimension of the invariant differentials)

Archimedean step: T3 `bring_quotient_genus`
-/

open MulAction Equiv QOU.BringsSurface.ChevalleyWeilS5

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace RiemannSurfaceField

theorem bring_quotient_genus (X : CompactRiemannSurface) (hX : IsCurve X bringEqs) :
    ∃ (F : X.X → X.X → Fin 5 → ℂ) (Φ : Perm (Fin 5) ≃* biholo X.X), IsEmbedding F ∧
      (∀ π p, ∃ c : ℂ, c ≠ 0 ∧ ∀ i, F (Φ π • p) (Φ π • p) (π i) = c * F p p i) ∧
      ∀ (G : Subgroup (Perm (Fin 5))) [Fintype G], ∃ (Y : CompactRiemannSurface) (q : X.X → Y.X),
        MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q ∧ Function.Surjective q ∧ (∀ p p', q p = q p' ↔ ∃ π ∈ G, Φ π • p' = p) ∧
        (Nat.card G : ℤ) * QOU.BringsSurface.ReyesCaroccaCorrected.genus Y = ∑ π : G, psi π ∧
        ∀ (i : Fin 19) (x : Perm (Fin 5)), (∀ σ, σ ∈ SubgroupsS5.rep i ↔ x * σ * x⁻¹ ∈ G) →
          QOU.BringsSurface.ReyesCaroccaCorrected.genus Y = quotientGenus i := by
  have hg : QOU.BringsSurface.ReyesCaroccaCorrected.genus X = 4 := by
    obtain ⟨-, -, -, -, -, -, h, -⟩ := bring_forms_representation X hX
    exact h
  obtain ⟨F, Φ, _, hF, -, hΦ, -, hfix, -⟩ := bring_fixed_points X hX
  refine ⟨F, Φ, hF, hΦ, fun G _ => ?_⟩
  let e : G ≃* G.map Φ.toMonoidHom := G.equivMapOfInjective Φ.toMonoidHom Φ.injective
  have he : ∀ (π : G) (p : X.X), e π • p = Φ π • p := fun _ _ => rfl
  haveI : Finite (G.map Φ.toMonoidHom) := Finite.of_equiv G e.toEquiv
  obtain ⟨Y, q, T, h1, h2, h3, h4, h5⟩ := RiemannSurfaceQuotient.riemann_hurwitz_quotient X (G.map Φ.toMonoidHom)
  refine ⟨Y, q, h1, h2, fun p p' => (h3 p p').trans ?_, ?_⟩
  · constructor
    · rintro ⟨h, rfl⟩
      obtain ⟨π, rfl⟩ := e.surjective h
      exact ⟨π, π.2, rfl⟩
    · rintro ⟨π, hπ, rfl⟩
      exact ⟨e ⟨π, hπ⟩, rfl⟩
  -- a permutation `π ≠ 1` has `2 - 2 ψ(π)` fixed points
  have hf : ∀ π : Perm (Fin 5), π ≠ 1 → (fixedBy X.X (Φ π)).Finite ∧ ((fixedBy X.X (Φ π)).ncard : ℤ) = 2 - 2 * psi π := fun π hπ => by
    obtain ⟨a0, a1, a2, a3, a4, a5, a6⟩ := psi_of_cycleType π
    have key := hfix π
    rcases cycleType_cases π with h | h | h | h | h | h | h
    · exact absurd (a0 h).1 hπ
    · obtain ⟨-, b1, b2, -⟩ := key ({2}, 10, 6, 2, 1) (by simp) h
      exact ⟨b1, by rw [b2, a1 h]; norm_num⟩
    · obtain ⟨-, b1, b2, -⟩ := key ({2, 2}, 15, 2, 4, 2) (by simp) h
      exact ⟨b1, by rw [b2, a3 h]; norm_num⟩
    · obtain ⟨-, b1, b2, -⟩ := key ({3}, 20, 0, 0, 2) (by simp) h
      exact ⟨b1, by rw [b2, a2 h]; norm_num⟩
    · obtain ⟨-, b1, b2, -⟩ := key ({3, 2}, 20, 0, 0, 1) (by simp) h
      exact ⟨b1, by rw [b2, a5 h]; norm_num⟩
    · obtain ⟨-, b1, b2, -⟩ := key ({4}, 30, 2, 4, 1) (by simp) h
      exact ⟨b1, by rw [b2, a4 h]; norm_num⟩
    · obtain ⟨-, b1, b2, -⟩ := key ({5}, 24, 4, 5, 0) (by simp) h
      exact ⟨b1, by rw [b2, a6 h]; norm_num⟩
  -- count the pairs of a permutation and a point that it fixes, in two ways
  have hst : ∀ p : X.X, Nat.card (stabilizer (G.map Φ.toMonoidHom) p) = Nat.card {π : G // Φ π • p = p} := fun p : X.X =>
    (Nat.card_congr (e.toEquiv.subtypeEquiv (p := fun π : G => Φ π • p = p)
      (q := fun h => h ∈ stabilizer (G.map Φ.toMonoidHom) p) fun π => by
      change _ ↔ e π ∈ stabilizer (G.map Φ.toMonoidHom) p
      rw [mem_stabilizer_iff, he])).symm
  have hcount : ∑ p ∈ T, Nat.card {π : G // Φ π • p = p} = ∑ π : G, Nat.card {p : T // Φ π • p.1 = p.1} := by
    rw [← Finset.sum_coe_sort T, ← Nat.card_sigma, ← Nat.card_sigma]
    exact Nat.card_congr
      { toFun := fun x => ⟨x.2.1, x.1, x.2.2⟩
        invFun := fun x => ⟨x.2.1, x.1, x.2.2⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
  have hc : ∀ π : G, (Nat.card {p : T // Φ π • p.1 = p.1} : ℤ) = 2 - 2 * psi π + if π = 1 then (T.card + 6 : ℤ) else 0 := fun π => by
    split_ifs with h
    · subst h
      have h6 : Nat.card {p : T // Φ (1 : G) • p.1 = p.1} = T.card := by
        rw [Nat.card_congr (Equiv.subtypeUnivEquiv fun p : T => by rw [OneMemClass.coe_one, map_one, one_smul])]
        simp
      have h7 : psi ((1 : G) : Perm (Fin 5)) = 4 := ((psi_of_cycleType _).1 (by simp)).2
      rw [h6, h7]; ring
    · have hπ : (π : Perm (Fin 5)) ≠ 1 := fun h0 => h (Subtype.ext h0)
      rw [add_zero, ← (hf π hπ).2, ← Nat.card_coe_set_eq]
      refine congrArg _ (Nat.card_congr
        { toFun := fun p => ⟨p.1.1, p.2⟩
          invFun := fun p => ⟨⟨p.1, ?_⟩, p.2⟩
          left_inv := fun _ => rfl
          right_inv := fun _ => rfl })
      by_contra hp
      have h6 : e π ∈ stabilizer (G.map Φ.toMonoidHom) p.1 := p.2
      rw [h4 _ hp, Subgroup.mem_bot] at h6
      exact h ((map_eq_one_iff e e.injective).1 h6)
  have hsum : (∑ p ∈ T, (Nat.card (stabilizer (G.map Φ.toMonoidHom) p) - 1 : ℕ) : ℤ) = ∑ π : G, (2 - 2 * psi π) + 6 := by
    have h6 : ∀ p ∈ T, ((Nat.card (stabilizer (G.map Φ.toMonoidHom) p) - 1 : ℕ) : ℤ) = (Nat.card {π : G // Φ π • p = p} : ℤ) - 1 :=
      fun p _ => by rw [Nat.cast_sub Nat.card_pos, hst, Nat.cast_one]
    have h7 := congrArg (Nat.cast : ℕ → ℤ) hcount
    rw [Nat.cast_sum, Nat.cast_sum, Finset.sum_congr rfl fun π _ => hc π, Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ] at h7
    rw [Finset.sum_congr rfl h6, Finset.sum_sub_distrib, h7, if_pos (Finset.mem_univ _), Finset.sum_const, nsmul_eq_mul, mul_one]
    ring
  have h8 : Nat.card (G.map Φ.toMonoidHom) = Nat.card G := (Nat.card_congr e.toEquiv).symm
  rw [Nat.cast_sum, hsum, h8, hg, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    ← Nat.card_eq_fintype_card] at h5
  push_cast at h5
  have h9 : (Nat.card G : ℤ) * QOU.BringsSurface.ReyesCaroccaCorrected.genus Y = ∑ π : G, psi π := by linarith
  refine ⟨h9, fun i x h => ?_⟩
  rw [(sum_psi G h).1] at h9
  exact_mod_cast mul_left_cancel₀ (Nat.cast_ne_zero.2 (Nat.card_pos (α := G)).ne') h9

end RiemannSurfaceField
