import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift.ExistsAngle
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift.ExistsLiftHomotopy

/-!
# Homotopies of maps into the 2-sphere lift to the 3-sphere: `sphDeg_of_homotopic`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift`.

Archimedean step: T2 `sphDeg_of_homotopic`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The indeterminacy of Pontryagin's invariant.** If `w G w̄` is homotopic to `G`, then the degree of `w` is `2 (a·p)` for integers `a`. -/
theorem sphDeg_of_homotopic {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : SphMap G p) {w : E3 → ℍ[ℝ]} (hw : ContDiff ℝ 1 w) (pw : IsPer w)
    (w1 : ∀ x, ‖w x‖ = 1) {H : ℝ × E3 → ℍ[ℝ]} (hH : Continuous H) (pH : ∀ t, IsPer fun x => H (t, x)) (H1 : ∀ q, ‖H q‖ = 1)
    (H2 : ∀ q, H q * H q = -1) (h0 : ∀ x, w x * G x = H (0, x) * w x) (h1 : ∀ x, H (1, x) = G x) :
    ∃ a : Fin 3 → ℤ, sphDeg w = 2 * ∑ i, (a i : ℝ) * p i := by
  obtain ⟨W, cW, pW, W1, W0, WG⟩ := exists_lift_homotopy hw.continuous pw w1 hH pH H1 H2 h0
  replace WG := WG 1 (right_mem_Icc.2 zero_le_one)
  simp only [h1] at WG
  let v : E3 → ℍ[ℝ] := fun x => W (1, x)
  have cv : Continuous v := cW.comp (continuous_const.prodMk continuous_id)
  have cG := h.smooth.continuous
  have ev : ∀ x, v x = circ (v x).re (-(v x * G x).re) (G x) := fun x => eq_circ_of_comm (IsRegular.of_ne_zero two_ne_zero) (h.im x) (h.perp x).1 (WG x)
  have n : ∀ x, (v x).re ^ 2 + (-(v x * G x).re) ^ 2 = 1 := fun x => by
    have e := normSq_coord (v x)
    have g := (h.perp x).1
    have g0 : (G x).re = 0 := h.im x
    rw [show ‖v x‖ = 1 from W1 _, ev x] at e
    simp only [circ, Quaternion.re_add, Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add, Quaternion.re_smul, Quaternion.imI_smul,
      Quaternion.imJ_smul, Quaternion.imK_smul, Quaternion.re_one, Quaternion.imI_one, Quaternion.imJ_one, Quaternion.imK_one, g0, smul_eq_mul] at e
    linear_combination -e - (-(v x * G x).re) ^ 2 * g
  obtain ⟨a, ψ, cψ, pψ, hψ⟩ := exists_angle (Quaternion.continuous_re.comp cv) (Quaternion.continuous_re.comp (cv.mul cG)).neg
    (fun x i => by simp only [Function.comp, v, pW 1 x i]) (fun x i => by simp only [Function.comp, Pi.neg_apply, Pi.mul_apply, v, pW 1 x i, h.per x i]) n
  refine ⟨a, ?_⟩
  rw [← sphDeg_expMap h a]
  let K : ℝ × E3 → ℍ[ℝ] := fun q => circ (cos (linAng a q.2 + (1 - q.1) * ψ q.2)) (sin (linAng a q.2 + (1 - q.1) * ψ q.2)) (G q.2)
  have cA : Continuous fun q : ℝ × E3 => linAng a q.2 + (1 - q.1) * ψ q.2 :=
    ((contDiff_linAng a).continuous.comp continuous_snd).add ((continuous_const.sub continuous_fst).mul (cψ.comp continuous_snd))
  have cK : Continuous K := ((continuous_cos.comp cA).smul continuous_const).add ((continuous_sin.comp cA).smul (cG.comp continuous_snd))
  have K1 : ∀ q, ‖K q‖ = 1 := fun q => norm_circ (h.im _) (h.unit _) (cos_sq_add_sin_sq _)
  have K0 : ∀ x, K (0, x) = v x := fun x => by
    rw [ev x]; simp only [K, sub_zero, one_mul]; rw [← (hψ x).1, ← (hψ x).2]; rfl
  refine sphDeg_homotopy hw (contDiff_expMap a h.smooth) (H := fun q => W q * (star (v q.2) * K q))
    (cW.mul ((cv.comp continuous_snd).star.mul cK)) (fun t x i => ?_) (fun q => ?_) (fun x => ?_) fun x => ?_
  · simp only [K, v, pW _ x i, h.per x i, pψ x i, linAng_add_single, add_right_comm _ ((a i : ℝ) * (2 * π)), cos_add_int_mul_two_pi, sin_add_int_mul_two_pi]
  · rw [norm_mul, norm_mul, norm_star, W1, K1, show ‖v q.2‖ = 1 from W1 _]; norm_num
  · simp only [K0, W0]; rw [star_mul_self_of_norm (W1 _), mul_one]
  · show v x * (star (v x) * K (1, x)) = _
    rw [← mul_assoc, mul_star_self_of_norm (W1 _), one_mul]
    simp only [K, sub_self, zero_mul, add_zero]; rfl

end QOU.TripleLinking
