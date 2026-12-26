import QOU.Transcendental.MathlibExt.BostConnes.LowTemperature
import QOU.Core.CutLimit
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# The Gibbs state as a located cut

For `β > 1` and a state `τ`, the value `gibbs hβ τ hτ h = Z⁻¹ Σ_n n^(-β) τ (h (n ·))` is the point of the
located cut of the truncated sums `Z⁻¹ Σ_{n<M} n^(-β) τ (h (n ·))`, read through any real-linear
functional on `ℂ`. This routes `gibbs` through the cut layer of `QOU.Core.CutLimit` (owner ruling
2026-11-30, "push coev").

Archimedean step: T3 gibbs_convergesTo
-/

set_option autoImplicit false

namespace BostConnes

open Per

/-- **The Gibbs state is a located cut.** For `β > 1` and a state `τ`, the truncated sums
`Z⁻¹ Σ_{n<M} n^(-β) τ (h (n ·))` converge, as a located cut, to `gibbs hβ τ hτ h`, after any
real-linear functional `φ : ℂ → ℝ`. -/
theorem gibbs_convergesTo {β : ℝ} (hβ : 1 < β) {τ : Per →ₗ[ℂ] ℂ} (hτ : IsState τ) (h : Per)
    (φ : ℂ →ₗ[ℝ] ℝ) :
    QOU.Core.CutLimit.ConvergesTo
      (fun M => φ ((partition β : ℂ)⁻¹ * ∑ n ∈ Finset.range M, (pw β n : ℂ) * τ (dil n h)))
      (φ (gibbs hβ τ hτ h)) := by
  have ht := ((LinearMap.continuous_of_finiteDimensional φ).tendsto _).comp
    (((summable_gibbs hβ hτ h).hasSum.tendsto_sum_nat).const_mul (partition β : ℂ)⁻¹)
  rw [gibbs_apply]
  refine QOU.Core.CutLimit.convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨M, hM⟩ := Metric.tendsto_atTop.1 ht ε hε
  exact ⟨M, fun n hn => by simpa [Real.dist_eq] using hM n hn⟩

end BostConnes
