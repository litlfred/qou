/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.BringUniqueTheta
import QOU.MathlibExt.RiemannHurwitz.BringOrbitsAndQuotients
import MathlibExt.NormalizerQuotient
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.ExistsQuotientSurface

set_option autoImplicit false

/-!
# Bring's curve as a Riemann surface: `bring_fixed_points`

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §§2–5.

Archimedean step: T3 `bring_fixed_points`
-/

open Filter Topology RiemannRoch MvPolynomial MulAction BringWeierstrassPoints Equiv EquivariantBijection

open scoped Manifold ContDiff

namespace RiemannSurfaceField

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface) (hX : IsCurve X bringEqs)

include hX

/-- **Fixed points and quotients of the biholomorphic maps of Bring's curve.** Let `X` be a given Riemann surface of Bring's curve.
The biholomorphic maps are the permutations `π` of the coordinates of `ℙ⁴`.

| type of `π`  | class size | `N(⟨π⟩) / ⟨π⟩` | fixed points                  | genus of the quotient |
|:-------------|-----------:|:---------------|:------------------------------|----------------------:|
| (12)         |         10 | S₃             | 6, with stabiliser of order 2 |                     1 |
| (123)        |         20 | V₄             | 0                             |                     2 |
| (12)(34)     |         15 | V₄             | 2, with stabiliser of order 4 |                     2 |
| (1234)       |         30 | C₂             | 2, with stabiliser of order 4 |                     1 |
| (123)(45)    |         20 | C₂             | 0                             |                     1 |
| (12345)      |         24 | C₄             | 4, with stabiliser of order 5 |                     0 |

The points with a stabiliser of order 2, 4 and 5 are the midpoints of the edges, the vertices and the centres of the faces of the
tessellation. The quotient is a compact Riemann surface `Y` with a holomorphic projection `q`, whose fibres are the orbits of `π`. The
meromorphic functions on `Y` are the ones on `X` that `π` leaves invariant, and the genus is that of `Y`: the formula of Riemann and Roch
holds on `Y` with the given number.

Cited result: s40879-023-00706-0#proposition:4.1 (the table of the source has the genus 0 for the type (123)(45). This is a misprint: the
genus is 1, and in Section 4.2 of the source this quotient is an elliptic curve) -/
theorem bring_fixed_points : ∃ (F : X.X → X.X → Fin 5 → ℂ) (Φ : Perm (Fin 5) ≃* biholo X.X)
    (Ψ : biholo X.X ≃* (MeroFun X.X ≃ₐ[ℂ] MeroFun X.X)), IsEmbedding F ∧
    (∀ v : Fin 5 → ℂ, v ≠ 0 → ((∀ P ∈ bringEqs, eval v P = 0) ↔ ∃ x, ∃ c : ℂ, c ≠ 0 ∧ v = c • F x x)) ∧
    (∀ π p, ∃ c : ℂ, c ≠ 0 ∧ ∀ i, F (Φ π • p) (Φ π • p) (π i) = c * F p p i) ∧
    (∀ φ p f, MeroFun.ordAt (φ • p) (Ψ φ f) = MeroFun.ordAt p f) ∧
    (∀ π, ∀ r ∈ ([({2}, 10, 6, 2, 1), ({3}, 20, 0, 0, 2), ({2, 2}, 15, 2, 4, 2), ({4}, 30, 2, 4, 1), ({3, 2}, 20, 0, 0, 1),
        ({5}, 24, 4, 5, 0)] : List (Multiset ℕ × ℕ × ℕ × ℕ × ℕ)), π.cycleType = r.1 →
      {φ | IsConj (Φ π) φ}.ncard = r.2.1 ∧
      (fixedBy X.X (Φ π)).Finite ∧ (fixedBy X.X (Φ π)).ncard = r.2.2.1 ∧
      (∀ p : X.X, Φ π • p = p → Nat.card (stabilizer (biholo X.X) p) = r.2.2.2.1) ∧
      IsQuotientGenus ℂ (Subgroup.zpowers (Ψ (Φ π))) 4 r.2.2.2.2 ∧
      ∃ (Y : CompactRiemannSurface) (q : X.X → Y.X) (Θ : MeroFun Y.X →ₐ[ℂ] MeroFun X.X), MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q ∧
        Function.Surjective q ∧ (∀ p p', q p = q p' ↔ p ∈ orbit (Subgroup.zpowers (Φ π)) p') ∧
        (∀ f, f ∈ Set.range Θ ↔ Ψ (Φ π) f = f) ∧
        (∀ p f, f ≠ 0 → MeroFun.ordAt p (Θ f) = Nat.card (stabilizer (Subgroup.zpowers (Φ π)) p) * MeroFun.ordAt (q p) f) ∧
        ∃ W : Y.X →₀ ℤ, IsCanonical r.2.2.2.2 W) ∧
    ∀ π,
      (π.cycleType = {2} → Nonempty (NormalizerQuotient.Quot (Φ π) ≃* Perm (Fin 3))) ∧
      (π.cycleType = {3} → Nonempty (NormalizerQuotient.Quot (Φ π) ≃* Multiplicative (ZMod 2 × ZMod 2))) ∧
      (π.cycleType = {2, 2} → Nonempty (NormalizerQuotient.Quot (Φ π) ≃* Multiplicative (ZMod 2 × ZMod 2))) ∧
      (π.cycleType = {4} → Nonempty (NormalizerQuotient.Quot (Φ π) ≃* Multiplicative (ZMod 2))) ∧
      (π.cycleType = {3, 2} → Nonempty (NormalizerQuotient.Quot (Φ π) ≃* Multiplicative (ZMod 2))) ∧
      (π.cycleType = {5} → Nonempty (NormalizerQuotient.Quot (Φ π) ≃* Multiplicative (ZMod 4))) := by
  obtain ⟨F, z, pt, Ψ, hF, hI, hz, hv, hpt, h⟩ := bring_model X hX
  obtain ⟨φ, h1, h2⟩ := hz.fixed_points_and_quotients
  have hF0 : ∀ p, F p p ≠ 0 := fun p e => by
    obtain ⟨-, j, hj, -⟩ := hF.immersion p
    exact hj (congrFun e j)
  have hz0 : ∀ i, z i ≠ 0 := fun i h0 => by
    obtain ⟨j, hj⟩ : ∃ j : Fin 5, i ≠ j := (by decide : ∀ i : Fin 5, ∃ j, i ≠ j) i
    exact Hyperelliptic.IsBring.transcendental hz (by norm_num) (by norm_num) hj (by
      rw [h0, zero_div]; exact isAlgebraic_zero)
  have hord : ∀ (φ : biholo X.X) p f, MeroFun.ordAt (φ • p) (Ψ φ f) = MeroFun.ordAt p f := fun φ p f => by
    rw [← hpt, ← hpt, h, RiemannRoch.smul_apply, AlgEquiv.symm_apply_apply]
  have hsurf : ∀ (H : Subgroup (biholo X.X)) [Finite H] {g' : ℕ}, IsQuotientGenus ℂ (H.map Ψ.toMonoidHom) 4 g' →
      ∃ (Y : CompactRiemannSurface) (q : X.X → Y.X) (Θ : MeroFun Y.X →ₐ[ℂ] MeroFun X.X), MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q ∧
        Function.Surjective q ∧ (∀ p p', q p = q p' ↔ p ∈ orbit H p') ∧ (∀ f, f ∈ Set.range Θ ↔ ∀ φ ∈ H, Ψ φ f = f) ∧
        (∀ p f, f ≠ 0 → MeroFun.ordAt p (Θ f) = Nat.card (stabilizer H p) * MeroFun.ordAt (q p) f) ∧
        ∃ W : Y.X →₀ ℤ, IsCanonical g' W := fun H _ g' hq => by
    have h2 : (2 : ℂ) ≠ 0 := two_ne_zero
    have h5 : (5 : ℂ) ≠ 0 := by norm_num
    haveI : NeZero ((5 : ℕ) : ℂ) := ⟨by exact_mod_cast h5⟩
    obtain ⟨ζ, hζ⟩ : ∃ ζ : ℂ, IsPrimitiveRoot ζ 5 := by
      obtain ⟨ζ, hr⟩ := IsAlgClosed.exists_root (Polynomial.cyclotomic 5 ℂ) (by rw [Polynomial.degree_cyclotomic]; decide)
      exact ⟨ζ, Polynomial.isRoot_cyclotomic_iff.1 hr⟩
    obtain ⟨x, t, hm, -⟩ := hz.exists_model hζ h2 h5
    obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ h2 h5
    exact RiemannSurfaceQuotient.exists_quotient_surface X hpt h H (hg.symm ▸ hq)
  haveI : Finite (biholo X.X) := Finite.of_equiv _ (φ.trans Ψ.symm).toEquiv
  refine ⟨F, φ.trans Ψ.symm, Ψ, hF, hI, fun π p => ?_, hord, fun π r hr hπ => ?_, fun π => ?_⟩
  · set q := (φ.trans Ψ.symm) π • p
    have hn : ∀ p, IsNormVal (MeroFun.ordAt p) := fun p => by rw [← hpt]; exact (pt p).2.1
    have hc : ∀ p, ∀ c : ℂ, c ≠ 0 → MeroFun.ordAt p (algebraMap ℂ (MeroFun X.X) c) = 0 := fun p => by rw [← hpt]; exact (pt p).2.2.2
    have h3 := (hv q).comp hz0 (φ π) (h1 π)
    have e : (fun f => MeroFun.ordAt q (φ π f)) = MeroFun.ordAt p := funext fun f => by
      have := hord ((φ.trans Ψ.symm) π) p f
      rwa [MulEquiv.trans_apply, Ψ.apply_symm_apply] at this
    rw [e] at h3
    exact (hv p).unique (hn p) (hc p) h3 (hF0 p) fun e => hF0 q (funext fun i => by
      have := congrFun e (π⁻¹ i)
      have hπ : π (π⁻¹ i) = i := π.apply_symm_apply i
      rwa [hπ] at this)
  · have hm : (r.1, r.2.1) ∈ ([({2}, 10), ({3}, 20), ({2, 2}, 15), ({4}, 30), ({3, 2}, 20), ({5}, 24)] : List (Multiset ℕ × ℕ)) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
      rcases hr with rfl | rfl | rfl | rfl | rfl | rfl <;> simp
    have hm' : (r.1, r.2.2.1, r.2.2.2.1, r.2.2.2.2) ∈ ([({2}, 6, 2, 1), ({3}, 0, 0, 2), ({2, 2}, 2, 4, 2), ({4}, 2, 4, 1),
        ({3, 2}, 0, 0, 1), ({5}, 4, 5, 0)] : List (Multiset ℕ × ℕ × ℕ × ℕ)) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
      rcases hr with rfl | rfl | rfl | rfl | rfl | rfl <;> simp
    obtain ⟨h4, h5, h6, h7⟩ := h2 π _ hm' hπ
    have e : Ψ ((φ.trans Ψ.symm) π) = φ π := by rw [MulEquiv.trans_apply, Ψ.apply_symm_apply]
    have hfix : ∀ p, (φ.trans Ψ.symm) π • p = p ↔ φ π • pt p = pt p := fun p => by
      rw [← e, ← h, pt.injective.eq_iff]
    refine ⟨?_, ?_, ?_, fun p hp => ?_, e.symm ▸ h7, ?_⟩
    · refine Eq.trans ?_ (PermFive.class_table π _ hm hπ)
      rw [← Set.ncard_image_of_injective {τ | IsConj π τ} (φ.trans Ψ.symm).injective]
      congr 1
      ext ψ
      obtain ⟨τ, rfl⟩ := (φ.trans Ψ.symm).surjective ψ
      rw [Set.mem_setOf_eq, (φ.trans Ψ.symm).injective.mem_set_image]
      rw [Set.mem_setOf_eq, isConj_iff, isConj_iff, (φ.trans Ψ.symm).surjective.exists]
      refine exists_congr fun g => ?_
      rw [← map_mul, ← map_inv, ← map_mul, (φ.trans Ψ.symm).injective.eq_iff]
    · exact (h4.preimage pt.injective.injOn).subset fun p hp => (hfix p).1 hp
    · rw [ncard_fixedBy_congr pt Ψ h, e]; exact h5
    · rw [← h6 (pt p) ((hfix p).1 hp)]
      exact Nat.card_congr (Ψ.toEquiv.subtypeEquiv fun ψ => by
        rw [mem_stabilizer_iff, mem_stabilizer_iff]
        exact ⟨fun h9 => (h ψ p).symm.trans (congrArg pt h9), fun h9 => pt.injective ((h ψ p).trans h9)⟩)
    · obtain ⟨Y, q, Θ, i1, i2, i3, i4, i5, i6⟩ := hsurf (Subgroup.zpowers ((φ.trans Ψ.symm) π)) (g' := r.2.2.2.2) (by
        rw [MonoidHom.map_zpowers]
        exact e.symm ▸ h7)
      refine ⟨Y, q, Θ, i1, i2, i3, fun f => (i4 f).trans ⟨fun h9 => h9 _ (Subgroup.mem_zpowers _), fun h9 ψ hψ => ?_⟩, i5, i6⟩
      obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.1 hψ
      have h10 : Ψ ((φ.trans Ψ.symm) π) ∈ stabilizer (MeroFun X.X ≃ₐ[ℂ] MeroFun X.X) f := h9
      rw [map_zpow]
      exact Subgroup.zpow_mem _ h10 n
  · obtain ⟨e⟩ := NormalizerQuotient.nonempty_equiv_map (φ.trans Ψ.symm) π
    obtain ⟨a, b, c, d, f, g⟩ := PermFive.normalizer_table π
    exact ⟨fun h => (a h).map e.symm.trans, fun h => (b h).map e.symm.trans, fun h => (c h).map e.symm.trans,
      fun h => (d h).map e.symm.trans, fun h => (f h).map e.symm.trans, fun h => (g h).map e.symm.trans⟩

end RiemannSurfaceField
