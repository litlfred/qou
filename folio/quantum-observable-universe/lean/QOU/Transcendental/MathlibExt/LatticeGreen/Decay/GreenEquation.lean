import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics
import Mathlib.LinearAlgebra.QuadraticForm.IsometryEquiv

/-!
# The Green equation, frames, and isotropic walks

`green` is the only solution of `∑ w(y) (f(x) - f(x + y)) = δ(x)` that tends to zero at infinity
(`eq_green_iff`). Every walk has a frame (`exists_frame`); for isotropic walks the length is
Euclidean (`tendsto_green_iso`).
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

/-- The integrand of the Green function is integrable over the zone in dimension at least three. -/
theorem integrableOn_green [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) (x : ι → ℤ) :
    IntegrableOn (fun θ => cos (dot x θ) / W.symb θ) (zone ι) := by
  refine (W.integrable_uncurry hd x).integral_prod_right.congr (ae_of_all _ fun θ => ?_)
  exact W.integral_exp_mul_cos x θ

/-- **The Green equation** `∑ w(y) (G(x) - G(x + y)) = δ(x)`. -/
theorem laplacian_green [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) (x : ι → ℤ) :
    ∑ y ∈ W.w.support, W.w y * (W.green x - W.green (x + y)) = if x = 0 then 1 else 0 := by
  have hi := W.integrableOn_green hd
  have h1 (y : ι → ℤ) : W.w y * (W.green x - W.green (x + y)) = ((2 * π) ^ Fintype.card ι)⁻¹ *
      ∫ θ in zone ι, W.w y * (cos (dot x θ) / W.symb θ - cos (dot (x + y) θ) / W.symb θ) := by
    rw [integral_const_mul, integral_sub (hi x) (hi (x + y)), green, green]; ring
  simp only [h1]
  rw [← Finset.mul_sum, ← integral_finset_sum _ fun y _ => Integrable.const_mul
    (f := fun θ => cos (dot x θ) / W.symb θ - cos (dot (x + y) θ) / W.symb θ)
    ((hi x).sub (hi (x + y))) _]
  have h2 (θ : ι → ℝ) (h0 : W.symb θ ≠ 0) :
      ∑ y ∈ W.w.support, W.w y * (cos (dot x θ) / W.symb θ - cos (dot (x + y) θ) / W.symb θ) =
        cos (dot x θ) := by
    have h3 := W.sum_neg fun y => W.w y * sin (dot y θ)
    simp only [W.symm, dot_neg, sin_neg, mul_neg, Finset.sum_neg_distrib] at h3
    have h4 : ∑ y ∈ W.w.support, W.w y * sin (dot y θ) = 0 := by linarith
    have h5 : ∑ y ∈ W.w.support,
        W.w y * (cos (dot x θ) / W.symb θ - cos (dot (x + y) θ) / W.symb θ) =
        (cos (dot x θ) * W.symb θ + sin (dot x θ) *
          ∑ y ∈ W.w.support, W.w y * sin (dot y θ)) / W.symb θ := by
      rw [eq_div_iff h0]
      conv_rhs => rw [symb]
      rw [Finset.sum_mul, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun y _ => ?_
      rw [dot_add, cos_add]
      field_simp; ring
    rw [h5, h4, mul_zero, add_zero, mul_div_cancel_right₀ _ h0]
  haveI : Nonempty ι := Fintype.card_pos_iff.1 (by omega)
  have h6 : ∀ᵐ θ : ι → ℝ ∂volume.restrict (zone ι), W.symb θ ≠ 0 := by
    refine (ae_restrict_iff' measurableSet_zone).2 ?_
    filter_upwards [(measure_eq_zero_iff_ae_notMem (μ := volume) (s := {(0 : ι → ℝ)})).1
      (measure_singleton _)] with θ h hθ
    exact (W.symb_pos hθ h).ne'
  rw [integral_congr_ae (h6.mono h2)]
  have h7 := congrArg Complex.re (integral_char x)
  have h8 : IntegrableOn (fun θ => Complex.exp ((dot x θ : ℝ) * Complex.I)) (zone ι) :=
    (Continuous.continuousOn (by fun_prop)).integrableOn_compact isCompact_zone
  have h9 : ∫ θ in zone ι, cos (dot x θ) =
      (∫ θ in zone ι, Complex.exp ((dot x θ : ℝ) * Complex.I)).re := by
    refine Eq.trans ?_ (integral_re h8)
    refine integral_congr_ae (ae_of_all _ fun θ => ?_)
    beta_reduce
    rw [RCLike.re_eq_complex_re, Complex.exp_ofReal_mul_I_re]
  rw [h9, h7]
  split_ifs
  · rw [show (2 * π : ℂ) ^ Fintype.card ι = (((2 * π) ^ Fintype.card ι : ℝ) : ℂ) by push_cast; rfl,
      Complex.ofReal_re, inv_mul_cancel₀ (by positivity)]
  · simp

/-- **Every walk has a frame.** -/
theorem exists_frame [DecidableEq ι] : Nonempty W.Frame := by
  let D (y : ι → ℤ) : (ι → ℝ) →ₗ[ℝ] ℝ := pairL (castVec y)
  let Q : QuadraticForm ℝ (ι → ℝ) :=
    ∑ y ∈ W.w.support, W.w y • QuadraticMap.linMulLin (D y) (D y)
  have hQ (θ : ι → ℝ) : Q θ = W.quad θ := by
    simp only [Q, QuadraticMap.sum_apply, QuadraticMap.smul_apply, QuadraticMap.linMulLin_apply,
      quad, smul_eq_mul]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [pow_two]; rfl
  obtain ⟨c, ⟨e⟩⟩ := QuadraticForm.equivalent_weightedSumSquares Q
  have he (θ : ι → ℝ) : W.quad θ = ∑ i, c i * e θ i ^ 2 := by
    rw [← hQ, ← e.map_app θ, QuadraticMap.weightedSumSquares_apply]
    exact Finset.sum_congr rfl fun i _ => by rw [smul_eq_mul, pow_two]
  have hc (i) : 0 < c i := by
    have h1 := W.quad_pos (θ := e.toLinearEquiv.symm (Pi.single i 1)) (by simp)
    rw [he] at h1
    have h2 : e (e.toLinearEquiv.symm (Pi.single i 1)) = Pi.single i 1 :=
      e.toLinearEquiv.apply_symm_apply _
    simpa [h2, Pi.single_apply] using h1
  let r : ι ≃ Fin (Module.finrank ℝ (ι → ℝ)) :=
    Fintype.equivFinOfCardEq (Module.finrank_fintype_fun_eq_card ℝ).symm
  let A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ) := (e.toLinearEquiv.trans
    (LinearEquiv.piCongrRight fun i => LinearEquiv.smulOfNeZero ℝ ℝ (√(c i))
      (sqrt_pos.2 (hc i)).ne')).trans (LinearEquiv.funCongrLeft ℝ ℝ r)
  refine ⟨⟨A, dualEquiv A, fun θ => ?_, pair_dualEquiv A⟩⟩
  have hA (i : ι) : A θ i = √(c (r i)) * e θ (r i) := rfl
  rw [he, sq, ← r.sum_comp]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [hA, mul_pow, sq_sqrt (hc _).le]

variable {W}

/-- **The Green function tends to zero at infinity** in dimension at least three. -/
theorem tendsto_green_zero [DecidableEq ι] (W : Walk ℝ ι) (hd : 3 ≤ Fintype.card ι) :
    Tendsto W.green cofinite (𝓝 0) := by
  obtain ⟨F⟩ := W.exists_frame
  have h1 : Tendsto (fun x => (F.rad x ^ (Fintype.card ι - 2))⁻¹) cofinite (𝓝 0) :=
    tendsto_inv_atTop_zero.comp ((tendsto_pow_atTop (by omega)).comp F.tendsto_rad)
  have h2 := h1.mul (F.tendsto_green hd)
  rw [zero_mul] at h2
  refine h2.congr' ?_
  filter_upwards [F.tendsto_rad.eventually_gt_atTop 0] with x hx
  rw [← mul_assoc, inv_mul_cancel₀ (by positivity), one_mul]

/-- **The Green function is the only solution of the Green equation that tends to zero.** -/
theorem eq_green_iff [DecidableEq ι] (W : Walk ℝ ι) (hd : 3 ≤ Fintype.card ι) (f : (ι → ℤ) → ℝ) :
    f = W.green ↔ (∀ x, ∑ y ∈ W.w.support, W.w y * (f x - f (x + y)) = if x = 0 then 1 else 0) ∧
      Tendsto f cofinite (𝓝 0) := by
  haveI : Nonempty ι := Fintype.card_pos_iff.1 (by omega)
  constructor
  · rintro rfl; exact ⟨W.laplacian_green hd, W.tendsto_green_zero hd⟩
  · rintro ⟨h1, h2⟩
    refine W.green_unique _ _ _ h1 (W.laplacian_green hd) fun a ha => ?_
    have h3 := (h2.sub (W.tendsto_green_zero hd)).abs
    rw [sub_zero, abs_zero] at h3
    have := h3.eventually_lt_const ha
    rw [eventually_cofinite] at this
    simpa using this

/-- **Isotropic walks:** if `∑ w(y) (y · θ)² = c |θ|²` then
`|x|^(d-2) G(x) → Γ(d/2 - 1) / (2 c π^(d/2))` with `|x|` the Euclidean length. -/
theorem tendsto_green_iso [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) {c : ℝ} (hc : 0 < c)
    (h : ∀ θ, W.quad θ = c * sq θ) :
    Tendsto (fun x => √(sq (castVec x)) ^ (Fintype.card ι - 2) * W.green x) cofinite
      (𝓝 (Gamma ((Fintype.card ι : ℝ) / 2 - 1) / (2 * c * π ^ ((Fintype.card ι : ℝ) / 2)))) := by
  have hs := sqrt_pos.2 hc
  obtain ⟨F, hA, hB⟩ : ∃ F : W.Frame, (∀ θ, F.A θ = √c • θ) ∧ ∀ x, F.B x = (√c)⁻¹ • x :=
    ⟨isoFrame (Units.mk0 (√c) hs.ne') (fun θ => by rw [Units.val_mk0, sq_sqrt hc.le, h]),
      fun _ => rfl, fun _ => rfl⟩
  have h1 := (F.tendsto_green hd).const_mul (√c ^ (Fintype.card ι - 2))
  have hdet : LinearMap.det ((F.A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)) :
      (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) = √c ^ Fintype.card ι := by
    have : ((F.A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)) : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) = √c • LinearMap.id :=
      LinearMap.ext hA
    rw [this, LinearMap.det_smul, LinearMap.det_id, mul_one, Module.finrank_fintype_fun_eq_card]
  have hrad (x : ι → ℤ) : √c * F.rad x = √(sq (castVec x)) := by
    rw [Frame.rad, hB, sq_smul, sqrt_mul (sq_nonneg _), sqrt_sq (inv_nonneg.2 hs.le),
      ← mul_assoc, mul_inv_cancel₀ hs.ne', one_mul]
  rw [hdet] at h1
  convert h1 using 1
  · funext x; rw [← hrad, mul_pow]; ring
  · congr 1
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (show 2 ≤ Fintype.card ι by omega)
    rw [abs_of_pos (by positivity)]
    have h2 : √c ^ Fintype.card ι = √c ^ (Fintype.card ι - 2) * c := by
      rw [hk, Nat.add_sub_cancel_left, pow_add, sq_sqrt hc.le]; ring
    rw [h2]
    field_simp

end Walk

end LatticeWalk.Decay
