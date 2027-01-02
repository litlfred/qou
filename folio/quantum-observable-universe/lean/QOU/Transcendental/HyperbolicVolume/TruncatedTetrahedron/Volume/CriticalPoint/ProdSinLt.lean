import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsIsMaxOnPhase
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.SqSumSubTriSum
import QOU.Transcendental.MassTheory.BlochWignerPositive.HasDerivAtLob
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobAddPi
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# The critical point of the phase function: `prod_sin_lt`

A step of `CriticalPoint.lean`.

Archimedean step: T3 prod_sin_lt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

/-- The ratio of the two products of sines increases. -/
theorem prod_sin_lt {a b : Fin 4 → ℝ} (h : Split a b) {δ : ℝ} (hδ : 0 < δ) (hb : ∀ j, δ < b j) :
    (∏ i, sin (a i)) * ∏ i, sin (b i - δ) < (∏ i, sin (a i + δ)) * ∏ i, sin (b i) := by
  rw [← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  have hl : ∀ i, b i < π := fun i => by linarith [h.1 0, h.2.2.1 0 i]
  refine Finset.prod_lt_prod_of_nonempty₀ (fun i _ => mul_pos (h.sin_a i)
    (sin_pos_of_pos_of_lt_pi (by linarith [hb i]) (by linarith [hl i]))) (fun i _ => ?_)
    Finset.univ_nonempty
  have h1 := mul_pos (sin_pos_of_pos_of_lt_pi hδ ((hb i).trans (hl i))) (h.sin_ab i i)
  have h2 := sin_sq_add_cos_sq δ
  have : sin (a i + δ) * sin (b i) - sin (a i) * sin (b i - δ) = sin δ * sin (a i + b i) := by
    rw [sin_add, sin_sub, sin_add]; ring
  linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
