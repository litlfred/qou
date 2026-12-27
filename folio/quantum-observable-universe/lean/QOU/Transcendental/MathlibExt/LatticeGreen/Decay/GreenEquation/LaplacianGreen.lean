import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics
import Mathlib.LinearAlgebra.QuadraticForm.IsometryEquiv
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation.IntegrableOnGreen

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation`: `laplacian_green`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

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

end Walk

end LatticeWalk.Decay
