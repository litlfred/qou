import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Evaluation.EvlIsBigO

/-!
# Evaluation of convergent series: `th_eq_theta`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `th_eq_theta`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries Asymptotics BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem th_eq_theta (τ : ℂ) : th3 τ = theta 0 0 τ ∧ th4 τ = theta 0 1 τ ∧ th2 τ = theta 1 0 τ := by
  refine ⟨?_, ?_, ?_⟩
  · rw [th3, jacobiTheta₂, theta]
    refine tsum_congr fun n => ?_
    rw [jacobiTheta₂_term]; congr 1; push_cast; ring
  · rw [th4, jacobiTheta₂, theta]
    refine tsum_congr fun n => ?_
    rw [jacobiTheta₂_term]; congr 1; push_cast; ring
  · rw [th2, jacobiTheta₂, theta, ← tsum_mul_left]
    refine tsum_congr fun n => ?_
    rw [jacobiTheta₂_term, ← Complex.exp_add]; congr 1; push_cast; ring

end

end MathlibExt.BringSchottkyZeros
