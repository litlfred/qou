import QOU.Core.QuaternionPoincareExtension
import QOU.Core.SlTwoEntries
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.MetricSpace.ProperSpace

/-!
# A discrete group of matrices has finitely many elements with bounded entries

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`. Two elements `γ`, `δ` with entries at most `R` that are close to each
other give an element `γ⁻¹ δ` close to `1`, so they are equal. Finitely many small balls cover the matrices with entries at most `R`.

Archimedean step: T3 finite_of_isolated
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Metric
open QOU.Core.SlTwoEntries QOU.Core.QuaternionPoincare

/-- **Finitely many elements of a discrete group have bounded entries.** -/
theorem finite_of_isolated {Γ : Subgroup SL2C} {ε : ℝ} (hε : 0 < ε) (h : ∀ γ ∈ Γ, (∀ i j, ‖γ i j - (1 : SL2C) i j‖ < ε) → γ = 1) (R : ℝ) :
    {γ : SL2C | γ ∈ Γ ∧ ∀ i j, ‖γ i j‖ ≤ R}.Finite := by
  let f : SL2C → Fin 2 → Fin 2 → ℂ := fun γ i j => γ i j
  by_contra hinf
  have hR : 0 ≤ R := by
    obtain ⟨γ, -, hγ⟩ := Set.Infinite.nonempty hinf
    exact (norm_nonneg _).trans (hγ 0 0)
  let η : ℝ := ε / (4 * R + 1)
  have hη : 0 < η := by positivity
  obtain ⟨t, -, ht, hcov⟩ := (isCompact_closedBall (0 : Fin 2 → Fin 2 → ℂ) R).finite_cover_balls hη
  have hmem : ∀ γ : SL2C, γ ∈ {γ : SL2C | γ ∈ Γ ∧ ∀ i j, ‖γ i j‖ ≤ R} → ∃ x ∈ t, f γ ∈ ball x η := fun γ hγ => by
    have h1 : f γ ∈ closedBall (0 : Fin 2 → Fin 2 → ℂ) R := by
      rw [mem_closedBall_zero_iff]
      exact (pi_norm_le_iff_of_nonneg hR).2 fun i => (pi_norm_le_iff_of_nonneg hR).2 fun j => hγ.2 i j
    simpa using hcov h1
  choose! c hc hc' using hmem
  obtain ⟨γ, hγ, δ, hδ, hne, e⟩ := Set.Infinite.exists_ne_map_eq_of_mapsTo hinf hc ht
  have hd : ∀ i j, ‖δ i j - γ i j‖ < 2 * η := fun i j => by
    have h1 : dist (f δ) (f γ) < 2 * η := by
      have h2 := hc' γ hγ
      have h3 := hc' δ hδ
      rw [← e] at h3
      rw [mem_ball] at h2 h3
      linarith [dist_triangle_right (f δ) (f γ) (c γ)]
    calc ‖δ i j - γ i j‖ = dist (f δ i j) (f γ i j) := (dist_eq_norm _ _).symm
      _ ≤ dist (f δ) (f γ) := (dist_le_pi_dist _ _ j).trans (dist_le_pi_dist (f δ) (f γ) i)
      _ < _ := h1
  refine hne (inv_mul_eq_one.1 (h _ (mul_mem (inv_mem hγ.1) hδ.1) fun i j => ?_))
  have hsum : (γ⁻¹ * δ) i j - (1 : SL2C) i j = (γ⁻¹ : SL2C) i 0 * (δ 0 j - γ 0 j) + (γ⁻¹ : SL2C) i 1 * (δ 1 j - γ 1 j) := by
    have h1 : (1 : SL2C) i j = (γ⁻¹ * γ) i j := by rw [inv_mul_cancel]
    rw [h1, mul_entry, mul_entry]; ring
  have hinv : ∀ i k, ‖(γ⁻¹ : SL2C) i k‖ ≤ R := fun i k => by
    obtain ⟨i0, i1, i2, i3⟩ := inv_entries γ
    fin_cases i <;> fin_cases k
    · show ‖(γ⁻¹ : SL2C) 0 0‖ ≤ R; rw [i0]; exact hγ.2 _ _
    · show ‖(γ⁻¹ : SL2C) 0 1‖ ≤ R; rw [i1, norm_neg]; exact hγ.2 _ _
    · show ‖(γ⁻¹ : SL2C) 1 0‖ ≤ R; rw [i2, norm_neg]; exact hγ.2 _ _
    · show ‖(γ⁻¹ : SL2C) 1 1‖ ≤ R; rw [i3]; exact hγ.2 _ _
  have hk : ∀ k, ‖(γ⁻¹ : SL2C) i k * (δ k j - γ k j)‖ ≤ R * (2 * η) := fun k => by
    rw [norm_mul]; exact mul_le_mul (hinv i k) (hd k j).le (norm_nonneg _) hR
  rw [hsum]
  refine (norm_add_le _ _).trans_lt (((add_le_add (hk 0) (hk 1))).trans_lt ?_)
  have h4 : η * (4 * R + 1) = ε := div_mul_cancel₀ _ (by positivity)
  linarith

end QOU.HyperbolicVolume.Neumann
