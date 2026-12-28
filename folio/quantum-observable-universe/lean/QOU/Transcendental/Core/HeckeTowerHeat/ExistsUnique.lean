import QOU.Transcendental.Core.HeckeTowerHeat.Uniqueness

/-!
# The heat equation on the blocks of a Hecke algebra: existence, uniqueness and the weights

`prop:q-heat-kernel-spectral-decomposition`. It joins `heat_solution`, `heat_unique` and `weights_are_one`.

Archimedean step: T1 heat_exists_unique

Ref: [leitner2026] prop:q-heat-kernel-spectral-decomposition
-/

set_option autoImplicit false

namespace QOU.Core.HeckeTowerRates

open Finset

variable {B ι : Type*} [NormedRing B] [NormedAlgebra ℝ B] [Fintype ι] [DecidableEq ι]

/-- The equation `u' = -Δ u`, `u(0) = u₀`, has exactly one solution, the finite sum over the blocks. Weights `d` in
front of the projections that keep the initial value act as `1` on every block. -/
theorem heat_exists_unique (μ : ι → ℝ) (e : ι → B)
    (ho : ∀ i j, e i * e j = if i = j then e i else 0) (h1 : ∑ i, e i = 1) (u₀ : B) :
    (heat μ e u₀ 0 = u₀ ∧ ∀ t, HasDerivAt (heat μ e u₀) (-(blockOp μ e * heat μ e u₀ t)) t) ∧
    (∀ u : ℝ → B, u 0 = u₀ → (∀ t, HasDerivAt u (-(blockOp μ e * u t)) t) → u = heat μ e u₀) ∧
    (∀ d : ι → B, ∑ i, d i * e i = 1 → ∀ k, d k * e k = e k) :=
  ⟨heat_solution μ e ho h1 u₀,
    fun u h0 hu => funext fun t => by rw [← h0]; exact heat_unique μ e ho h1 u hu t,
    fun d hd k => weights_are_one univ e d (fun i _ j _ => ho i j) hd (mem_univ k)⟩

end QOU.Core.HeckeTowerRates
