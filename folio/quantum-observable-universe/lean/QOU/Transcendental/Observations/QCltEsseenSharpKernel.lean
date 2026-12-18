import Mathlib.Analysis.Fourier.Inversion
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Integral

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Fejér smoothing kernel for Esseen's inequality

For `T > 0`, `tri T t = (1 − |t|/T)₊` and the Fejér kernel
`kern T y = (1 − cos Ty)/(πTy²)` (`T/(2π)` at `y = 0`).

* `integral_exp_tri`: `∫ e^{ity} tri T t dt = 2π · kern T y` (two explicit antiderivatives on
  `[0, T]`, no Fourier analysis).
* `kern_nonneg`, `kern_neg`, `kern_le_inv_sq` (`kern T y ≤ 2/(πTy²)`), `integrable_kern`.
* **`integral_kern`**: `∫ kern T = 1`, from Mathlib's Fourier inversion theorem
  (`MeasureTheory.Integrable.fourier_inversion`) applied to the triangle at `0`; this replaces
  the Dirichlet integral `∫ (1 − cos x)/x² = π`.
* **`integral_Ioc_kern_ge`**: `∫_{(−h, h]} kern T ≥ 1 − 4/(πTh)`.

Used by `QCltEsseenSharp` (Esseen's smoothing inequality). No `sorry`, no axiom, no empirical
input.
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform

variable {T : ℝ}

/-- The triangle `(1 − |t|/T)₊`. -/
noncomputable def tri (T t : ℝ) : ℝ := max 0 (1 - |t| / T)

/-- The Fejér kernel `(1 − cos Ty)/(πTy²)` (value `T/(2π)` at `0`). -/
noncomputable def kern (T y : ℝ) : ℝ :=
  if y = 0 then T / (2 * π) else (1 - Real.cos (T * y)) / (π * T * y ^ 2)

theorem tri_nonneg (t : ℝ) : 0 ≤ tri T t := le_max_left _ _

theorem tri_le_one (hT : 0 < T) (t : ℝ) : tri T t ≤ 1 :=
  max_le zero_le_one (by have : 0 ≤ |t| / T := by positivity
                         linarith)

theorem tri_zero : tri T 0 = 1 := by simp [tri]

theorem tri_eq_zero (hT : 0 < T) {t : ℝ} (ht : T ≤ |t|) : tri T t = 0 :=
  max_eq_left (by rw [sub_nonpos, le_div_iff₀ hT]; linarith)

theorem tri_of_nonneg (hT : 0 < T) {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ T) : tri T t = 1 - t / T := by
  rw [tri, abs_of_nonneg h0]
  exact max_eq_right (by rw [sub_nonneg, div_le_one hT]; exact h1)

theorem tri_neg (t : ℝ) : tri T (-t) = tri T t := by simp [tri]

theorem continuous_tri : Continuous (tri T) := by unfold tri; fun_prop

theorem integrable_tri (hT : 0 < T) : Integrable (tri T) :=
  continuous_tri.integrable_of_hasCompactSupport (HasCompactSupport.intro (isCompact_Icc
    (a := -T) (b := T)) fun t ht => tri_eq_zero hT (by
      simp only [mem_Icc, not_and_or, not_le] at ht
      rcases ht with h | h
      · rw [abs_of_neg (by linarith)]; linarith
      · rw [abs_of_pos (by linarith)]; linarith))

/-- `∫₀ᵀ e^{ity}(1 − t/T) dt` for `y ≠ 0`. -/
theorem integral_half (hT : 0 < T) {y : ℝ} (hy : y ≠ 0) :
    ∫ t in (0 : ℝ)..T, cexp (t * y * I) * ((1 - t / T : ℝ) : ℂ)
      = (1 - cexp (T * y * I)) / (T * y ^ 2) - 1 / (y * I) := by
  have hy' : (y : ℂ) ≠ 0 := by exact_mod_cast hy
  have hT' : (T : ℂ) ≠ 0 := by exact_mod_cast hT.ne'
  set G : ℝ → ℂ := fun t => cexp (t * y * I) * ((1 - t / T) / (y * I) - 1 / (T * y ^ 2))
  have hG : ∀ t : ℝ, HasDerivAt G (cexp (t * y * I) * ((1 - t / T : ℝ) : ℂ)) t := by
    intro t
    have h1 : HasDerivAt (fun s : ℝ => (s : ℂ) * y * I) (y * I) t := by
      simpa using ((hasDerivAt_id t).ofReal_comp.mul_const (y : ℂ)).mul_const I
    have h2 : HasDerivAt (fun s : ℝ => ((1 - s / T) / (y * I) - 1 / (T * y ^ 2) : ℂ))
        (-(1 / T) / (y * I)) t := by
      have := (((hasDerivAt_id t).ofReal_comp.div_const (T : ℂ)).const_sub 1).div_const
        ((y : ℂ) * I)
      simpa using this.sub_const (1 / ((T : ℂ) * y ^ 2))
    convert h1.cexp.mul h2 using 1
    (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
    push_cast
    field_simp
    ring_nf
    rw [I_sq]
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hG t)
    (by apply Continuous.intervalIntegrable; fun_prop)]
  simp only [G, ofReal_zero, zero_mul, Complex.exp_zero]
  field_simp
  ring

theorem integral_half_zero (hT : 0 < T) :
    ∫ t in (0 : ℝ)..T, ((1 - t / T : ℝ) : ℂ) = T / 2 := by
  rw [intervalIntegral.integral_ofReal]
  have h : ∀ t ∈ uIcc 0 T, HasDerivAt (fun s : ℝ => s - s ^ 2 / (2 * T)) (1 - t / T) t := by
    intro t _
    convert ((hasDerivAt_id t).sub ((hasDerivAt_pow 2 t).div_const (2 * T))) using 1
    (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
    field_simp; ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt h
    (by apply Continuous.intervalIntegrable; fun_prop)]
  push_cast
  field_simp
  ring

theorem integral_exp_tri (hT : 0 < T) (y : ℝ) :
    ∫ t : ℝ, cexp (t * y * I) * (tri T t : ℂ) = ((2 * π * kern T y : ℝ) : ℂ) := by
  set f : ℝ → ℂ := fun t => cexp (t * y * I) * (tri T t : ℂ) with hf
  have hfc : Continuous f := by
    have := (continuous_tri (T := T)); fun_prop
  have hfull : ∫ t, f t = ∫ t in -T..T, f t := by
    rw [intervalIntegral.integral_of_le (by linarith),
      setIntegral_eq_integral_of_forall_compl_eq_zero]
    intro t ht
    simp only [mem_Ioc, not_and_or, not_lt, not_le] at ht
    have : T ≤ |t| := by
      rcases ht with h | h
      · rw [abs_of_neg (by linarith)]; linarith
      · rw [abs_of_pos (by linarith)]; linarith
    simp [hf, tri_eq_zero hT this]
  have hpos : ∀ z : ℝ, ∫ t in (0 : ℝ)..T, cexp (t * z * I) * (tri T t : ℂ)
      = ∫ t in (0 : ℝ)..T, cexp (t * z * I) * ((1 - t / T : ℝ) : ℂ) := fun z => by
    refine intervalIntegral.integral_congr fun t ht => ?_
    rw [uIcc_of_le hT.le] at ht
    simp only [tri_of_nonneg hT ht.1 ht.2]
  have hneg : ∫ t in -T..0, f t
      = ∫ t in (0 : ℝ)..T, cexp (t * (-y : ℝ) * I) * (tri T t : ℂ) := by
    rw [← neg_zero, ← intervalIntegral.integral_comp_neg, neg_zero]
    refine intervalIntegral.integral_congr fun t _ => ?_
    simp only [hf, tri_neg]
    push_cast
    ring_nf
  rw [hfull, ← intervalIntegral.integral_add_adjacent_intervals (b := 0)
    (hfc.intervalIntegrable _ _) (hfc.intervalIntegrable _ _), hneg, hpos, hpos]
  rcases eq_or_ne y 0 with rfl | hy
  · simp only [neg_zero, ofReal_zero, mul_zero, zero_mul, Complex.exp_zero, one_mul,
      integral_half_zero hT, kern, if_true]
    have := Real.pi_pos
    push_cast
    field_simp
    ring
  · rw [integral_half hT hy, integral_half hT (neg_ne_zero.2 hy), kern, if_neg hy]
    have hy' : (y : ℂ) ≠ 0 := by exact_mod_cast hy
    have hT' : (T : ℂ) ≠ 0 := by exact_mod_cast hT.ne'
    have hπ : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_pos.ne'
    have hc : cexp (T * y * I) + cexp (T * (-y : ℝ) * I) = 2 * Real.cos (T * y) := by
      rw [ofReal_cos, Complex.cos]; push_cast; ring_nf
    push_cast at hc ⊢
    field_simp
    ring_nf at hc ⊢
    linear_combination (-I) * hc

theorem kern_nonneg (hT : 0 < T) (y : ℝ) : 0 ≤ kern T y := by
  unfold kern; have := Real.pi_pos
  split_ifs
  · positivity
  · exact div_nonneg (by linarith [Real.cos_le_one (T * y)]) (by positivity)

theorem kern_neg (y : ℝ) : kern T (-y) = kern T y := by
  unfold kern; simp [neg_eq_zero, Real.cos_neg]

theorem kern_le_inv_sq (hT : 0 < T) {y : ℝ} (hy : y ≠ 0) : kern T y ≤ 2 / (π * T * y ^ 2) := by
  rw [kern, if_neg hy]
  have := Real.pi_pos
  gcongr
  linarith [Real.neg_one_le_cos (T * y)]

theorem kern_le (hT : 0 < T) (y : ℝ) : kern T y ≤ 4 * T / π * (1 + (T * y) ^ 2)⁻¹ := by
  have hπ := Real.pi_pos
  rw [kern]
  split_ifs with hy
  · subst hy
    rw [mul_zero, zero_pow two_ne_zero, add_zero, inv_one, mul_one,
      div_le_div_iff₀ (by positivity) hπ]
    nlinarith
  · have hy2 : 0 < y ^ 2 := by positivity
    rw [div_le_iff₀ (by positivity)]
    have h1 := Real.one_sub_sq_div_two_le_cos (x := T * y)
    have h2 := Real.neg_one_le_cos (T * y)
    have e : 4 * T / π * (1 + (T * y) ^ 2)⁻¹ * (π * T * y ^ 2)
        = 4 * (T * y) ^ 2 / (1 + (T * y) ^ 2) := by
      field_simp
    rw [e, le_div_iff₀ (by positivity)]
    nlinarith [sq_nonneg (T * y)]

theorem measurable_kern : Measurable (kern T) := by
  unfold kern
  exact Measurable.ite (measurableSet_singleton 0) measurable_const (by fun_prop)

theorem integrable_kern (hT : 0 < T) : Integrable (kern T) := by
  have hi : Integrable (fun y : ℝ => 4 * T / π * (1 + (T * y) ^ 2)⁻¹) :=
    (integrable_inv_one_add_sq.comp_mul_left' hT.ne').const_mul _
  refine hi.mono' measurable_kern.aestronglyMeasurable (Filter.Eventually.of_forall fun y => ?_)
  rw [Real.norm_of_nonneg (kern_nonneg hT y)]
  exact kern_le hT y

/-- **`∫ kern T = 1`**, by Fourier inversion of the triangle. -/
theorem integral_kern (hT : 0 < T) : ∫ y, kern T y = 1 := by
  set f : ℝ → ℂ := fun t => (tri T t : ℂ)
  have hF : ∀ w, 𝓕 f w = ((2 * π * kern T (-2 * π * w) : ℝ) : ℂ) := fun w => by
    rw [fourier_real_eq_integral_exp_smul, ← integral_exp_tri hT]
    refine integral_congr_ae (Filter.Eventually.of_forall fun v => ?_)
    simp only [f, smul_eq_mul]
    push_cast; ring_nf
  have hc : (-2 * π : ℝ) ≠ 0 := by have := Real.pi_pos; linarith
  have hFi : Integrable (𝓕 f) := by
    rw [show 𝓕 f = fun w => ((2 * π * kern T (-2 * π * w) : ℝ) : ℂ) from funext hF]
    exact (((integrable_kern hT).comp_mul_left' hc).const_mul _).ofReal
  have hfi : Integrable f := (integrable_tri hT).ofReal
  have hinv := hfi.fourierInv_fourier_eq hFi
    (Complex.continuous_ofReal.comp (continuous_tri (T := T))).continuousAt
    (v := 0)
  rw [fourierInv_eq'] at hinv
  simp only [inner_zero_right, mul_zero, ofReal_zero, zero_mul, Complex.exp_zero, one_smul,
    hF, f, tri_zero, ofReal_one] at hinv
  have e : ∫ v : ℝ, ((2 * π * kern T (-2 * π * v) : ℝ) : ℂ)
      = ((∫ v : ℝ, 2 * π * kern T (-2 * π * v) : ℝ) : ℂ) := integral_ofReal
  rw [e, integral_const_mul, Measure.integral_comp_mul_left (kern T)] at hinv
  have hπ := Real.pi_pos
  rw [abs_inv, abs_of_neg (by linarith : -2 * π < 0), smul_eq_mul] at hinv
  have h := Complex.ofReal_injective (hinv.trans ofReal_one.symm)
  field_simp at h
  linarith

theorem integral_Ioi_kern_le (hT : 0 < T) {h : ℝ} (hh : 0 < h) :
    ∫ y in Ioi h, kern T y ≤ 2 / (π * T * h) := by
  have hπ := Real.pi_pos
  have hint : IntegrableOn (fun y : ℝ => 2 / (π * T) * y ^ (-2 : ℝ)) (Ioi h) :=
    (integrableOn_Ioi_rpow_of_lt (by norm_num) hh).const_mul _
  calc ∫ y in Ioi h, kern T y ≤ ∫ y in Ioi h, 2 / (π * T) * y ^ (-2 : ℝ) := by
        refine setIntegral_mono_on (integrable_kern hT).integrableOn hint measurableSet_Ioi
          fun y hy => ?_
        have hy0 : 0 < y := lt_trans hh hy
        refine (kern_le_inv_sq hT hy0.ne').trans (le_of_eq ?_)
        rw [Real.rpow_neg hy0.le, Real.rpow_two]
        field_simp
    _ = 2 / (π * T * h) := by
        rw [integral_const_mul, integral_Ioi_rpow_of_lt (by norm_num) hh]
        norm_num
        rw [Real.rpow_neg_one]
        field_simp

/-- **Mass of the kernel near `0`**: `∫_{(−h, h]} kern T ≥ 1 − 4/(πTh)`. -/
theorem integral_Ioc_kern_ge (hT : 0 < T) {h : ℝ} (hh : 0 < h) :
    1 - 4 / (π * T * h) ≤ ∫ y in Ioc (-h) h, kern T y := by
  have hi := integrable_kern hT
  have hsplit := integral_add_compl (measurableSet_Ioc (a := -h) (b := h)) hi
  rw [integral_kern hT] at hsplit
  have hc : (Ioc (-h) h)ᶜ = Iic (-h) ∪ Ioi h := by
    ext y; simp only [mem_compl_iff, mem_Ioc, not_and_or, not_lt, not_le, mem_union, mem_Iic,
      mem_Ioi]
  have hdis : Disjoint (Iic (-h)) (Ioi h) :=
    Set.disjoint_left.2 fun y h1 h2 => by simp only [mem_Iic, mem_Ioi] at h1 h2; linarith
  rw [hc, setIntegral_union hdis measurableSet_Ioi hi.integrableOn hi.integrableOn] at hsplit
  have hneg : ∫ y in Iic (-h), kern T y = ∫ y in Ioi h, kern T y := by
    rw [← integral_comp_neg_Ioi]; simp only [kern_neg]
  have := integral_Ioi_kern_le hT hh
  have e : 4 / (π * T * h) = 2 * (2 / (π * T * h)) := by ring
  linarith

end QOU.Observations.QCltEsseenSharpKernel
