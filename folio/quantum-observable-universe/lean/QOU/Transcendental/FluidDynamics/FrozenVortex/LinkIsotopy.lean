/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.FluidDynamics.FrozenVortex.AmbientIsotopy

/-!
# A compact set of particles keeps its position in space up to isotopy

The flow moves a compact set, for instance a link, by an ambient isotopy.

Archimedean step: T3 link_isotopy
-/

namespace QOU.FluidDynamics.FrozenVortex

open Set

/-- **The fluid moves a compact set by an ambient isotopy.** -/
theorem link_isotopy {n : ℕ} {I : Set ℝ} {φ V : ℝ × (Fin n → ℝ) → Fin n → ℝ}
    (hφ : ∀ t ∈ I, ∀ y, DifferentiableAt ℝ φ (t, y)) (hV : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 1 V (t, y))
    (start : ∀ y, φ (0, y) = y)
    (flow : ∀ t ∈ I, ∀ y, fderiv ℝ φ (t, y) (1, 0) = V (t, φ (t, y)))
    {a b : ℝ} (h0 : (0 : ℝ) ∈ Icc a b) (sub : Icc a b ⊆ I) {S : Set (Fin n → ℝ)}
    (hS : IsCompact S) :
    ∃ Ψ : Icc a b → (Fin n → ℝ) ≃ₜ (Fin n → ℝ),
      Continuous (fun p : Icc a b × (Fin n → ℝ) => Ψ p.1 p.2) ∧ (∀ x, Ψ ⟨0, h0⟩ x = x) ∧
      ∀ s : Icc a b, ∀ x ∈ S, Ψ s x = φ (s, x) := by
  obtain ⟨R, hR⟩ := (isCompact_Icc.prod hS).exists_bound_of_continuousOn (f := φ) fun z hz =>
    (hφ z.1 (sub hz.1) z.2).continuousAt.continuousWithinAt
  obtain ⟨Ψ, h1, h2, h3⟩ := ambient_isotopy h0 (fun s hs => hV s (sub hs)) R
  refine ⟨Ψ, h1, h2, fun s x hx => ?_⟩
  have := h3 (fun r => φ (r, x)) (fun r hr => ?_) (fun r hr => hR (r, x) ⟨hr, hx⟩) s
  · rwa [start] at this
  · have l : HasDerivAt (fun r : ℝ => (r, x)) ((1 : ℝ), (0 : Fin n → ℝ)) r :=
      (hasDerivAt_id r).prodMk (hasDerivAt_const r x)
    exact ((hφ r (sub hr) x).hasFDerivAt.comp_hasDerivAt r l).congr_deriv (flow r (sub hr) x)

end QOU.FluidDynamics.FrozenVortex
