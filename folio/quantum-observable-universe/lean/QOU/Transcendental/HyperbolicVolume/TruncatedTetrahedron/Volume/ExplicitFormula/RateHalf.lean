import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.HyperbolicType
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.VolumeContinuity
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner

/-!
# The volume formula for the explicit truncated tetrahedron: `rate_half`

A step of `ExplicitFormula.lean`.

Archimedean step: T3 rate_half
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky QOU.Archimedean.FiveTermProof

/-- **The growth rate at the regular octahedron.** -/
theorem rate_half {x : ℝ} (hx : Split (aOf (fun _ => 1 / 2) x) (bOf (fun _ => 1 / 2) x))
    (hc : Crit (aOf (fun _ => 1 / 2) x) (bOf (fun _ => 1 / 2) x)) :
    rate (aOf (fun _ => 1 / 2) x) (bOf (fun _ => 1 / 2) x) = 8 * blochD Complex.I := by
  have hh := isHyperbolicType_const (c := 1 / 2) (by norm_num) (by norm_num)
  have ha : ∀ i, aOf (fun _ => 1 / 2) (7 / 4) i = π / 4 := fun i => by
    simp only [aOf, triSum, Fin.sum_univ_three]; ring
  have hb : ∀ j, bOf (fun _ => 1 / 2) (7 / 4) j = π / 4 := fun j => by
    fin_cases j <;> simp [bOf, sqSum] <;> ring
  have h1 : Split (aOf (fun _ => 1 / 2) (7 / 4)) (bOf (fun _ => 1 / 2) (7 / 4)) :=
    ⟨fun i => by rw [ha]; positivity, fun j => by rw [hb]; positivity,
      fun i j => by rw [ha, hb]; linarith [pi_pos], sum_aOf_add_bOf _ _⟩
  have h2 : Crit (aOf (fun _ => 1 / 2) (7 / 4)) (bOf (fun _ => 1 / 2) (7 / 4)) := by
    simp only [Crit, ha, hb]
  rw [rate_eq_of_isMaxOn (isMaxOn_of_crit hh hx hc) (isMaxOn_of_crit hh h1 h2), rate]
  have h3 := QOU.Archimedean.Cl2PentagonFromBlochWigner.blochD_exp (π / 2)
  rw [show ((π / 2 : ℝ) : ℂ) * Complex.I = π / 2 * Complex.I by push_cast; rfl,
    Complex.exp_pi_div_two_mul_I] at h3
  simp only [ha, hb, Fin.sum_univ_four]
  rw [show π / 4 + π / 4 = π / 2 by ring, Lob_pi_div_two, h3, Lob,
    show 2 * (π / 4) = π / 2 by ring]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
