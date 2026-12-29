import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceShift
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.ThetaReparam

/-!
# The term of an edge for a turn of the frame

Archimedean step: T3 edgeValue_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set ExtendedBloch

variable {A : Type*}

/-- The correction at an end of an edge: `f` is the logarithm of the linear form, `φ` the logarithm of the turn. -/
noncomputable def endValue (f φ : ℂ) (k s : ℤ) : CModPiSq := cls (φ * f / 2 + ((k * (k - 1) : ℤ) / 2 + k * s) * Real.pi ^ 2 / 2)

/-- **The term of the edge from `i` to `j`.** The functions `F m` are the logarithms of the linear forms along the edge, `φ` is the logarithm of the turn. -/
noncomputable def edgeValue (c : A → A → ℂ) (F : A → ℝ → ℂ) (φ : ℝ → ℂ) (k s : A → ℤ) (i j : A) : CModPiSq :=
  cls (∫ t in (0 : ℝ)..1, theta φ (F i) t) + shiftEdge c s k (fun m => F m 1 - φ 1) i j - endValue (F j 1) (φ 1) (k j) (s j) + endValue (F i 0) (φ 0) (k i) (s i)

/-- **The term does not depend on the choice** of the logarithm of the turn and of the signs. -/
theorem edgeValue_eq {c : A → A → ℂ} {F : A → ℝ → ℂ} {φ φ' : ℝ → ℂ} {k k' s s' : A → ℤ} {i j : A} {W : Set ℝ} (hW : IsOpen W) (hS : Icc 0 1 ⊆ W)
    (hF : ContDiffOn ℝ 1 (F i) W) (hφ : ContDiffOn ℝ 1 φ W) (n r ti tj : ℤ) (h : ∀ t ∈ Icc (0 : ℝ) 1, φ' t = φ t + n * (Real.pi * Complex.I))
    (hki : k' i = k i + n) (hkj : k' j = k j + n) (hsi : s' i = s i + r + 2 * ti) (hsj : s' j = s j + r + 2 * tj) :
    edgeValue c F φ' k' s' i j = edgeValue c F φ k s i j := by
  have hd : ∀ {k : ℝ → ℂ}, ContDiffOn ℝ 1 k W → ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt k (deriv k t) t :=
    fun hk t ht => ((hk.contDiffAt (hW.mem_nhds (hS ht))).differentiableAt one_ne_zero).hasDerivAt
  have hdc : ∀ {k : ℝ → ℂ}, ContDiffOn ℝ 1 k W → ContinuousOn (deriv k) (Icc 0 1) := fun hk => (hk.continuousOn_deriv_of_isOpen hW le_rfl).mono hS
  have hu : uIcc (0 : ℝ) 1 = Icc 0 1 := uIcc_of_le zero_le_one
  have e1 : ∫ t in (0 : ℝ)..1, theta φ' (F i) t = (∫ t in (0 : ℝ)..1, theta φ (F i) t) + n * (Real.pi * Complex.I) / 2 * (F i 1 - F i 0) := by
    have i1 : IntervalIntegrable (theta φ (F i)) volume 0 1 := by
      refine ContinuousOn.intervalIntegrable ?_
      rw [hu]
      exact (((hφ.continuousOn.mono hS).mul (hdc hF)).sub ((hF.continuousOn.mono hS).mul (hdc hφ))).div_const 2
    have i2 : IntervalIntegrable (deriv (F i)) volume 0 1 := ContinuousOn.intervalIntegrable (by rw [hu]; exact hdc hF)
    rw [← intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t ht => hd hF t (by rwa [hu] at ht)) i2, ← intervalIntegral.integral_const_mul,
      ← intervalIntegral.integral_add i1 (i2.const_mul _)]
    rw [intervalIntegral.integral_of_le zero_le_one, intervalIntegral.integral_of_le zero_le_one, integral_Ioc_eq_integral_Ioo, integral_Ioc_eq_integral_Ioo]
    refine setIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
    have h1 : deriv φ' t = deriv φ t := by
      rw [Filter.EventuallyEq.deriv_eq (Filter.eventually_of_mem (Icc_mem_nhds ht.1 ht.2) h), deriv_add_const]
    simp only [theta, h1, h t (Ioo_subset_Icc_self ht)]
    ring
  have h0 := h 0 ⟨le_rfl, zero_le_one⟩
  have h1 := h 1 ⟨zero_le_one, le_rfl⟩
  simp only [edgeValue, e1, shiftEdge, endValue, h0, h1, hki, hkj, hsi, hsj, ← map_add, ← map_sub]
  refine cls_eq (n * (k i - k j) + n * s i + (k i + n) * r + (k i + n) * tj + (k j + n) * ti - (k j + n) * tj + (k i + n) * ti) ?_
  push_cast
  linear_combination ((Real.pi : ℂ) ^ 2 * n * (k j - k i) / 2) * Complex.I_sq

end QOU.HyperbolicVolume.Neumann
