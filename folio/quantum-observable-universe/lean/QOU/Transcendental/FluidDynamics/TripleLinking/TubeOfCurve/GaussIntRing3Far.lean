import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.ClosedCurveRing3
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.ContDiffRing3
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.NormRing3Sub

/-!
# The circle around a regular curve has the linking number one: `gaussInt_ring3_far`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

Archimedean step: T2 `gaussInt_ring3_far`

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

/-- The circle does not link a curve that is far away. -/
lemma gaussInt_ring3_far {η : ℝ → E3} (hη : ClosedCurve 1 η) {x₀ N M : E3} {δ ρ : ℝ} (hρ : 0 ≤ ρ) (h : ρ * (‖N‖ + ‖M‖) < δ)
    (hf : ∀ s ∈ Icc (0 : ℝ) 1, δ ≤ ‖η s - x₀‖) : gaussInt 1 1 η (ring3 x₀ N M ρ) = 0 := by
  have := gaussInt_deform (a := 1) (b := 1) (Γ := fun _ => η) (H := fun τ => ring3 x₀ N M (τ * ρ)) (hη.cont.comp continuousOn_snd fun q hq => hq.2)
    ((contDiff_ring3 x₀ N M).continuous.comp (f := fun q : ℝ × ℝ => (q.1 * ρ, q.2)) (by fun_prop)).continuousOn (fun _ _ => hη)
    (fun _ _ => closedCurve_ring3 _ _ _ _) fun τ hτ s hs t ht e => by
      have h1 := hf s hs
      rw [show η s = ring3 x₀ N M (τ * ρ) t from e] at h1
      have h2 := norm_ring3_sub x₀ N M (mul_nonneg hτ.1 hρ) t
      have h3 : τ * ρ * (‖N‖ + ‖M‖) ≤ ρ * (‖N‖ + ‖M‖) :=
        mul_le_mul_of_nonneg_right (mul_le_of_le_one_left hρ hτ.2) (add_nonneg (norm_nonneg _) (norm_nonneg _))
      linarith
  simp only [one_mul, zero_mul] at this
  rw [← this]
  have c : ring3 x₀ N M 0 = fun _ => x₀ := funext fun s => by simp [ring3]
  rw [c, gaussInt]
  simp [gauss]

end QOU.TripleLinking
