import MathlibExt.LipschitzFlow
import MathlibExt.SlicePerturbation

/-!
# A disc transverse to the Reeb field, and open sets of orbits

The disc on which the return map is studied and the open set `window N O` of points of the sphere whose
place in the disc is in `O / N`. The return map itself is in `QOU/Transcendental/MathlibExt/ReebFlow/ReturnMap/`.
-/

set_option autoImplicit false

open Set Complex Topology
open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.ReebSphere MathlibExt.ReebSphere.Perturbation MathlibExt.LipschitzFlow

/-- The open set of points whose angle is less than a sixth of a turn and whose place in the disc is in
`O / N`. -/
def window (N : ℕ) (O : Set (ℝ × ℝ)) : Set E :=
  {p | ‖p.2‖ < 2 * p.2.re} ∩
    (fun p : E => ((N : ℝ) * (p.1 * conj p.2 / ‖p.2‖).re, (N : ℝ) * (p.1 * conj p.2 / ‖p.2‖).im)) ⁻¹' O

/-- The disc transverse to the flow: the points where the second coordinate is real and positive. -/
def disc : Set E := {p | p ∈ sphere ∧ p.2.im = 0 ∧ 0 < p.2.re}

theorem isOpen_window (N : ℕ) {O : Set (ℝ × ℝ)} (hO : IsOpen O) : IsOpen (window N O) := by
  refine ContinuousOn.isOpen_inter_preimage ?_
    (isOpen_lt continuous_snd.norm (continuous_const.mul (continuous_re.comp continuous_snd))) hO
  have h : ContinuousOn (fun p : E => p.1 * conj p.2 / (‖p.2‖ : ℂ)) {p : E | ‖p.2‖ < 2 * p.2.re} := by
    refine ContinuousOn.div (by fun_prop) (by fun_prop) fun p hp h0 => ?_
    have h1 : ‖p.2‖ = 0 := by exact_mod_cast h0
    rw [norm_eq_zero] at h1
    simp [h1] at hp
  exact (continuousOn_const.mul (continuous_re.comp_continuousOn h)).prodMk
    (continuousOn_const.mul (continuous_im.comp_continuousOn h))

theorem scale_back {N : ℕ} (hN : 0 < N) (p : ℝ × ℝ) :
    ((N : ℝ) * (toC ((N : ℝ)⁻¹ • p)).re, (N : ℝ) * (toC ((N : ℝ)⁻¹ • p)).im) = p := by
  have : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  ext <;> simp [this]

theorem norm_base {N : ℕ} (hN : 0 < N) {M : ℝ} (hM : 4 * M ≤ N) {p : ℝ × ℝ} (hp : ‖p‖ ≤ M) :
    ‖toC ((N : ℝ)⁻¹ • p)‖ ≤ 1 / 2 := by
  have hN0 : (0 : ℝ) < N := by exact_mod_cast hN
  refine (norm_toC_le _).trans ?_
  rw [norm_smul, norm_inv, Real.norm_eq_abs, abs_of_pos hN0, inv_mul_eq_div]
  have : ‖p‖ / N ≤ 1 / 4 := by rw [div_le_iff₀ hN0]; linarith
  linarith

end MathlibExt.SliceFlow
