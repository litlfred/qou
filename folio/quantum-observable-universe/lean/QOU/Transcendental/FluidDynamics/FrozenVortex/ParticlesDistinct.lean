/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.FluidDynamics.FrozenVortex.LinkIsotopy

/-!
# Two particles never meet

The flow of a continuously differentiable velocity field is injective at every time: the ambient
isotopy that moves two given particles consists of injective maps.

Archimedean step: T3 particles_distinct
-/

namespace QOU.FluidDynamics.FrozenVortex

open Set

/-- **The flow is injective at every time.** -/
theorem particles_distinct {n : ℕ} {I : Set ℝ} (hc : IsPreconnected I) (h0 : (0 : ℝ) ∈ I)
    {φ V : ℝ × (Fin n → ℝ) → Fin n → ℝ} (hφ : ∀ t ∈ I, ∀ y, DifferentiableAt ℝ φ (t, y))
    (hV : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 1 V (t, y)) (start : ∀ y, φ (0, y) = y)
    (flow : ∀ t ∈ I, ∀ y, fderiv ℝ φ (t, y) (1, 0) = V (t, φ (t, y)))
    {t : ℝ} (ht : t ∈ I) {x y : Fin n → ℝ} (h : φ (t, x) = φ (t, y)) : x = y := by
  have sub : Icc (min 0 t) (max 0 t) ⊆ I := hc.ordConnected.uIcc_subset h0 ht
  obtain ⟨Ψ, -, -, e⟩ := link_isotopy hφ hV start flow ⟨min_le_left 0 t, le_max_left 0 t⟩ sub
    (toFinite {x, y}).isCompact
  have ex := e ⟨t, min_le_right 0 t, le_max_right 0 t⟩ x (mem_insert _ _)
  have ey := e ⟨t, min_le_right 0 t, le_max_right 0 t⟩ y (mem_insert_of_mem _ rfl)
  exact (Ψ _).injective (ex.trans (h.trans ey.symm))

end QOU.FluidDynamics.FrozenVortex
