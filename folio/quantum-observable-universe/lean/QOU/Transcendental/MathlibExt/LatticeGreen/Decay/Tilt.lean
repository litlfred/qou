import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform

/-!
# Tilted Fourier coefficients and the heat kernel of a walk

The Fourier coefficients of `exp p`, for a Laurent polynomial `p`, can be read off on every torus
`|z_i| = exp l_i` (`integral_exp_tilt_eq`). For the heat kernel of a symmetric walk on `ℤ^d` this
gives the exponential bound `Walk.abs_heat_le`.
-/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- The pairing of a lattice vector with an angle. -/
def dot (y : ι → ℤ) (θ : ι → ℝ) : ℝ := ∑ i, y i * θ i

/-- The Brillouin zone `[-π, π]^d`. -/
def zone (ι : Type*) [Fintype ι] : Set (ι → ℝ) := Set.pi Set.univ fun _ => Set.Icc (-π) π

theorem isCompact_zone : IsCompact (zone ι) := isCompact_univ_pi fun _ => isCompact_Icc

theorem zero_mem_zone : (0 : ι → ℝ) ∈ zone ι := fun _ _ => ⟨by simp [pi_pos.le], pi_pos.le⟩

theorem measurableSet_zone : MeasurableSet (zone ι) := isCompact_zone.measurableSet

@[fun_prop] theorem continuous_dot (y : ι → ℤ) : Continuous (dot y) := by
  unfold dot; fun_prop

/-- The complex character `y ↦ exp (y · (l + i θ))`. -/
noncomputable def tiltChar (l θ : ι → ℝ) : Multiplicative (ι → ℤ) →* ℂ where
  toFun y := Complex.exp (dot y.toAdd l + dot y.toAdd θ * Complex.I)
  map_one' := by simp [dot]
  map_mul' y z := by
    rw [← Complex.exp_add]; congr 1
    simp only [dot, toAdd_mul, Pi.add_apply]; push_cast
    simp only [add_mul, Finset.sum_add_distrib]; ring

theorem tiltChar_apply (l θ : ι → ℝ) (y : ι → ℤ) :
    tiltChar l θ (Multiplicative.ofAdd y) = Complex.exp (dot y l + dot y θ * Complex.I) := rfl

theorem integral_exp_int (n : ℤ) : ∫ x in Set.Icc (-π) π, Complex.exp (n * x * Complex.I) =
    if n = 0 then (2 * π : ℂ) else 0 := by
  rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le (by linarith [pi_pos])]
  split_ifs with h
  · subst h; simp; ring
  · have hn : (n * Complex.I : ℂ) ≠ 0 := mul_ne_zero (by exact_mod_cast h) Complex.I_ne_zero
    have e : (fun x : ℝ => Complex.exp (n * x * Complex.I)) =
        fun x : ℝ => Complex.exp (n * Complex.I * x) := by
      funext x; congr 1; ring
    rw [e, integral_exp_mul_complex hn, div_eq_zero_iff]
    left
    rw [sub_eq_zero, show (n * Complex.I * (π : ℝ) : ℂ) =
      n * Complex.I * ((-π : ℝ) : ℂ) + n * (2 * π * Complex.I) by push_cast; ring,
      Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]

/-- Orthogonality of the characters of the torus. -/
theorem integral_char [DecidableEq ι] (y : ι → ℤ) :
    ∫ θ in zone ι, Complex.exp (dot y θ * Complex.I) =
      if y = 0 then (2 * π : ℂ) ^ Fintype.card ι else 0 := by
  have e (θ : ι → ℝ) : Complex.exp (dot y θ * Complex.I) =
      ∏ i, Complex.exp (y i * θ i * Complex.I) := by
    rw [← Complex.exp_sum, dot]; push_cast; rw [Finset.sum_mul]
  simp only [e]
  rw [zone, volume_pi, Measure.restrict_pi_pi,
    integral_fintype_prod_eq_prod (fun i (x : ℝ) => Complex.exp (y i * x * Complex.I))]
  simp only [integral_exp_int]
  split_ifs with h
  · subst h; simp
  · obtain ⟨i, hi⟩ := Function.ne_iff.1 h
    exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)

/-- The value of a Laurent polynomial at the tilted point. -/
noncomputable def tiltEval (l θ : ι → ℝ) : AddMonoidAlgebra ℂ (ι → ℤ) →ₐ[ℂ] ℂ :=
  AddMonoidAlgebra.lift ℂ (ι → ℤ) ℂ (tiltChar l θ)

theorem tiltEval_apply (l θ : ι → ℝ) (p : AddMonoidAlgebra ℂ (ι → ℤ)) :
    tiltEval l θ p = ∑ y ∈ p.support, p y * Complex.exp (dot y l + dot y θ * Complex.I) :=
  (AddMonoidAlgebra.lift_apply (tiltChar l θ) p).trans (Finset.sum_congr rfl fun _ _ => rfl)

theorem continuous_tiltEval (l : ι → ℝ) (p : AddMonoidAlgebra ℂ (ι → ℤ)) :
    Continuous fun θ => tiltEval l θ p := by
  simp only [tiltEval_apply]; fun_prop

/-- **Coefficients are tilted Fourier coefficients**, for every tilt `l`. -/
theorem integral_tiltEval [DecidableEq ι] (l : ι → ℝ) (x : ι → ℤ)
    (p : AddMonoidAlgebra ℂ (ι → ℤ)) :
    ∫ θ in zone ι, tiltEval l θ p * Complex.exp (-(dot x l + dot x θ * Complex.I)) =
      (2 * π : ℂ) ^ Fintype.card ι * p x := by
  have e (θ : ι → ℝ) : tiltEval l θ p * Complex.exp (-(dot x l + dot x θ * Complex.I)) =
      ∑ y ∈ p.support, p y * Complex.exp (dot (y - x) l) *
        Complex.exp (dot (y - x) θ * Complex.I) := by
    rw [tiltEval_apply, Finset.sum_mul]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [mul_assoc, mul_assoc, ← Complex.exp_add, ← Complex.exp_add]
    congr 2
    simp only [dot, Pi.sub_apply]; push_cast
    simp only [sub_mul, Finset.sum_sub_distrib]; ring
  simp only [e]
  rw [integral_finset_sum _ fun y _ => (Continuous.continuousOn
    (by fun_prop)).integrableOn_compact isCompact_zone]
  simp only [integral_const_mul, integral_char, sub_eq_zero, mul_ite, mul_zero]
  rw [Finset.sum_ite_eq']
  split_ifs with h
  · simp [dot]; ring
  · rw [Finsupp.notMem_support_iff.1 h]; simp

/-- **The tilt does not change the Fourier coefficients of `exp p`.** -/
theorem integral_exp_tiltEval [DecidableEq ι] (l : ι → ℝ) (x : ι → ℤ)
    (p : AddMonoidAlgebra ℂ (ι → ℤ)) :
    HasSum (fun n : ℕ => (2 * π : ℂ) ^ Fintype.card ι * ((n.factorial : ℂ)⁻¹ • p ^ n) x)
      (∫ θ in zone ι, Complex.exp (tiltEval l θ p) *
        Complex.exp (-(dot x l + dot x θ * Complex.I))) := by
  obtain ⟨C, hC⟩ := isCompact_zone.exists_bound_of_continuousOn
    (continuous_tiltEval (ι := ι) l p).continuousOn
  obtain ⟨D, hD⟩ := isCompact_zone.exists_bound_of_continuousOn
    (f := fun θ : ι → ℝ => Complex.exp (-(dot x l + dot x θ * Complex.I)))
    (by fun_prop)
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC 0 zero_mem_zone)
  simp only [← integral_tiltEval l]
  refine hasSum_integral_of_dominated_convergence (fun n _ => C ^ n / n.factorial * D)
    (fun n => ?_) (fun n => ?_) ?_ ?_ ?_
  · exact (((continuous_tiltEval l _).mul (by fun_prop)).continuousOn.aestronglyMeasurable
      measurableSet_zone)
  · refine (ae_restrict_iff' measurableSet_zone).2 (ae_of_all _ fun θ hθ => ?_)
    rw [norm_mul, map_smul, map_pow, norm_smul, norm_pow, norm_inv, Complex.norm_natCast]
    change _ ≤ C ^ n / n.factorial * D
    rw [div_eq_inv_mul]
    exact mul_le_mul (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) (hC θ hθ) n)
      (by positivity)) (hD θ hθ) (norm_nonneg _) (by positivity)
  · exact ae_of_all _ fun _ => (Real.summable_pow_div_factorial C).mul_right D
  · exact integrableOn_const (isCompact_zone.measure_lt_top.ne)
  · refine ae_of_all _ fun θ => ?_
    refine HasSum.mul_right _ ?_
    simp only [map_smul, map_pow]
    simpa only [smul_eq_mul, div_eq_inv_mul, Complex.exp_eq_exp_ℂ] using
      NormedSpace.expSeries_div_hasSum_exp ℂ (tiltEval l θ p)

theorem integral_exp_tilt_eq [DecidableEq ι] (l : ι → ℝ) (x : ι → ℤ)
    (p : AddMonoidAlgebra ℂ (ι → ℤ)) :
    ∫ θ in zone ι, Complex.exp (tiltEval l θ p) *
        Complex.exp (-(dot x l + dot x θ * Complex.I)) =
      ∫ θ in zone ι, Complex.exp (tiltEval 0 θ p) *
        Complex.exp (-(dot x 0 + dot x θ * Complex.I)) :=
  (integral_exp_tiltEval l x p).unique (integral_exp_tiltEval 0 x p)


/-! ### The heat kernel of a symmetric walk -/

/-- A finitely supported symmetric nonnegative weight on `ℤ^d` whose support generates `ℤ^d`. -/
structure Walk (ι : Type*) where
  /-- the weight of a step -/
  w : (ι → ℤ) →₀ ℝ
  nonneg : ∀ y, 0 ≤ w y
  symm : ∀ y, w (-y) = w y
  gen : AddSubgroup.closure (w.support : Set (ι → ℤ)) = ⊤

namespace Walk

variable (W : Walk ι)

/-- The symbol `ψ(θ) = ∑ w(y) (1 - cos (y · θ))` of the Laplacian `∑ w(y) (f(x) - f(x + y))`. -/
noncomputable def symb (θ : ι → ℝ) : ℝ := ∑ y ∈ W.w.support, W.w y * (1 - cos (dot y θ))

/-- The heat kernel. -/
noncomputable def heat (t : ℝ) (x : ι → ℤ) : ℝ :=
  ((2 * π) ^ Fintype.card ι)⁻¹ * ∫ θ in zone ι, exp (-(t * W.symb θ)) * cos (dot x θ)

/-- The quadratic form `∑ w(y) (y · θ)²`. -/
noncomputable def quad (θ : ι → ℝ) : ℝ := ∑ y ∈ W.w.support, W.w y * dot y θ ^ 2

@[fun_prop] theorem continuous_symb : Continuous W.symb := by unfold symb; fun_prop

@[fun_prop] theorem continuous_quad : Continuous W.quad := by unfold quad; fun_prop

theorem symb_nonneg (θ : ι → ℝ) : 0 ≤ W.symb θ :=
  Finset.sum_nonneg fun y _ => mul_nonneg (W.nonneg y) (by linarith [cos_le_one (dot y θ)])

theorem quad_nonneg (θ : ι → ℝ) : 0 ≤ W.quad θ :=
  Finset.sum_nonneg fun y _ => mul_nonneg (W.nonneg y) (sq_nonneg _)

omit [Fintype ι] in
theorem sum_neg {M : Type*} [AddCommMonoid M] (f : (ι → ℤ) → M) :
    ∑ y ∈ W.w.support, f (-y) = ∑ y ∈ W.w.support, f y :=
  Finset.sum_nbij' (fun y => -y) (fun y => -y)
    (by simp [W.symm]) (by simp [W.symm]) (by simp) (by simp) (by simp)

theorem dot_neg (y : ι → ℤ) (θ : ι → ℝ) : dot (-y) θ = -dot y θ := by simp [dot]

/-- The Laurent polynomial `t (∑ w(y) z^y - ∑ w(y))`. -/
noncomputable def poly (t : ℝ) : AddMonoidAlgebra ℂ (ι → ℤ) :=
  ∑ y ∈ W.w.support, ((t * W.w y : ℝ) : ℂ) •
    (AddMonoidAlgebra.of ℂ (ι → ℤ) (Multiplicative.ofAdd y) - 1)

theorem tiltEval_poly (t : ℝ) (l θ : ι → ℝ) : tiltEval l θ (W.poly t) =
    ∑ y ∈ W.w.support, ((t * W.w y : ℝ) : ℂ) *
      (Complex.exp (dot y l + dot y θ * Complex.I) - 1) := by
  rw [poly, map_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [map_smul, map_sub, map_one, tiltEval, AddMonoidAlgebra.lift_of, tiltChar_apply, smul_eq_mul]

theorem re_tiltEval_poly (t : ℝ) (l θ : ι → ℝ) : (tiltEval l θ (W.poly t)).re =
    t * ∑ y ∈ W.w.support, W.w y * (cosh (dot y l) * cos (dot y θ) - 1) := by
  have h : ∑ y ∈ W.w.support, W.w y * (exp (dot y l) * cos (dot y θ) - 1) =
      ∑ y ∈ W.w.support, W.w y * (cosh (dot y l) * cos (dot y θ) - 1) := by
    have h1 := W.sum_neg fun y => W.w y * (exp (dot y l) * cos (dot y θ) - 1)
    simp only [W.symm, dot_neg, cos_neg] at h1
    have h2 : ∑ y ∈ W.w.support, W.w y * (cosh (dot y l) * cos (dot y θ) - 1) =
        (∑ y ∈ W.w.support, W.w y * (exp (dot y l) * cos (dot y θ) - 1) +
          ∑ y ∈ W.w.support, W.w y * (exp (-dot y l) * cos (dot y θ) - 1)) / 2 := by
      rw [← Finset.sum_add_distrib, Finset.sum_div]
      refine Finset.sum_congr rfl fun y _ => ?_
      rw [cosh_eq]; ring
    rw [h2, h1]; ring
  rw [← h, tiltEval_poly, Complex.re_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [Complex.re_ofReal_mul, Complex.sub_re, Complex.exp_re]
  simp; ring

theorem tiltEval_zero_poly (t : ℝ) (θ : ι → ℝ) :
    tiltEval 0 θ (W.poly t) = ((-(t * W.symb θ) : ℝ) : ℂ) := by
  have him : (tiltEval 0 θ (W.poly t)).im = 0 := by
    have h1 := W.sum_neg fun y => t * W.w y * sin (dot y θ)
    simp only [W.symm, dot_neg, sin_neg, mul_neg, Finset.sum_neg_distrib] at h1
    have h2 : (tiltEval 0 θ (W.poly t)).im = ∑ y ∈ W.w.support, t * W.w y * sin (dot y θ) := by
      rw [tiltEval_poly, Complex.im_sum]
      refine Finset.sum_congr rfl fun y _ => ?_
      rw [Complex.im_ofReal_mul, Complex.sub_im, Complex.exp_im]
      simp [dot]
    rw [h2]; linarith
  refine Complex.ext ?_ (by rw [him, Complex.ofReal_im])
  rw [re_tiltEval_poly, Complex.ofReal_re, symb, ← mul_neg, ← Finset.sum_neg_distrib]
  congr 1
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [show dot y (0 : ι → ℝ) = 0 by simp [dot], cosh_zero]; ring

theorem heat_eq (t : ℝ) (x : ι → ℤ) : W.heat t x = ((2 * π) ^ Fintype.card ι)⁻¹ *
    (∫ θ in zone ι, Complex.exp (tiltEval 0 θ (W.poly t)) *
      Complex.exp (-(dot x 0 + dot x θ * Complex.I))).re := by
  rw [heat]; congr 1
  have hc : IntegrableOn (fun θ => Complex.exp (tiltEval 0 θ (W.poly t)) *
      Complex.exp (-(dot x 0 + dot x θ * Complex.I))) (zone ι) :=
    ((Complex.continuous_exp.comp (continuous_tiltEval 0 _)).mul
      (by fun_prop)).continuousOn.integrableOn_compact isCompact_zone
  refine Eq.trans ?_ (integral_re hc)
  refine integral_congr_ae (ae_of_all _ fun θ => ?_)
  beta_reduce
  rw [tiltEval_zero_poly, ← Complex.ofReal_exp]
  rw [RCLike.re_eq_complex_re, Complex.re_ofReal_mul, Complex.exp_re]
  simp [dot]

theorem cosh_sub_one_le {u : ℝ} (hu : |u| ≤ 1) : cosh u - 1 ≤ u ^ 2 := by
  have h1 := abs_le.mp (abs_exp_sub_one_sub_id_le hu)
  have h2 := abs_le.mp (abs_exp_sub_one_sub_id_le (x := -u) (by rwa [abs_neg]))
  rw [cosh_eq]
  linarith [h1.2, h2.2, neg_sq u]

/-- **The heat kernel is bounded by its value at the origin times an exponential**, for every small
tilt `l`. -/
theorem abs_heat_le [DecidableEq ι] {t : ℝ} (ht : 0 ≤ t) (x : ι → ℤ) (l : ι → ℝ)
    (hl : ∀ y ∈ W.w.support, |dot y l| ≤ 1) :
    |W.heat t x| ≤ exp (t * W.quad l - dot x l) * W.heat t 0 := by
  have hpos : 0 < ((2 * π) ^ Fintype.card ι)⁻¹ := by positivity
  rw [heat_eq, ← integral_exp_tilt_eq l, abs_mul, abs_of_pos hpos, heat, mul_left_comm]
  refine mul_le_mul_of_nonneg_left ?_ hpos.le
  refine (Complex.abs_re_le_norm _).trans ((norm_integral_le_integral_norm _).trans ?_)
  rw [← integral_const_mul]
  refine setIntegral_mono_on ?_ ?_ measurableSet_zone fun θ _ => ?_
  · exact ((((Complex.continuous_exp.comp (continuous_tiltEval l _)).mul
      (by fun_prop)).norm).continuousOn.integrableOn_compact isCompact_zone)
  · exact (Continuous.continuousOn (by fun_prop)).integrableOn_compact isCompact_zone
  rw [norm_mul, Complex.norm_exp, Complex.norm_exp, re_tiltEval_poly, ← exp_add,
    show dot (0 : ι → ℤ) θ = 0 by simp [dot], cos_zero, mul_one, ← exp_add, exp_le_exp]
  have hs : ∑ y ∈ W.w.support, W.w y * (cosh (dot y l) * cos (dot y θ) - 1) ≤
      W.quad l - W.symb θ := by
    rw [quad, symb, ← Finset.sum_sub_distrib]
    refine Finset.sum_le_sum fun y hy => ?_
    rw [← mul_sub]
    refine mul_le_mul_of_nonneg_left ?_ (W.nonneg y)
    have h1 := cosh_sub_one_le (hl y hy)
    have h2 := one_le_cosh (dot y l)
    have h3 := cos_le_one (dot y θ)
    nlinarith
  have := mul_le_mul_of_nonneg_left hs ht
  simp
  linarith

end Walk

end LatticeWalk.Decay
