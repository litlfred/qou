import QOU.Transcendental.MathlibExt.ConvergentSeries.Evals

/-!
# The value of a sum of power series

Archimedean step: T3 evals_add
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries

theorem evals_add {ρ M N : ℝ} {κ v w : ℂ} {p q : ℂ⟦X⟧} (hρ : 0 ≤ ρ) (hp : Evals ρ κ p M v) (hq : Evals ρ κ q N w) :
    Evals ρ κ (p + q) (M + N) (v + w) := by
  obtain ⟨⟨S, hS, h1⟩, h2⟩ := hp
  obtain ⟨⟨T, hT, h3⟩, h4⟩ := hq
  have le : ∀ n, ‖coeff n (p + q)‖ * ρ ^ n ≤ ‖coeff n p‖ * ρ ^ n + ‖coeff n q‖ * ρ ^ n := fun n => by
    rw [map_add, ← add_mul]; exact mul_le_mul_of_nonneg_right (norm_add_le _ _) (by positivity)
  have s : Summable fun n => ‖coeff n (p + q)‖ * ρ ^ n :=
    (h1.add h3).summable.of_nonneg_of_le (fun n => by positivity) le
  exact ⟨⟨_, (hasSum_le le s.hasSum (h1.add h3)).trans (add_le_add hS hT), s.hasSum⟩,
    (h2.add h4).congr_fun fun n => by rw [map_add]; ring⟩

end ConvergentSeries
