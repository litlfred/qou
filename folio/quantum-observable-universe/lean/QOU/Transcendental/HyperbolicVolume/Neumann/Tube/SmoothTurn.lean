import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.LiftMulRotation
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation
import QOU.BraidsAndKnots.NeumannFrames.SameFrameInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftOfContDiff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff.RotationNeg

/-!
# Two smooth frames that differ by a rotation

Archimedean step: T3 exists_smooth_turn
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The rotation between two smooth frames is smooth**, and it has a half angle. -/
theorem exists_smooth_turn {β β' : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p)
    (hβ' : ∀ i j, ContDiffAt ℝ 2 (fun q => β' q i j) p) (h : ∀ᶠ q in 𝓝 p, ∃ u : Circle, SameFrame (β' q) (β q * rotation u)) :
    ∃ v : (Fin 3 → ℝ) → Circle, ∀ᶠ q in 𝓝 p, β' q = β q * rotation (v q) ∧ ContDiffAt ℝ 2 (fun q => (v q : ℂ)) q ∧ ∃ φ, HasHalfAngle v q φ := by
  have h1 : ∀ q, (∃ u : Circle, SameFrame (β' q) (β q * rotation u)) → ∃ v : Circle, β' q = β q * rotation v := fun q hq => by
    obtain ⟨u, hu | hu⟩ := hq
    · exact ⟨u, hu⟩
    · obtain ⟨w, hw⟩ : ∃ w : Circle, (w : ℂ) = -u := ⟨⟨-(u : ℂ), mem_sphere_zero_iff_norm.2 (by simp)⟩, rfl⟩
      exact ⟨w, by rw [hu, rotation_neg hw, mul_neg]⟩
  have h2 : ∀ q, ∃ v : Circle, (∃ u : Circle, SameFrame (β' q) (β q * rotation u)) → β' q = β q * rotation v := fun q => by
    by_cases hq : ∃ u : Circle, SameFrame (β' q) (β q * rotation u)
    · obtain ⟨v, hv⟩ := h1 q hq; exact ⟨v, fun _ => hv⟩
    · exact ⟨1, fun h => (hq h).elim⟩
  choose v hv using h2
  have hc : ContDiffAt ℝ 2 (fun q => (v q : ℂ)) p := by
    refine (((IsLift.of_contDiffAt hβ').inv_mul (IsLift.of_contDiffAt hβ)).contDiffAt 0 0).congr_of_eventuallyEq ?_
    filter_upwards [h] with q hq
    rw [hv q hq, inv_mul_cancel_left, (rotation_entries (v q)).1]
  refine ⟨v, ?_⟩
  filter_upwards [h, hc.eventually (by simp)] with q hq hcq
  refine ⟨hv q hq, hcq, ?_⟩
  have hd := (hcq.differentiableAt (by norm_num)).hasFDerivAt
  have hs : HasFDerivAt (fun q => star (v q : ℂ)) (Complex.conjCLE.toContinuousLinearMap.comp (fderiv ℝ (fun y => (v y : ℂ)) q)) q :=
    Complex.conjCLE.toContinuousLinearMap.hasFDerivAt.comp q hd
  have h3 : ∀ w, star (fderiv ℝ (fun y => (v y : ℂ)) q w) * v q + star (v q : ℂ) * fderiv ℝ (fun y => (v y : ℂ)) q w = 0 := fun w => by
    have h4 : HasFDerivAt (fun q => star (v q : ℂ) * v q) (0 : (Fin 3 → ℝ) →L[ℝ] ℂ) q :=
      (hasFDerivAt_const (1 : ℂ) q).congr_of_eventuallyEq (Eventually.of_forall fun q => star_mul_circle (v q))
    have h5 := congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T w) ((hs.mul hd).unique h4)
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul, ContinuousLinearMap.zero_apply] at h5
    have h6 : (Complex.conjCLE.toContinuousLinearMap.comp (fderiv ℝ (fun y => (v y : ℂ)) q)) w = star (fderiv ℝ (fun y => (v y : ℂ)) q w) := rfl
    rw [h6] at h5
    linear_combination h5
  refine ⟨fun k => 2 * (star (v q : ℂ) * fderiv ℝ (fun y => (v y : ℂ)) q (Pi.single k 1)).im, hcq.differentiableAt (by norm_num), fun k => ?_⟩
  set D := fderiv ℝ (fun y => (v y : ℂ)) q (Pi.single k 1) with hD
  have h7 : (star (v q : ℂ) * D).re = 0 := by
    have h8 := congrArg Complex.re (h3 (Pi.single k 1))
    rw [← hD] at h8
    simp only [Complex.add_re, Complex.mul_re, Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.zero_re] at h8 ⊢
    linarith
  have h9 : star (v q : ℂ) * D = Complex.I * (star (v q : ℂ) * D).im := by
    conv_lhs => rw [← Complex.re_add_im (star (v q : ℂ) * D), h7]
    push_cast; ring
  push_cast
  linear_combination (v q : ℂ) * h9 - D * star_mul_circle (v q)

end QOU.HyperbolicVolume.Neumann
