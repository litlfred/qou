import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit.ContinuousAtTurn

/-!
# The limit of the 2-form at a curve

Archimedean step: T3 tendsto_turnField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The limit.** -/
theorem tendsto_turnField {ψ : ℝ → ℝ} (hψ : Continuous ψ) (k : SL2C) {b g : (Fin 3 → ℝ) → SL2C} {x : ℝ} (θ : ℝ)
    (hb : ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) ![x, 0, 0]) (hg : ∀ i j, ContDiffAt ℝ 2 (fun q => g q i j) ![x, 0, 0])
    (hkg : ∀ i j, ContDiffAt ℝ 2 (fun q => (k * g q) i j) ![x, 0, 0]) :
    Tendsto (fun r : ℝ => (r : ℂ) * (turnField ψ k b g (angleForm ![x, r * Real.cos θ, r * Real.sin θ]) (halfCircle θ)
      ![x, r * Real.cos θ, r * Real.sin θ] 1 * Real.cos θ + turnField ψ k b g (angleForm ![x, r * Real.cos θ, r * Real.sin θ]) (halfCircle θ)
        ![x, r * Real.cos θ, r * Real.sin θ] 2 * Real.sin θ)) (𝓝[>] 0) (𝓝 (-turnPart ψ k b g (halfCircle θ) 0 ![x, 0, 0])) := by
  obtain ⟨h1, h2⟩ := continuousAt_turn hψ k θ hb hg hkg
  have h3 : Tendsto (fun r : ℝ => ((![x, r * Real.cos θ, r * Real.sin θ] : Fin 3 → ℝ), θ)) (𝓝[>] 0) (𝓝 (![x, 0, 0], θ)) := by
    have h4 : Continuous fun r : ℝ => ((![x, r * Real.cos θ, r * Real.sin θ] : Fin 3 → ℝ), θ) :=
      (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop).prodMk continuous_const
    have h5 := h4.tendsto 0
    simp only [zero_mul] at h5
    exact h5.mono_left nhdsWithin_le_nhds
  have h4 : Tendsto (fun r : ℝ => (r : ℂ)) (𝓝[>] 0) (𝓝 0) := by
    have := Complex.continuous_ofReal.tendsto 0
    rw [Complex.ofReal_zero] at this
    exact this.mono_left nhdsWithin_le_nhds
  have h6 := (h4.mul ((((h2 2 0).tendsto.comp h3).mul_const (Real.cos θ : ℂ)).add (((h2 0 1).tendsto.comp h3).mul_const (Real.sin θ : ℂ)))).sub
    ((h1 0).tendsto.comp h3)
  rw [zero_mul, zero_sub] at h6
  refine h6.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with r hr
  exact (radial_turnField ψ k b g (halfCircle θ) x hr θ rfl).symm

end QOU.HyperbolicVolume.Neumann
