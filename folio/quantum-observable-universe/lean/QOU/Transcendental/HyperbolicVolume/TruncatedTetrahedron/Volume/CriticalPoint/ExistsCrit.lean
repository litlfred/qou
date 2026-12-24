import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.BOfEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.QOfSubTriSum
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.SplitIff

/-!
# The critical point of the phase function: `exists_crit`

A step of `CriticalPoint.lean`.

Archimedean step: T3 exists_crit
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

/-- **There is a critical point.** -/
theorem exists_crit {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) :
    ∃ x, Split (aOf θ x) (bOf θ x) ∧ Crit (aOf θ x) (bOf θ x) := by
  obtain ⟨i, hi⟩ := Finite.exists_max (triSum θ)
  obtain ⟨j, hj⟩ := Finite.exists_min (qOf θ)
  have hij := qOf_sub_triSum h i j
  have hpos : ∀ t : ℝ, 0 < t → t < 1 → 0 < sin (π * t) := fun t h0 h1 =>
    sin_pos_of_pos_of_lt_pi (mul_pos pi_pos h0) (by nlinarith [pi_pos])
  have hc : ContinuousOn (fun x => ∏ i, sin (aOf θ x i) - ∏ j, sin (bOf θ x j))
      (Set.Icc (triSum θ i) (qOf θ j)) := by
    simp only [bOf_eq, aOf]; fun_prop
  have h0 : ∏ k, sin (aOf θ (triSum θ i) k) - ∏ k, sin (bOf θ (triSum θ i) k) < 0 := by
    rw [Finset.prod_eq_zero (Finset.mem_univ i) (by simp [aOf]), zero_sub, neg_neg_iff_pos]
    exact Finset.prod_pos fun k _ => by
      rw [bOf_eq]; exact hpos _ (qOf_sub_triSum h i k).1 (qOf_sub_triSum h i k).2
  have h1 : 0 < ∏ k, sin (aOf θ (qOf θ j) k) - ∏ k, sin (bOf θ (qOf θ j) k) := by
    rw [Finset.prod_eq_zero (f := fun k => sin (bOf θ (qOf θ j) k)) (Finset.mem_univ j)
      (by simp [bOf_eq]), sub_zero]
    exact Finset.prod_pos fun k _ => hpos _ (qOf_sub_triSum h k j).1 (qOf_sub_triSum h k j).2
  obtain ⟨x, hx, hx0⟩ := intermediate_value_Ioo (by linarith) hc ⟨h0, h1⟩
  exact ⟨x, (split_iff h x).2 ⟨fun k => (hi k).trans_lt hx.1, fun k => hx.2.trans_le (hj k)⟩,
    sub_eq_zero.1 hx0⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
