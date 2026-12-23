import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.GaussianTransform
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Pointwise
import Mathlib.MeasureTheory.Integral.Pi

/-!
# The heat kernel of the walk against the Gaussian, at large times

For `t ≥ 1` and a shift with `t |η|² ≤ 1` the difference is at most `C t^{-d/2-1} e^{-2π v·η}`.

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 compare
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The heat kernel of the walk, as a complex number. -/
noncomputable def latticeHeat (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (t : ℝ) (v : ι → ℤ) : ℂ :=
  ∫ x : UnitAddTorus ι, mFourier v x * Complex.exp (-(t * LatticeGreen.symbol S w x))

/-- The fundamental cube. -/
def cube (ι : Type*) : Set (ι → ℝ) := Set.pi univ fun _ => Ioc (-(1 / 2) : ℝ) (-(1 / 2) + 1)

omit [DecidableEq ι] in
theorem measurableSet_cube : MeasurableSet (cube ι) :=
  MeasurableSet.univ_pi fun _ => measurableSet_Ioc

omit [DecidableEq ι] in
theorem integral_torus (f : C(UnitAddTorus ι, ℂ)) :
    ∫ x : UnitAddTorus ι, f x = ∫ k in cube ι, f fun i => (k i : UnitAddCircle) := by
  have h := measurePreserving_pi (fun _ : ι => volume.restrict (Ioc (-(1 / 2) : ℝ) (-(1 / 2) + 1)))
    (fun _ => (volume : Measure UnitAddCircle)) fun _ => UnitAddCircle.measurePreserving_mk (-(1 / 2))
  rw [← Measure.restrict_pi_pi] at h
  change ∫ x, f x ∂(Measure.pi fun _ => volume) = _
  rw [← h.map_eq, integral_map h.measurable.aemeasurable (map_continuous f).aestronglyMeasurable]
  rfl

omit [DecidableEq ι] in
theorem mFourier_coe (v : ι → ℤ) (k : ι → ℝ) :
    mFourier v (fun i => (k i : UnitAddCircle)) = chi v k := by
  change ∏ i, fourier (v i) (k i : UnitAddCircle) = _
  simp only [fourier_coe_apply, chi, ← Complex.exp_sum]
  congr 1
  rw [dot]; push_cast
  rw [Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun i _ => by simp; ring

omit [DecidableEq ι] in
theorem latticeSym_coe (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (k η : ι → ℝ) :
    ((∑ e ∈ S, w e : ℝ) : ℂ) - jump S w η (fun i => (k i : UnitAddCircle)) = latticeSym S w k η := by
  have : jump S w η (fun i => (k i : UnitAddCircle)) = ∑ e ∈ S, (w e : ℂ) * tilt η e * chi e k := by
    simp [jump, mFourier_coe]
  rw [this, latticeSym]; push_cast
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [mul_sub, mul_one, mul_assoc, tilt, chi, ← Complex.exp_add]
  congr 3
  rw [freq]; push_cast
  linear_combination (-(2 * (π : ℂ) * dot e η)) * Complex.I_sq

omit [DecidableEq ι] in
/-- The symbol is the total weight minus the jump part. -/
theorem symbol_eq {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ}
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) (x : UnitAddTorus ι) :
    (LatticeGreen.symbol S w x : ℂ) = ((∑ e ∈ S, w e : ℝ) : ℂ) - jump S w 0 x := by
  have h1 : jump S w 0 x = ∑ e ∈ S, (w e : ℂ) * mFourier e x := by simp [jump, tilt_zero_left]
  have h2 : jump S w 0 x = ∑ e ∈ S, (w e : ℂ) * (starRingEnd ℂ) (mFourier e x) := by
    rw [h1, ← sum_symm fun e he => (hS e he).1]
    exact Finset.sum_congr rfl fun e he => by rw [(hS e he).2, mFourier_neg]
  have h3 : jump S w 0 x = ∑ e ∈ S, (w e : ℂ) * ((mFourier e x).re : ℂ) := by
    have : jump S w 0 x + jump S w 0 x = 2 * ∑ e ∈ S, (w e : ℂ) * ((mFourier e x).re : ℂ) := by
      conv_lhs => rw [h2]; arg 1; rw [← h2, h1]
      rw [← Finset.sum_add_distrib, Finset.mul_sum]
      exact Finset.sum_congr rfl fun e _ => by rw [← mul_add, Complex.add_conj]; push_cast; ring
    linear_combination this / 2
  rw [h3, LatticeGreen.symbol]; push_cast
  rw [← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun e _ => by ring

/-- The heat kernel at any shift, as an integral over the torus. -/
theorem latticeHeat_shift {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ}
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) (t : ℝ) (v : ι → ℤ) (η : ι → ℝ) :
    latticeHeat S w t v = tilt η v * ∫ x : UnitAddTorus ι,
      mFourier v x * Complex.exp (-(t * (((∑ e ∈ S, w e : ℝ) : ℂ) - jump S w η x))) := by
  have e : ∀ (θ : ι → ℝ) (x : UnitAddTorus ι),
      mFourier v x * Complex.exp (-(t * (((∑ e ∈ S, w e : ℝ) : ℂ) - jump S w θ x)))
        = Complex.exp (-(t * ((∑ e ∈ S, w e : ℝ) : ℂ)))
          * (mFourier v x * Complex.exp (t * jump S w θ x)) := fun θ x => by
    rw [mul_left_comm, ← Complex.exp_add]; congr 2; ring
  simp only [latticeHeat, symbol_eq hS, e, integral_const_mul]
  rw [← heat_shift S w η t v]; ring

/-- The heat kernel at any shift, as an integral over the cube. -/
theorem latticeHeat_cube {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ}
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) (t : ℝ) (v : ι → ℤ) (η : ι → ℝ) :
    latticeHeat S w t v
      = ∫ k in cube ι, tilt η v * (chi v k * Complex.exp (-(t * latticeSym S w k η))) := by
  rw [latticeHeat_shift hS t v η, integral_const_mul]
  congr 1
  refine (integral_torus ⟨fun x => mFourier v x
    * Complex.exp (-(t * (((∑ e ∈ S, w e : ℝ) : ℂ) - jump S w η x))), by fun_prop⟩).trans ?_
  simp only [ContinuousMap.coe_mk, mFourier_coe, latticeSym_coe]

omit [DecidableEq ι] in
theorem gauss_sq {a : ℝ} (ha : 0 < a) :
    Integrable (fun k : ι → ℝ => exp (-(a * sq k))) ∧
      ∫ k : ι → ℝ, exp (-(a * sq k)) = (π / a) ^ (Fintype.card ι / 2 : ℝ) := by
  have e : (fun k : ι → ℝ => exp (-(a * sq k))) = fun k => ∏ i, exp (-a * k i ^ 2) := by
    funext k
    rw [← exp_sum, sq, Finset.mul_sum, ← Finset.sum_neg_distrib]
    exact congrArg _ (Finset.sum_congr rfl fun i _ => by ring)
  rw [e]
  constructor
  · exact Integrable.fintype_prod (f := fun _ x => exp (-a * x ^ 2)) fun _ =>
      integrable_exp_neg_mul_sq ha
  · rw [integral_fintype_prod_volume_eq_pow (fun x : ℝ => exp (-a * x ^ 2)), integral_gaussian,
      sqrt_eq_rpow, ← rpow_natCast, ← rpow_mul (by positivity)]
    congr 1; ring

omit [DecidableEq ι] in
theorem norm_tilt (η : ι → ℝ) (v : ι → ℤ) : ‖tilt η v‖ = exp (-(2 * π * dot v η)) := by
  rw [tilt, ← Complex.ofReal_neg, Complex.norm_exp_ofReal]

omit [DecidableEq ι] in
theorem norm_chi (v : ι → ℤ) (k : ι → ℝ) : ‖chi v k‖ = 1 := Complex.norm_exp_ofReal_mul_I _

/-- **The heat kernel of the walk is the Gaussian up to a relative error `1/t`.** -/
theorem compare {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e)
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e)
    (hgen : AddSubgroup.closure {e | e ∈ S ∧ 0 < w e} = ⊤) {m : ℝ} (hm : 0 < m)
    (hM : ∀ k, m * sq k ≤ ∑ e ∈ S, w e * dot e k ^ 2)
    {T U : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)} (hdet : LinearMap.det T ≠ 0)
    (hT : ∀ k l, ∑ e ∈ S, w e * (dot e k * dot e l) = 2 * ∑ j, T k j * T l j)
    (hU : ∀ v k, ∑ j, U v j * T k j = ∑ j, v j * k j) :
    ∃ C, 0 < C ∧ ∀ t : ℝ, 1 ≤ t → ∀ η : ι → ℝ, t * sq η ≤ 1 → ∀ v : ι → ℤ,
      ‖latticeHeat S w t v - gaussHeat T U t v‖
        ≤ C * t ^ (-(Fintype.card ι / 2 : ℝ) - 1) * exp (-(2 * π * dot v η)) := by
  obtain ⟨c, C, hc, hC, h⟩ := pointwise hw hS hgen hm hM
  refine ⟨C * (π / c) ^ (Fintype.card ι / 2 : ℝ), by positivity, fun t ht η hη v => ?_⟩
  have ht0 : 0 < t := by linarith
  obtain ⟨h1, h2⟩ := h t ht η hη
  obtain ⟨hgi, hge⟩ := gauss_transform hdet hT hU ht0 v η
  obtain ⟨hi, he⟩ := gauss_sq (ι := ι) (mul_pos hc ht0)
  set P : (ι → ℝ) → ℂ := fun k => tilt η v * (chi v k * Complex.exp (-(t * latticeSym S w k η)))
  set G : (ι → ℝ) → ℂ := fun k => tilt η v * (chi v k * Complex.exp (-(t * gaussSym S w k η)))
  have hPc : Continuous P := by simp only [P, chi, latticeSym, freq]; fun_prop
  have hPi : Integrable ((cube ι).indicator P) := by
    rw [integrable_indicator_iff measurableSet_cube]
    refine (hPc.continuousOn.integrableOn_compact
      (isCompact_univ_pi fun _ : ι => isCompact_Icc (a := (-(1 / 2) : ℝ)) (b := -(1 / 2) + 1))).mono_set ?_
    exact Set.pi_mono fun _ _ => Ioc_subset_Icc_self
  have hbound : ∀ k, ‖(cube ι).indicator P k - G k‖
      ≤ exp (-(2 * π * dot v η)) * (C * t⁻¹ * exp (-(c * t * sq k))) := by
    intro k
    by_cases hk : k ∈ cube ι
    · rw [indicator_of_mem hk]
      have : P k - G k = tilt η v * (chi v k * (Complex.exp (-(t * latticeSym S w k η))
          - Complex.exp (-(t * gaussSym S w k η)))) := by simp only [P, G]; ring
      rw [this, norm_mul, norm_mul, norm_tilt, norm_chi, one_mul]
      gcongr
      refine h1 k fun i => abs_le.2 ⟨(hk i trivial).1.le, ?_⟩
      have := (hk i trivial).2; linarith
    · rw [indicator_of_notMem hk, zero_sub, norm_neg, norm_mul, norm_mul, norm_tilt, norm_chi,
        one_mul]
      gcongr
      refine h2 k ?_
      simp only [cube, Set.mem_pi, mem_univ, true_implies, not_forall, mem_Ioc, not_and_or, not_lt,
        not_le] at hk
      obtain ⟨i, hi⟩ := hk
      calc (1 / 4 : ℝ) ≤ k i ^ 2 := by rcases hi with hi | hi <;> nlinarith
        _ ≤ sq k := Finset.single_le_sum (f := fun i => k i ^ 2) (fun _ _ => sq_nonneg _)
            (Finset.mem_univ i)
  rw [latticeHeat_cube hS t v η, ← hge, ← integral_indicator measurableSet_cube,
    ← integral_sub hPi hgi]
  refine (norm_integral_le_of_norm_le ((hi.const_mul _).const_mul _)
    (Filter.Eventually.of_forall hbound)).trans_eq ?_
  rw [integral_const_mul, integral_const_mul, he, ← div_div, div_rpow (by positivity) ht0.le,
    rpow_sub_one ht0.ne', rpow_neg ht0.le]
  field_simp

end LatticeGreenDecay
