/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.ReyesCaroccaCorrected
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Projective curves as Riemann surfaces: `isCurve_of_linearEquiv`

Archimedean step: T3 `isCurve_of_linearEquiv`
-/

open Filter Topology MvPolynomial
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
open scoped Manifold ContDiff

namespace CompactSurface

/-- **A linear change of the homogeneous coordinates.** -/
theorem isCurve_of_linearEquiv {X : CompactRiemannSurface} {n : ℕ} {I J : Set (MvPolynomial (Fin (n + 1)) ℂ)} (h : IsCurve X I)
    (L : (Fin (n + 1) → ℂ) ≃ₗ[ℂ] (Fin (n + 1) → ℂ))
    (hL : ∀ v, (∀ p ∈ J, eval v p = 0) ↔ ∀ p ∈ I, eval (L v) p = 0) : IsCurve X J := by
  obtain ⟨F, h1, h2, h3, h4⟩ := h
  let M : (Fin (n + 1) → ℂ) →L[ℂ] (Fin (n + 1) → ℂ) := L.symm.toContinuousLinearEquiv
  have hM : ∀ v, M v = L.symm v := fun _ => rfl
  refine ⟨fun x₀ x => M (F x₀ x), fun x₀ => ?_, fun x => ?_, fun x y ⟨c, hc⟩ => ?_, fun v hv => ?_⟩
  · filter_upwards [h1 x₀] with x ⟨h5, c, hc, h6⟩
    exact ⟨M.mdifferentiableAt.comp x h5, c, hc, by rw [h6, map_smul]⟩
  · have h5 : mfderiv 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (fun y => M (F x y)) x = M.comp (mfderiv 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (F x) x) := by
      refine (mfderiv_comp x M.mdifferentiableAt (h1 x).self_of_nhds.1).trans ?_
      rw [M.mfderiv_eq]
    rw [h5]
    have h6 := (h2 x).map' (M : (Fin (n + 1) → ℂ) →ₗ[ℂ] (Fin (n + 1) → ℂ)) (LinearMap.ker_eq_bot.2 L.symm.injective)
    have h7 : ∀ (l : (Fin (n + 1) → ℂ) →ₗ[ℂ] (Fin (n + 1) → ℂ)) (a b : Fin (n + 1) → ℂ), LinearIndependent ℂ (l ∘ ![a, b]) →
        LinearIndependent ℂ ![l a, l b] := fun l a b h => by
      have e : l ∘ ![a, b] = ![l a, l b] := funext fun i => by fin_cases i <;> rfl
      rwa [e] at h
    exact h7 _ _ _ h6
  · refine h3 x y ⟨c, L.symm.injective ?_⟩
    rw [map_smul]; exact hc
  · rw [hL, h4 _ (by simpa using hv)]
    refine exists_congr fun x => exists_congr fun c => and_congr_right fun _ => ?_
    beta_reduce
    rw [hM, ← map_smul, LinearEquiv.eq_symm_apply]

end CompactSurface
