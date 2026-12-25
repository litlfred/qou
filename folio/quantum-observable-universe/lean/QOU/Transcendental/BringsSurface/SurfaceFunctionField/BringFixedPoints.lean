/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.BringUniqueTheta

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
The biholomorphic maps are the permutations of the coordinates of `ℙ⁴`. A map of the cycle type (12), (123), (12)(34), (1234),
(123)(45) or (12345) has 6, 0, 2, 2, 0 or 4 fixed points, and the formula of Riemann and Hurwitz gives the genus 1, 2, 2, 1, 1 or 0
for the field of the meromorphic functions that it leaves invariant.

Cited result: s40879-023-00706-0#proposition:4.1 (part; missing: the columns of the normalisers, of the class
sizes and of the names of the fixed points; and that the genus is that of the field of invariant functions: `IsQuotientGenus` is the
formula of Riemann and Hurwitz, except in genus 0. For the type of order 6 this formula gives 1, and the source has 0) -/
theorem bring_fixed_points : ∃ (F : X.X → X.X → Fin 5 → ℂ) (Φ : Perm (Fin 5) ≃* biholo X.X)
    (Ψ : biholo X.X ≃* (MeroFun X.X ≃ₐ[ℂ] MeroFun X.X)), IsEmbedding F ∧
    (∀ v : Fin 5 → ℂ, v ≠ 0 → ((∀ P ∈ bringEqs, eval v P = 0) ↔ ∃ x, ∃ c : ℂ, c ≠ 0 ∧ v = c • F x x)) ∧
    (∀ π p, ∃ c : ℂ, c ≠ 0 ∧ ∀ i, F (Φ π • p) (Φ π • p) (π i) = c * F p p i) ∧
    (∀ φ p f, MeroFun.ordAt (φ • p) (Ψ φ f) = MeroFun.ordAt p f) ∧
    ∀ π, ∀ r ∈ ([({2}, 6, 1), ({3}, 0, 2), ({2, 2}, 2, 2), ({4}, 2, 1), ({3, 2}, 0, 1), ({5}, 4, 0)] :
      List (Multiset ℕ × ℕ × ℕ)), π.cycleType = r.1 →
        (fixedBy X.X (Φ π)).ncard = r.2.1 ∧ IsQuotientGenus ℂ (Subgroup.zpowers (Ψ (Φ π))) 4 r.2.2 := by
  obtain ⟨F, z, pt, Ψ, hF, hI, hz, hv, hpt, h⟩ := bring_model X hX
  obtain ⟨-, φ, h1, h2⟩ := hz.orbits_and_quotients
  have hF0 : ∀ p, F p p ≠ 0 := fun p e => by
    obtain ⟨-, j, hj, -⟩ := hF.immersion p
    exact hj (congrFun e j)
  have hz0 : ∀ i, z i ≠ 0 := fun i h0 => by
    obtain ⟨j, hj⟩ : ∃ j : Fin 5, i ≠ j := (by decide : ∀ i : Fin 5, ∃ j, i ≠ j) i
    exact Hyperelliptic.IsBring.transcendental hz (by norm_num) (by norm_num) hj (by
      rw [h0, zero_div]; exact isAlgebraic_zero)
  have hord : ∀ (φ : biholo X.X) p f, MeroFun.ordAt (φ • p) (Ψ φ f) = MeroFun.ordAt p f := fun φ p f => by
    rw [← hpt, ← hpt, h, smul_apply, AlgEquiv.symm_apply_apply]
  refine ⟨F, φ.trans Ψ.symm, Ψ, hF, hI, fun π p => ?_, hord, fun π r hr hπ => ?_⟩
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
      rwa [Perm.inv_def, Equiv.apply_symm_apply] at this)
  · rw [ncard_fixedBy_congr pt Ψ h, MulEquiv.trans_apply, Ψ.apply_symm_apply]
    exact h2 π r hr hπ

end RiemannSurfaceField
