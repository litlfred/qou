import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.BOfEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.PhaseEq

/-!
# The critical point of the phase function: `hasDerivAt_phase`

A step of `CriticalPoint.lean`.

Archimedean step: T3 hasDerivAt_phase
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

theorem hasDerivAt_phase {θ : Fin 6 → ℝ} {x : ℝ} (hx : Split (aOf θ x) (bOf θ x)) :
    HasDerivAt (phase θ) (π * (log (∏ j, sin (bOf θ x j)) - log (∏ i, sin (aOf θ x i)))) x := by
  have ha : ∀ i, HasDerivAt (fun y => Lob (aOf θ y i))
      (-log (2 * sin (aOf θ x i)) * (π * 1)) x := fun i =>
    HasDerivAt.comp (h₂ := Lob) x (QOU.Archimedean.BlochWignerPositive.hasDerivAt_Lob (hx.1 i)
      (by linarith [hx.2.1 0, hx.2.2.1 i 0])) (((hasDerivAt_id x).sub_const _).const_mul π)
  have hb : ∀ i, HasDerivAt (fun y => Lob (bOf θ y i))
      (-log (2 * sin (bOf θ x i)) * (π * -1)) x := fun i =>
    HasDerivAt.comp (h₂ := Lob) x (QOU.Archimedean.BlochWignerPositive.hasDerivAt_Lob (hx.2.1 i)
      (by linarith [hx.1 0, hx.2.2.1 0 i])) (by
        simp only [bOf_eq]; exact ((hasDerivAt_id x).const_sub _).const_mul π)
  have key := (HasDerivAt.fun_sum fun i (_ : i ∈ Finset.univ) => ha i).add
    (HasDerivAt.fun_sum fun i (_ : i ∈ Finset.univ) => hb i)
  rw [show phase θ = fun y => ∑ i, Lob (aOf θ y i) + ∑ j, Lob (bOf θ y j) from
    funext (phase_eq θ)]
  refine key.congr_deriv ?_
  rw [log_prod (hf := fun i _ => (hx.sin_a i).ne'), log_prod (hf := fun i _ => (hx.sin_b i).ne')]
  simp only [log_mul two_ne_zero (hx.sin_a _).ne', log_mul two_ne_zero (hx.sin_b _).ne',
    Fin.sum_univ_four]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
