import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone

/-!
# The stereographic images of closed curves in the 3-sphere

The stereographic image from `p`, in the hyperplane orthogonal to `p` (`flat`) and in `ℝ³` (`stereo`), its derivative, and the orientation
(`det4_frame`). The image of a closed curve that does not pass through `p` is a closed curve.

Archimedean step: T3 the derivative of the stereographic projection

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- The stereographic image in the hyperplane orthogonal to `p`. -/
noncomputable def flat (p x : E4) : E4 := (1 - dot4 p x)⁻¹ • (x - dot4 p x • p)

/-- The derivative of `flat p` in the direction `u`. -/
noncomputable def dflat (p x u : E4) : E4 := (1 - dot4 p x)⁻¹ • (u + dot4 p u • (flat p x - p))

section Points

variable {p x : E4} (hp : dot4 p p = 1) (hx : dot4 x x = 1) (hxp : x ≠ p)

include hp hx hxp

lemma one_sub_pos : 0 < 1 - dot4 p x := by
  have h1 : 0 < dot4 (x - p) (x - p) := by rw [dot4_eq]; exact real_inner_self_pos.2 (sub_ne_zero.2 hxp)
  have h2 : dot4 (x - p) (x - p) = dot4 x x - 2 * dot4 p x + dot4 p p := by simp only [dot4, PiLp.sub_apply]; ring
  rw [h2, hx, hp] at h1; linarith

lemma sub_eq_flat : x - p = (1 - dot4 p x) • (flat p x - p) := by
  rw [flat, smul_sub, smul_smul, mul_inv_cancel₀ (one_sub_pos hp hx hxp).ne', one_smul, sub_smul, one_smul]; abel

omit hx hxp in
lemma dot4_flat : dot4 (flat p x) p = 0 := by
  have : dot4 (flat p x) p = (1 - dot4 p x)⁻¹ * (dot4 p x - dot4 p x * dot4 p p) := by
    simp only [flat, dot4, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]; ring
  rw [this, hp]; ring

lemma vel_eq_flat (u : E4) : u = (1 - dot4 p x) • dflat p x u + (-dot4 p u) • (flat p x - p) := by
  rw [dflat, smul_smul, mul_inv_cancel₀ (one_sub_pos hp hx hxp).ne', one_smul, neg_smul]; abel

end Points

lemma hasDerivAt_flat {p : E4} {x : ℝ → E4} {x' : E4} {t : ℝ} (h : HasDerivAt x x' t) (h0 : 1 - dot4 p (x t) ≠ 0) :
    HasDerivAt (fun s => flat p (x s)) (dflat p (x t) x') t := by
  have h1 : HasDerivAt (fun s => dot4 p (x s)) (dot4 p x') t :=
    (hasDerivAt_dot4 (hasDerivAt_const t p) h).congr_deriv (by simp [dot4])
  refine (((h1.const_sub 1).inv h0).smul (h.sub (h1.smul_const p))).congr_deriv ?_
  ext i
  simp only [dflat, flat, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, Pi.inv_apply, Pi.sub_apply]
  field_simp
  ring

/-- The point of the curve on the sphere. -/
lemma dot4_v (x : S3) : dot4 x.v x.v = 1 := by rw [dot4_eq, real_inner_self_eq_norm_sq, x.norm_v, one_pow]

lemma v_ne {x y : S3} (h : x ≠ y) : x.v ≠ y.v := fun e => h (S3.ext e)

/-- A closed curve in `S³` as a curve in `ℝ⁴`. -/
lemma ClosedCurve.closed4 {a : ℝ} {γ : ℝ → S3} (h : ClosedCurve a γ) : Closed4 a fun s => (γ s).v :=
  ⟨h.nonneg, h.cont, by rw [h.closed], h.ex⟩

lemma continuousOn_flat {p : E4} {x : ℝ → E4} {S : Set ℝ} (h : ContinuousOn x S) (h0 : ∀ s ∈ S, 1 - dot4 p (x s) ≠ 0) :
    ContinuousOn (fun s => flat p (x s)) S := by
  have c : ContinuousOn (fun s => dot4 p (x s)) S := continuous_dot4.comp_continuousOn (f := fun s => (p, x s)) (continuousOn_const.prodMk h)
  exact ((continuousOn_const.sub c).inv₀ h0).smul (h.sub (c.smul continuousOn_const))

/-- The stereographic image of a closed curve is a closed curve. -/
lemma ClosedCurve.flat {a : ℝ} {γ : ℝ → S3} (h : ClosedCurve a γ) {p : S3} (hp : ∀ s ∈ Icc 0 a, γ s ≠ p) :
    Closed4 a fun s => S3.flat p.v (γ s).v := by
  have h0 : ∀ s ∈ Icc 0 a, 1 - dot4 p.v (γ s).v ≠ 0 := fun s hs => (one_sub_pos (dot4_v p) (dot4_v _) (v_ne (hp s hs))).ne'
  have hc := continuousOn_flat (p := p.v) h.cont h0
  obtain ⟨C, hC, B, hB⟩ := h.ex
  have hw : ContinuousOn (fun s => (1 - dot4 p.v (γ s).v)⁻¹) (Icc 0 a) := (continuousOn_const.sub
    (continuous_dot4.comp_continuousOn (f := fun s => (p.v, (γ s).v)) (continuousOn_const.prodMk h.cont))).inv₀ h0
  obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn hw
  obtain ⟨N, hN⟩ := isCompact_Icc.exists_bound_of_continuousOn (hc.sub (continuousOn_const (c := p.v)))
  refine ⟨h.nonneg, hc, by rw [h.closed], C, hC, M * (B + B * N), fun t ht => ?_⟩
  obtain ⟨h1, h2⟩ := hB t ht
  have ht' := Ioo_subset_Icc_self ht.1
  have h3 := hasDerivAt_flat (p := p.v) h1.hasDerivAt (h0 t ht')
  refine ⟨h3.differentiableAt, ?_⟩
  rw [h3.deriv, dflat, norm_smul]
  have h4 : ‖dot4 p.v (deriv (fun s => (γ s).v) t)‖ ≤ B := by
    rw [dot4_eq]; exact (norm_inner_le_norm _ _).trans (by rw [p.norm_v, one_mul]; exact h2)
  have hB0 : 0 ≤ B := (norm_nonneg _).trans h2
  refine mul_le_mul (hM t ht') ((norm_add_le _ _).trans (add_le_add h2 ?_)) (norm_nonneg _) ((norm_nonneg _).trans (hM t ht'))
  rw [norm_smul]
  exact mul_le_mul h4 (hN t ht') (norm_nonneg _) hB0

/-- Left translation takes `ℝ³` to the hyperplane orthogonal to `p`. -/
lemma flat_eq_frame (p x : S3) : flat p.v x.v = frame (-p.v) (WithLp.toLp 2 (stereo p x)) := by
  have hp : ‖-p.v‖ = 1 := by rw [norm_neg, p.norm_v]
  have e : WithLp.toLp 2 (stereo p x) = (1 - dot4 p.v x.v)⁻¹ • comp (-p.v) x.v := by
    ext i
    change stereo p x i = _
    simp only [stereo, dot4_eq, PiLp.smul_apply, smul_eq_mul, div_eq_inv_mul]
  rw [e, map_smul, frame_comp hp, flat, inner_neg_left, neg_smul, smul_neg, neg_neg, dot4_eq]

/-- The coordinates in the hyperplane orthogonal to `p`. -/
noncomputable def coordL (p : E4) : E4 →L[ℝ] (Fin 3 → ℝ) :=
  (PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin 3 => ℝ).toContinuousLinearMap.comp (comp (-p)).toContinuousLinearMap

lemma stereo_eq (p x : S3) : stereo p x = coordL p.v (flat p.v x.v) := by
  have hp : ‖-p.v‖ = 1 := by rw [norm_neg, p.norm_v]
  change _ = WithLp.ofLp (comp (-p.v) (flat p.v x.v))
  rw [flat_eq_frame, comp_frame hp]
  rfl

/-- The derivative of the stereographic image. -/
lemma hasDerivAt_stereo {p : S3} {γ : ℝ → S3} {t : ℝ} {v : E4} (h : HasDerivAt (fun s => flat p.v (γ s).v) v t) :
    HasDerivAt (fun s => stereo p (γ s)) (coordL p.v v) t := by
  simp only [stereo_eq]
  exact (coordL p.v).hasFDerivAt.comp_hasDerivAt t h

/-- The stereographic image of a closed curve in `ℝ³`. -/
lemma ClosedCurve.stereo {a : ℝ} {γ : ℝ → S3} (h : ClosedCurve a γ) {p : S3} (hp : ∀ s ∈ Icc 0 a, γ s ≠ p) :
    MathlibExt.GaussLinking.ClosedCurve a fun s => S3.stereo p (γ s) := by
  have h1 := h.flat hp
  obtain ⟨C, hC, B, hB⟩ := h1.ex
  refine ⟨h.nonneg, ?_, by rw [h.closed], C, hC, ‖coordL p.v‖ * B, fun t ht => ?_⟩
  · simp only [stereo_eq]
    exact (coordL p.v).continuous.comp_continuousOn h1.cont
  · obtain ⟨h2, h3⟩ := hB t ht
    have h4 := hasDerivAt_stereo h2.hasDerivAt
    exact ⟨h4.differentiableAt, h4.deriv ▸ (ContinuousLinearMap.le_opNorm _ _).trans (mul_le_mul_of_nonneg_left h3 (norm_nonneg _))⟩

/-- A derivative of a curve in the hyperplane orthogonal to `p` is in the hyperplane. -/
lemma frame_coordL {p : S3} {v : E4} (h : dot4 v p.v = 0) : frame (-p.v) (WithLp.toLp 2 (coordL p.v v)) = v := by
  have hp : ‖-p.v‖ = 1 := by rw [norm_neg, p.norm_v]
  change frame (-p.v) (comp (-p.v) v) = v
  rw [frame_comp hp, inner_neg_left, real_inner_comm, ← dot4_eq, h, neg_zero, zero_smul, sub_zero]

/-- Left translation preserves the orientation. -/
lemma det4_frame {p : E4} (hp : dot4 p p = 1) (w u v : T3) :
    det4 (frame (-p) w) p (frame (-p) u) (frame (-p) v) = triple u v w := by
  have e : det4 (frame (-p) w) p (frame (-p) u) (frame (-p) v) = dot4 p p ^ 2 * triple u v w := by
    simp [det4, frame, triple, dot4]; ring
  rw [e, hp, one_pow, one_mul]

end QOU.FluidDynamics.S3
