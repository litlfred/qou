import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.ExistsConjUi

/-!
# The end of a lift determines the degrees of the loop: `exists_frame_loop`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `exists_frame_loop`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A loop of unit imaginary quaternions `g (t)` lifts to a loop of rotations that take `i` to `g (t)`. -/
lemma exists_frame_loop {g : ℝ → ℍ[ℝ]} (hc : Continuous g) (hg : ∀ t, IsUI (g t)) (hp : ∀ t, g (t + 1) = g t) :
    ∃ v : ℝ → UQ, Continuous v ∧ (∀ t, v (t + 1) = v t) ∧ ∀ t, (v t : ℍ[ℝ]) * ui = g t * v t := by
  obtain ⟨W, cW, -, W1, W0, WG⟩ := exists_lift_homotopy (w := fun _ => 1) (G := fun _ => g 0) continuous_const (fun _ _ => rfl) (fun _ => norm_one)
    (H := fun q => g q.1) (hc.comp continuous_fst) (fun _ _ _ => rfl) (fun _ => (hg _).unit) (fun _ => (hg _).sq) fun x => by rw [one_mul, mul_one]
  let q : ℝ → ℍ[ℝ] := fun t => W (t, 0)
  have cq : Continuous q := cW.comp (continuous_id.prodMk continuous_const)
  have g1 : g 1 = g 0 := by simpa using hp 0
  have c1 : q 1 * g 0 = g 0 * q 1 := by
    have := WG 1 (right_mem_Icc.2 zero_le_one) 0
    rwa [show g ((1 : ℝ), (0 : E3)).1 = g 0 from g1] at this
  obtain ⟨γ, hγ⟩ : ∃ γ : ℝ, q 1 = circ (cos γ) (sin γ) (g 0) := by
    have e := (hg 0).eq_circ c1
    have n : (q 1).re ^ 2 + (-(q 1 * g 0).re) ^ 2 = 1 := by
      have a := normSq_coord (q 1)
      have b := (hg 0).sq_sum
      have g00 : (g 0).re = 0 := (hg 0).im
      rw [show ‖q 1‖ = 1 from W1 _, e] at a
      simp only [circ, Quaternion.re_add, Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add, Quaternion.re_smul, Quaternion.imI_smul,
        Quaternion.imJ_smul, Quaternion.imK_smul, Quaternion.re_one, Quaternion.imI_one, Quaternion.imJ_one, Quaternion.imK_one, g00, smul_eq_mul] at a
      linear_combination -a - (-(q 1 * g 0).re) ^ 2 * b
    obtain ⟨a, ψ, -, -, h⟩ := exists_angle (α := fun _ => (q 1).re) (β := fun _ => -(q 1 * g 0).re) continuous_const continuous_const (fun _ _ => rfl)
      (fun _ _ => rfl) fun _ => n
    exact ⟨_, by rw [← (h 0).1, ← (h 0).2]; exact e⟩
  obtain ⟨h, hh⟩ := exists_conj_ui (hg 0)
  let e : ℝ → ℍ[ℝ] := fun t => circ (cos (-(γ * t))) (sin (-(γ * t))) (g 0)
  have ce : Continuous e := ((continuous_cos.comp (continuous_const.mul continuous_id).neg).smul continuous_const).add
    ((continuous_sin.comp (continuous_const.mul continuous_id).neg).smul continuous_const)
  have u : ∀ t, ‖q t * e t‖ = 1 := fun t => by
    rw [norm_mul, show ‖q t‖ = 1 from W1 _, norm_circ (hg 0).im (hg 0).unit (cos_sq_add_sin_sq _), one_mul]
  let V : ℝ → UQ := fun t => toUQ (q t * e t) (u t) * h
  have cV : Continuous V := ((cq.mul ce).subtype_mk _).mul continuous_const
  have V01 : V 0 = V 1 := by
    have : q 0 * e 0 = q 1 * e 1 := by
      rw [hγ, show q 0 = 1 from W0 0]
      simp only [e]
      rw [circ_mul (hg 0).sq, mul_zero, neg_zero, mul_one, cos_zero, sin_zero, cos_neg, sin_neg,
        show cos γ * cos γ - sin γ * -sin γ = 1 by linear_combination cos_sq_add_sin_sq γ, show sin γ * cos γ + cos γ * -sin γ = 0 by ring, one_mul]
    simp only [V, toUQ, this]
  refine ⟨fun t => V (Int.fract t), ContinuousOn.comp_fract'' cV.continuousOn V01, fun t => by simp only [Int.fract_add_one], fun t => ?_⟩
  have gt : g t = g (Int.fract t) := by
    have : Function.Periodic g 1 := hp
    rw [Int.fract]; simpa using (this.sub_int_mul_eq ⌊t⌋ (x := t)).symm
  have a := WG (Int.fract t) ⟨Int.fract_nonneg _, (Int.fract_lt_one t).le⟩ 0
  have b : e (Int.fract t) * g 0 = g 0 * e (Int.fract t) := circ_comm _ _ _
  rw [gt]
  show q _ * e _ * (h : ℍ[ℝ]) * ui = g _ * (q _ * e _ * h)
  calc _ = q (Int.fract t) * (e (Int.fract t) * g 0) * h := by rw [mul_assoc, hh]; noncomm_ring
    _ = q (Int.fract t) * g 0 * e (Int.fract t) * h := by rw [b]; noncomm_ring
    _ = _ := by rw [show q (Int.fract t) * g 0 = g (Int.fract t) * q (Int.fract t) from a]; noncomm_ring

end QOU.TripleLinking
