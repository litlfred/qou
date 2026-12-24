import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkInvariants
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Angle

/-!
# Small rings are knots

The image in the 3-sphere of an ellipse of the 3-space is a knot (`knot_ring`).

-- Ref: J. Milnor, *Link groups*, §2 (meridians).
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma frame_indep {T N M : E3} (h : det3 T N M ≠ 0) {a b : ℝ} (e : a • N + b • M = 0) : a = 0 ∧ b = 0 := by
  have e1 : a * det3 T N M = det3 T (a • N + b • M) M := by simp [det3]; ring
  have e2 : b * det3 T N M = det3 T N (a • N + b • M) := by simp [det3]; ring
  rw [e] at e1 e2
  exact ⟨(mul_eq_zero.1 (e1.trans (by simp [det3]))).resolve_right h, (mul_eq_zero.1 (e2.trans (by simp [det3]))).resolve_right h⟩

/-- **A ring is a knot.** -/
theorem knot_ring (p : S3) (x₀ : E3) {T N M : E3} (h : det3 T N M ≠ 0) {ρ : ℝ} (hρ : 0 < ρ) : Knot fun s => unst p (ring3 x₀ N M ρ s) := by
  have sm : ContDiff ℝ 1 (ring3 x₀ N M ρ) := (contDiff_ring3 _ _ _).comp (contDiff_prodMk_right ρ)
  have sv : ContDiff ℝ 1 fun s => (unst p (ring3 x₀ N M ρ s)).v := (contDiff_unstV p.v).comp sm
  refine ⟨sv, fun s => ?_, fun s e => ?_, fun s hs t ht e => ?_⟩
  · have : ring3 x₀ N M ρ (s + 1) = ring3 x₀ N M ρ s := by
      rw [ring3, ring3, show π + 2 * π * (s + 1) = π + 2 * π * s + 2 * π by ring, cos_add_two_pi, sin_add_two_pi]
    simp only [this]
  · have d1 := (sv.differentiable le_rfl s).hasDerivAt
    rw [e] at d1
    have d2 := ((contDiffAt_stE (n := 1) (one_sub_inner_ne.1 (unst_ne p (ring3 x₀ N M ρ s)))).differentiableAt le_rfl).hasFDerivAt.comp_hasDerivAt s d1
    have e1 : (stE p.v ∘ fun s => (unst p (ring3 x₀ N M ρ s)).v) = ring3 x₀ N M ρ := funext fun s => stereo_unst p _
    rw [e1, map_zero] at d2
    have a : HasDerivAt (fun s : ℝ => π + 2 * π * s) (2 * π) s := by simpa using ((hasDerivAt_id s).const_mul (2 * π)).const_add π
    have d3 : HasDerivAt (ring3 x₀ N M ρ) ((ρ * (-sin (π + 2 * π * s) * (2 * π))) • N + (ρ * (cos (π + 2 * π * s) * (2 * π))) • M) s := by
      have := (((a.cos.const_mul ρ).smul_const N).const_add x₀).add ((a.sin.const_mul ρ).smul_const M)
      exact this
    obtain ⟨h1, h2⟩ := frame_indep h (d3.unique d2)
    have hp := pi_pos
    have s0 : sin (π + 2 * π * s) = 0 := by simpa [hρ.ne', hp.ne'] using h1
    have c0 : cos (π + 2 * π * s) = 0 := by simpa [hρ.ne', hp.ne'] using h2
    have := cos_sq_add_sin_sq (π + 2 * π * s)
    rw [s0, c0] at this; norm_num at this
  · have e' := congrArg (stereo p) e
    simp only [stereo_unst, ring3] at e'
    have e2 : (ρ * (cos (π + 2 * π * s) - cos (π + 2 * π * t))) • N + (ρ * (sin (π + 2 * π * s) - sin (π + 2 * π * t))) • M = 0 := by
      rw [← sub_eq_zero] at e'
      rw [← e']; module
    obtain ⟨h1, h2⟩ := frame_indep h e2
    have hc : cos (π + 2 * π * s) = cos (π + 2 * π * t) := sub_eq_zero.1 ((mul_eq_zero.1 h1).resolve_left hρ.ne')
    have hs' : sin (π + 2 * π * s) = sin (π + 2 * π * t) := sub_eq_zero.1 ((mul_eq_zero.1 h2).resolve_left hρ.ne')
    obtain ⟨k, hk⟩ := Real.Angle.angle_eq_iff_two_pi_dvd_sub.1 (Real.Angle.cos_sin_inj hc hs')
    have k1 : s - t = k := by
      have : 2 * π * (s - t - k) = 0 := by linear_combination hk
      linarith [(mul_eq_zero.1 this).resolve_left (by positivity)]
    have k2 : (k : ℝ) < 1 := by linarith [hs.2, ht.1]
    have k3 : (-1 : ℝ) < k := by linarith [hs.1, ht.2]
    have k0 : k = 0 := by
      have a1 : k < 1 := by exact_mod_cast k2
      have a2 : -1 < k := by exact_mod_cast k3
      omega
    rw [k0, Int.cast_zero] at k1; linarith

end QOU.TripleLinking
