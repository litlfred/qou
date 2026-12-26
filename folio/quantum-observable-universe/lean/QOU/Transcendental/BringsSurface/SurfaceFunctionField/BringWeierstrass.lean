/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.BringOrbits

set_option autoImplicit false

/-!
# Bring's curve as a Riemann surface: `bring_weierstrass`

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §§2–5.

Archimedean step: T3 `bring_weierstrass`
-/

open Filter Topology RiemannRoch MvPolynomial MulAction BringWeierstrassPoints Equiv EquivariantBijection

open scoped Manifold ContDiff

namespace RiemannSurfaceField

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface) (hX : IsCurve X bringEqs)

include hX

/-- **The Weierstrass points on the Riemann surface of Bring's curve.** Let `X` be a given Riemann surface of Bring's curve. There
are 60 Weierstrass points, and the biholomorphic maps permute them transitively. In the coordinates of `ℙ⁴` they are the
permutations of `[1 : 1 : α : β : γ]`, with `α`, `β`, `γ` the roots of `x³ + 2x² + 3x + 4`.

Cited result: s40879-023-00706-0#proposition:3.3 -/
theorem bring_weierstrass : ∃ F : X.X → X.X → Fin 5 → ℂ, IsEmbedding F ∧
    (∀ v : Fin 5 → ℂ, v ≠ 0 → ((∀ P ∈ bringEqs, eval v P = 0) ↔ ∃ x, ∃ c : ℂ, c ≠ 0 ∧ v = c • F x x)) ∧
    (∀ α β γ : ℂ, IsRoots 1 α β γ → ∀ p, IsWeierstrass 4 p ↔
      ∃ (τ : Perm (Fin 5)) (c : ℂ), c ≠ 0 ∧ ∀ i, F p p i = c * doublePoint 1 α β γ (τ i)) ∧
    {p : X.X | IsWeierstrass 4 p}.ncard = 60 ∧
    ∀ p q : X.X, IsWeierstrass 4 p → IsWeierstrass 4 q → ∃ φ : biholo X.X, φ • p = q := by
  obtain ⟨F, z, pt, Ψ, hF, hI, hz, hv, hpt, h⟩ := bring_model X hX
  have h30 : (30 : ℂ) ≠ 0 := by norm_num
  have hW := fun p => isWeierstrass_iff_point (g := 4) (p := p) hpt
  obtain ⟨α₀, β₀, γ₀, hR₀⟩ := exists_isRoots (k := ℂ)
  refine ⟨F, hF, hI, fun α β γ hR p => ?_, ?_, fun p q hp hq => ?_⟩
  · rw [hW, (hz.weierstrass_points h30 hR).1 _ (pt p).2, hpt]
    have hn : IsNormVal (MeroFun.ordAt p) := by rw [← hpt]; exact (pt p).2.1
    have hc : ∀ c : ℂ, c ≠ 0 → MeroFun.ordAt p (algebraMap ℂ (MeroFun X.X) c) = 0 := by rw [← hpt]; exact (pt p).2.2.2
    have hF0 : F p p ≠ 0 := fun e => by
      obtain ⟨-, j, hj, -⟩ := hF.immersion p
      exact hj (congrFun e j)
    refine exists_congr fun τ => ⟨fun h1 => ?_, fun ⟨c, hc0, e⟩ => ?_⟩
    · refine h1.unique hn hc (hv p) (fun e => ?_) hF0
      have := congrFun e (τ⁻¹ 0)
      simp [doublePoint] at this
    · exact (hv p).smul hn (inv_ne_zero hc0) (fun i => by rw [e, inv_mul_cancel_left₀ hc0]) hc
  · have := (hz.weierstrass_points h30 hR₀).2.2
    rw [← this, ← Set.ncard_image_of_injective _ (Subtype.val_injective.comp pt.injective)]
    congr 1
    ext ν
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact ⟨(pt p).2, (hW p).1 hp⟩
    · rintro ⟨h1, h2⟩
      refine ⟨pt.symm ⟨ν, h1⟩, (hW _).2 ?_, congrArg Subtype.val (pt.apply_symm_apply _)⟩
      rwa [pt.apply_symm_apply]
  · obtain ⟨σ, hσ⟩ := hz.weierstrass_transitive h30 hR₀ (pt p).2 (pt q).2 ((hW p).1 hp) ((hW q).1 hq)
    refine ⟨Ψ.symm σ.symm, pt.injective ?_⟩
    rw [h, Ψ.apply_symm_apply]
    exact Subtype.ext hσ.symm

end RiemannSurfaceField
