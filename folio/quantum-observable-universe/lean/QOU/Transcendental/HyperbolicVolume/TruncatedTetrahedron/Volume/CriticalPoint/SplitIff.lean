import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.BOfEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.QOfSubTriSum
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.SumAOfAddBOf

/-!
# The critical point of the phase function: `split_iff`

A step of `CriticalPoint.lean`.

Archimedean step: T3 split_iff
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

theorem split_iff {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) (x : ℝ) :
    Split (aOf θ x) (bOf θ x) ↔ (∀ i, triSum θ i < x) ∧ ∀ j, x < qOf θ j := by
  constructor
  · rintro ⟨h1, h2, -, -⟩
    exact ⟨fun i => by have := (mul_pos_iff_of_pos_left pi_pos).1 (h1 i); linarith,
      fun j => by have := h2 j; rw [bOf_eq] at this
                  have := (mul_pos_iff_of_pos_left pi_pos).1 this; linarith⟩
  · rintro ⟨h1, h2⟩
    refine ⟨fun i => mul_pos pi_pos (sub_pos.2 (h1 i)), fun j => ?_, fun i j => ?_,
      sum_aOf_add_bOf θ x⟩
    · rw [bOf_eq]; exact mul_pos pi_pos (sub_pos.2 (h2 j))
    · rw [bOf_eq, aOf]
      nlinarith [(qOf_sub_triSum h i j).2, pi_pos]

end QOU.HyperbolicVolume.TruncatedTetrahedron
