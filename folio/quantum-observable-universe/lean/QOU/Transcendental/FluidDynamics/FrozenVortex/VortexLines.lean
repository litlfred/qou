/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.FluidDynamics.FrozenVortex.HelmholtzTransport

/-!
# Vortex lines are carried to vortex lines

If `γ` is an integral curve of `ω / ρ` at time `0`, then its image under the flow at time `t` is an
integral curve of `ω / ρ` at time `t`, with the same parameter.

Archimedean step: T3 vortexLine_flow
-/

namespace QOU.FluidDynamics.FrozenVortex

/-- **Vortex lines move with the fluid.** -/
theorem vortexLine_flow {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) (h0 : (0 : ℝ) ∈ I)
    {φ V : ℝ × (Fin 3 → ℝ) → Fin 3 → ℝ} {ρ h : ℝ × (Fin 3 → ℝ) → ℝ}
    (hφ : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 φ (t, y)) (hV : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 V (t, y))
    (hh : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 h (t, y)) (hρ : ∀ t ∈ I, ∀ y, DifferentiableAt ℝ ρ (t, y))
    (pos : ∀ t ∈ I, ∀ y, ρ (t, y) ≠ 0) (start : ∀ y, φ (0, y) = y)
    (flow : ∀ t ∈ I, ∀ y, fderiv ℝ φ (t, y) (1, 0) = V (t, φ (t, y)))
    (euler : ∀ t ∈ I, ∀ y i, fderiv ℝ V (t, y) (1, V (t, y)) i
      = -fderiv ℝ h (t, y) (0, Pi.single i 1))
    (mass : ∀ t ∈ I, ∀ y,
      fderiv ℝ ρ (t, y) (1, V (t, y)) + ρ (t, y) * divergence (table V (t, y)) = 0)
    {t : ℝ} (ht : t ∈ I) {γ : ℝ → Fin 3 → ℝ} {s : ℝ}
    (hγ : HasDerivAt γ ((ρ (0, γ s))⁻¹ • vorticity V (0, γ s)) s) :
    HasDerivAt (fun r => φ (t, γ r))
      ((ρ (t, φ (t, γ s)))⁻¹ • vorticity V (t, φ (t, γ s))) s := by
  have l : HasDerivAt (fun r => (t, γ r)) ((0 : ℝ), (ρ (0, γ s))⁻¹ • vorticity V (0, γ s)) s :=
    (hasDerivAt_const s t).prodMk hγ
  have d : HasDerivAt (fun r => φ (t, γ r)) _ s :=
    ((hφ t ht (γ s)).differentiableAt two_ne_zero).hasFDerivAt.comp_hasDerivAt s l
  refine d.congr_deriv ?_
  have k := vorticity_flow hI hc h0 hφ hV hh hρ start flow euler mass ht (γ s)
  have e : ((0 : ℝ), (ρ (0, γ s))⁻¹ • vorticity V (0, γ s))
      = (ρ (0, γ s))⁻¹ • ((0 : ℝ), vorticity V (0, γ s)) := by simp
  rw [e, map_smul, inv_smul_eq_iff₀ (pos 0 h0 _), smul_comm, k, inv_smul_smul₀ (pos t ht _)]

end QOU.FluidDynamics.FrozenVortex
