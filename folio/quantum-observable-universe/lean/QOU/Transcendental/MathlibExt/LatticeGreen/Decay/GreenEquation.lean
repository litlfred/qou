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

variable (W : Walk ι)

/-- The integrand of the Green function is integrable over the zone in dimension at least three. -/
theorem integrableOn_green [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) (x : ι → ℤ) :
    IntegrableOn (fun θ => cos (dot x θ) / W.symb θ) (zone ι) := by
  refine (W.integrable_uncurry hd x).integral_prod_right.congr (ae_of_all _ fun θ => ?_)
  exact W.integral_exp_mul_cos x θ

theorem dot_add (x y : ι → ℤ) (θ : ι → ℝ) : dot (x + y) θ = dot x θ + dot y θ := by
  simp [dot, add_mul, Finset.sum_add_distrib]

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
  have h8 : IntegrableOn (fun θ => Complex.exp (dot x θ * Complex.I)) (zone ι) :=
    (Continuous.continuousOn (by fun_prop)).integrableOn_compact isCompact_zone
  have h9 : ∫ θ in zone ι, cos (dot x θ) =
      (∫ θ in zone ι, Complex.exp (dot x θ * Complex.I)).re := by
    refine Eq.trans ?_ (integral_re h8)
    refine integral_congr_ae (ae_of_all _ fun θ => ?_)
    beta_reduce
    rw [RCLike.re_eq_complex_re, Complex.exp_ofReal_mul_I_re]
  rw [h9, h7]
  split_ifs
  · rw [show (2 * π : ℂ) ^ Fintype.card ι = (((2 * π) ^ Fintype.card ι : ℝ) : ℂ) by push_cast; rfl,
      Complex.ofReal_re, inv_mul_cancel₀ (by positivity)]
  · simp

omit [Fintype ι] in
/-- **Maximum principle.** A function that is harmonic for the walk and tends to zero at infinity
is at most zero. -/
theorem harmonic_le_zero [Nonempty ι] (f : (ι → ℤ) → ℝ)
    (hf : ∀ x, ∑ y ∈ W.w.support, W.w y * (f x - f (x + y)) = 0)
    (h0 : Tendsto f cofinite (𝓝 0)) (x : ι → ℤ) : f x ≤ 0 := by
  by_contra hx
  push_neg at hx
  have hfin : {z | f x ≤ f z}.Finite := by
    have := h0.eventually_lt_const hx
    rw [eventually_cofinite] at this
    simpa using this
  obtain ⟨m, hm, hmax⟩ := hfin.exists_maximalFor f _ ⟨x, le_refl (f x)⟩
  have hmax' (z : ι → ℤ) : f z ≤ f m := by
    by_contra hz
    push_neg at hz
    exact absurd (hmax (le_trans (show f x ≤ f m from hm) hz.le) hz.le) (not_le.2 hz)
  have hstep (z : ι → ℤ) (hz : f z = f m) (y : ι → ℤ) (hy : y ∈ W.w.support) :
      f (z + y) = f m := by
    have h1 := (Finset.sum_eq_zero_iff_of_nonneg fun y _ => mul_nonneg (W.nonneg y)
      (by rw [hz]; linarith [hmax' (z + y)])).1 (hf z) y hy
    have := (mul_eq_zero.1 h1).resolve_left (W.w_pos hy).ne'
    linarith
  have hsub (y : ι → ℤ) : ∀ z, f z = f m ↔ f (z + y) = f m := W.forall_of_support
    { carrier := {y | ∀ z, f z = f m ↔ f (z + y) = f m}
      zero_mem' := by simp
      add_mem' := fun {a b} ha hb z => by rw [ha z, hb (z + a), add_assoc]
      neg_mem' := fun {a} ha z => by rw [ha (z + -a), neg_add_cancel_right] }
    (fun y hy z => ⟨fun h => hstep z h y hy, fun h => by
      have := hstep (z + y) h (-y) (by simpa [W.symm] using hy)
      rwa [add_neg_cancel_right] at this⟩) y
  have hall : {z | f x ≤ f z} = univ := eq_univ_of_forall fun z => by
    have := (hsub (z - m) m).1 rfl
    rw [add_sub_cancel] at this
    exact (show f x ≤ f m from hm).trans this.ge
  rw [hall] at hfin
  haveI : Finite (ι → ℤ) := finite_univ_iff.1 hfin
  exact not_finite (ι → ℤ)

/-- **Uniqueness.** The Green equation has at most one solution that tends to zero at infinity. -/
theorem green_unique [Nonempty ι] [DecidableEq ι] (f g : (ι → ℤ) → ℝ)
    (hf : ∀ x, ∑ y ∈ W.w.support, W.w y * (f x - f (x + y)) = if x = 0 then 1 else 0)
    (hg : ∀ x, ∑ y ∈ W.w.support, W.w y * (g x - g (x + y)) = if x = 0 then 1 else 0)
    (hf0 : Tendsto f cofinite (𝓝 0)) (hg0 : Tendsto g cofinite (𝓝 0)) : f = g := by
  have key (f g : (ι → ℤ) → ℝ)
      (hf : ∀ x, ∑ y ∈ W.w.support, W.w y * (f x - f (x + y)) = if x = 0 then 1 else 0)
      (hg : ∀ x, ∑ y ∈ W.w.support, W.w y * (g x - g (x + y)) = if x = 0 then 1 else 0)
      (hf0 : Tendsto f cofinite (𝓝 0)) (hg0 : Tendsto g cofinite (𝓝 0)) (x) : f x ≤ g x := by
    have := W.harmonic_le_zero (fun x => f x - g x) (fun x => by
      rw [← sub_self (if x = 0 then (1 : ℝ) else 0)]
      nth_rewrite 1 [← hf x]
      rw [← hg x, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun y _ => by ring) (by simpa using hf0.sub hg0) x
    linarith
  exact funext fun x => le_antisymm (key f g hf hg hf0 hg0 x) (key g f hg hf hg0 hf0 x)

/-- The pairing as a linear functional. -/
def pairL (x : ι → ℝ) : (ι → ℝ) →ₗ[ℝ] ℝ where
  toFun := pair x
  map_add' u v := by simp [pair, mul_add, Finset.sum_add_distrib]
  map_smul' c u := pair_smul_right c x u

theorem pair_basis [DecidableEq ι] (x : ι → ℝ) (f : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) (v : ι → ℝ) :
    pair (fun j => pair x (f (Pi.single j 1))) v = pair x (f v) := by
  have h := LinearMap.pi_apply_eq_sum_univ ((pairL x).comp f) v
  refine Eq.trans ?_ h.symm
  refine Finset.sum_congr rfl fun j _ => ?_
  have e : (Pi.single j 1 : ι → ℝ) = fun k => if j = k then 1 else 0 := by
    funext k; simp [Pi.single_apply, eq_comm]
  rw [smul_eq_mul, mul_comm, ← e]
  rfl

theorem pair_single [DecidableEq ι] (x : ι → ℝ) (i : ι) : pair x (Pi.single i 1) = x i := by
  simp [pair, Pi.single_apply]

/-- The dual of a linear automorphism of `ℝ^d` for the standard pairing. -/
def dualEquiv [DecidableEq ι] (A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)) : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ) where
  toFun x i := pair x (A.symm (Pi.single i 1))
  invFun x i := pair x (A (Pi.single i 1))
  map_add' x y := by ext i; simp [pair, add_mul, Finset.sum_add_distrib]
  map_smul' c x := by ext i; simp [pair, Finset.mul_sum, mul_assoc]
  left_inv x := by
    funext i
    have h := pair_basis x A.symm.toLinearMap (A (Pi.single i 1))
    simp only [LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, pair_single] at h
    exact h
  right_inv x := by
    funext i
    have h := pair_basis x A.toLinearMap (A.symm (Pi.single i 1))
    simp only [LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply, pair_single] at h
    exact h

theorem pair_dualEquiv [DecidableEq ι] (A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)) (x θ : ι → ℝ) :
    pair (dualEquiv A x) (A θ) = pair x θ := by
  have h := pair_basis x A.symm.toLinearMap (A θ)
  simpa only [LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply] using h

/-- **Every walk has a frame.** -/
theorem exists_frame [DecidableEq ι] : Nonempty W.Frame := by
  let D (y : ι → ℤ) : (ι → ℝ) →ₗ[ℝ] ℝ := pairL (toReal y)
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
theorem tendsto_green_zero [DecidableEq ι] (W : Walk ι) (hd : 3 ≤ Fintype.card ι) :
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
theorem eq_green_iff [DecidableEq ι] (W : Walk ι) (hd : 3 ≤ Fintype.card ι) (f : (ι → ℤ) → ℝ) :
    f = W.green ↔ (∀ x, ∑ y ∈ W.w.support, W.w y * (f x - f (x + y)) = if x = 0 then 1 else 0) ∧
      Tendsto f cofinite (𝓝 0) := by
  haveI : Nonempty ι := Fintype.card_pos_iff.1 (by omega)
  constructor
  · rintro rfl; exact ⟨W.laplacian_green hd, W.tendsto_green_zero hd⟩
  · rintro ⟨h1, h2⟩
    exact W.green_unique _ _ h1 (W.laplacian_green hd) h2 (W.tendsto_green_zero hd)

/-- The frame of an isotropic walk: `∑ w(y) (y · θ)² = c |θ|²`. -/
noncomputable def isoFrame {c : ℝ} (hc : 0 < c) (h : ∀ θ, W.quad θ = c * sq θ) : W.Frame where
  A := LinearEquiv.smulOfNeZero ℝ _ (√c) (sqrt_pos.2 hc).ne'
  B := (LinearEquiv.smulOfNeZero ℝ _ (√c) (sqrt_pos.2 hc).ne').symm
  quad_eq θ := by
    rw [h]
    change _ = sq (√c • θ)
    rw [sq_smul, sq_sqrt hc.le]
  pair_eq x θ := by
    change pair ((√c)⁻¹ • x) (√c • θ) = _
    rw [pair_smul_left, pair_smul_right, ← mul_assoc, inv_mul_cancel₀ (sqrt_pos.2 hc).ne', one_mul]

/-- **Isotropic walks:** if `∑ w(y) (y · θ)² = c |θ|²` then
`|x|^(d-2) G(x) → Γ(d/2 - 1) / (2 c π^(d/2))` with `|x|` the Euclidean length. -/
theorem tendsto_green_iso [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) {c : ℝ} (hc : 0 < c)
    (h : ∀ θ, W.quad θ = c * sq θ) :
    Tendsto (fun x => √(sq (toReal x)) ^ (Fintype.card ι - 2) * W.green x) cofinite
      (𝓝 (Gamma ((Fintype.card ι : ℝ) / 2 - 1) / (2 * c * π ^ ((Fintype.card ι : ℝ) / 2)))) := by
  have hs := sqrt_pos.2 hc
  have h1 := ((isoFrame hc h).tendsto_green hd).const_mul (√c ^ (Fintype.card ι - 2))
  have hdet : LinearMap.det (((isoFrame hc h).A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)) :
      (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) = √c ^ Fintype.card ι := by
    have : (((isoFrame hc h).A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)) : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) =
        √c • LinearMap.id := rfl
    rw [this, LinearMap.det_smul, LinearMap.det_id, mul_one, Module.finrank_fintype_fun_eq_card]
  have hrad (x : ι → ℤ) : √c * (isoFrame hc h).rad x = √(sq (toReal x)) := by
    have : (isoFrame hc h).B (toReal x) = (√c)⁻¹ • toReal x := rfl
    rw [Frame.rad, this, sq_smul, sqrt_mul (sq_nonneg _), sqrt_sq (inv_nonneg.2 hs.le),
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
