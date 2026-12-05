/-
  DISCRETE GAUSSIAN SUMS AGAINST THE GAUSSIAN INTEGRAL, BOTH WAYS.

  For `a > 0` the half-line sum of `e^{−a m²}` is within one term of the
  half-line integral `∫_0^∞ e^{−a x²} dx = ½√(π/a)`:

      Σ_{i<n} e^{−a (i+1)²}            ≤  ½√(π/a)                         (above)
      Σ_{m<n+1} e^{−a m²}              ≥  ½√(π/a) − e^{−a (n+1)²}/(a (n+1)) (below)

  The first is the right Riemann sum of an antitone function; the second the
  left Riemann sum, plus the tail `∫_T^∞ e^{−a x²} ≤ ∫_T^∞ e^{−a T x} = e^{−aT²}/(aT)`.

  These are the Gaussian-window steps of a Laplace evaluation, with no `ε–δ`:
  every bound is a closed form in `a` and `n`.

  Archimedean (ℝ, Lebesgue integral).  Lives under `QOU/Transcendental/`.
-/
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SumIntegralComparisons

namespace QOU.MathlibExt

open Real MeasureTheory Set

/-- `x ↦ e^{−a x²}` is antitone on `[0, ∞)` for `a ≥ 0`. -/
theorem antitoneOn_exp_neg_mul_sq {a : ℝ} (ha : 0 ≤ a) (s : Set ℝ) (hs : s ⊆ Ici 0) :
    AntitoneOn (fun x : ℝ => Real.exp (-a * x ^ 2)) s := by
  intro x hx y hy hxy
  have hx0 : 0 ≤ x := hs hx
  apply Real.exp_le_exp.mpr
  have : x ^ 2 ≤ y ^ 2 := by nlinarith
  nlinarith

/-- `∫_0^T e^{−a x²} ≤ ½√(π/a)` for `T ≥ 0`, `a > 0`. -/
theorem integral_exp_neg_mul_sq_le_half {a T : ℝ} (ha : 0 < a) (hT : 0 ≤ T) :
    ∫ x in (0:ℝ)..T, Real.exp (-a * x ^ 2) ≤ √(π / a) / 2 := by
  rw [intervalIntegral.integral_of_le hT, ← integral_gaussian_Ioi a]
  refine setIntegral_mono_set (integrable_exp_neg_mul_sq ha).integrableOn ?_
    (Ioc_subset_Ioi_self).eventuallyLE
  exact Filter.Eventually.of_forall fun x => (Real.exp_pos _).le

/-- **Gaussian sum, above.**  `Σ_{i<n} e^{−a (i+1)²} ≤ ½√(π/a)`. -/
theorem sum_exp_neg_mul_succ_sq_le {a : ℝ} (ha : 0 < a) (n : ℕ) :
    ∑ i ∈ Finset.range n, Real.exp (-a * ((i : ℝ) + 1) ^ 2) ≤ √(π / a) / 2 := by
  have hanti := antitoneOn_exp_neg_mul_sq ha.le (Icc (0:ℝ) (0 + n))
    (fun x hx => hx.1)
  have h := AntitoneOn.sum_le_integral hanti
  have hI := integral_exp_neg_mul_sq_le_half ha (by positivity : (0:ℝ) ≤ 0 + n)
  calc ∑ i ∈ Finset.range n, Real.exp (-a * ((i : ℝ) + 1) ^ 2)
      = ∑ i ∈ Finset.range n, Real.exp (-a * ((0:ℝ) + ((i + 1 : ℕ) : ℝ)) ^ 2) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        push_cast; ring_nf
    _ ≤ ∫ x in (0:ℝ)..0 + n, Real.exp (-a * x ^ 2) := h
    _ ≤ √(π / a) / 2 := hI

/-- The tail of the Gaussian integral: `∫_T^∞ e^{−a x²} ≤ e^{−a T²}/(a T)`. -/
theorem integral_Ioi_exp_neg_mul_sq_le {a T : ℝ} (ha : 0 < a) (hT : 0 < T) :
    ∫ x in Ioi T, Real.exp (-a * x ^ 2) ≤ Real.exp (-a * T ^ 2) / (a * T) := by
  have hc : -(a * T) < 0 := by nlinarith
  have hint1 : IntegrableOn (fun x : ℝ => Real.exp (-a * x ^ 2)) (Ioi T) :=
    (integrable_exp_neg_mul_sq ha).integrableOn
  have hint2 : IntegrableOn (fun x : ℝ => Real.exp (-(a * T) * x)) (Ioi T) :=
    integrableOn_exp_mul_Ioi hc T
  have hle : ∫ x in Ioi T, Real.exp (-a * x ^ 2)
      ≤ ∫ x in Ioi T, Real.exp (-(a * T) * x) := by
    refine setIntegral_mono_on hint1 hint2 measurableSet_Ioi fun x hx => ?_
    have hx : T < x := hx
    apply Real.exp_le_exp.mpr
    have : T * x ≤ x ^ 2 := by nlinarith
    nlinarith
  rw [integral_exp_mul_Ioi hc T] at hle
  have heq : -Real.exp (-(a * T) * T) / -(a * T) = Real.exp (-a * T ^ 2) / (a * T) := by
    rw [neg_div_neg_eq]; congr 1; ring_nf
  linarith [heq]

/-- **Gaussian sum, below.**
`Σ_{m<n+1} e^{−a m²} ≥ ½√(π/a) − e^{−a (n+1)²}/(a (n+1))`. -/
theorem half_sqrt_sub_tail_le_sum_exp_neg_mul_sq {a : ℝ} (ha : 0 < a) (n : ℕ) :
    √(π / a) / 2 - Real.exp (-a * ((n : ℝ) + 1) ^ 2) / (a * ((n : ℝ) + 1))
      ≤ ∑ m ∈ Finset.range (n + 1), Real.exp (-a * (m : ℝ) ^ 2) := by
  set T : ℝ := (n : ℝ) + 1 with hTdef
  clear_value T
  have hT : 0 < T := by rw [hTdef]; positivity
  -- left Riemann sum dominates the integral over `[0, T]`
  have hanti := antitoneOn_exp_neg_mul_sq ha.le (Icc (0:ℝ) (0 + ((n + 1 : ℕ) : ℝ)))
    (fun x hx => hx.1)
  have hsum := AntitoneOn.integral_le_sum hanti
  have hsum' : ∫ x in (0:ℝ)..T, Real.exp (-a * x ^ 2)
      ≤ ∑ m ∈ Finset.range (n + 1), Real.exp (-a * (m : ℝ) ^ 2) := by
    have e1 : (0:ℝ) + ((n + 1 : ℕ) : ℝ) = T := by rw [hTdef]; push_cast; ring
    rw [e1] at hsum
    calc ∫ x in (0:ℝ)..T, Real.exp (-a * x ^ 2)
        ≤ ∑ i ∈ Finset.range (n + 1), Real.exp (-a * ((0:ℝ) + i) ^ 2) := hsum
      _ = ∑ m ∈ Finset.range (n + 1), Real.exp (-a * (m : ℝ) ^ 2) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [zero_add]
  -- the half-line integral splits at `T`
  have hsplit : √(π / a) / 2
      = (∫ x in (0:ℝ)..T, Real.exp (-a * x ^ 2)) + ∫ x in Ioi T, Real.exp (-a * x ^ 2) := by
    rw [← integral_gaussian_Ioi a, intervalIntegral.integral_of_le hT.le,
      ← Ioc_union_Ioi_eq_Ioi hT.le]
    have hdisj : Disjoint (Ioc (0:ℝ) T) (Ioi T) :=
      Set.disjoint_left.mpr fun x hx1 hx2 => absurd hx1.2 (not_le.mpr hx2)
    rw [setIntegral_union hdisj measurableSet_Ioi
      (integrable_exp_neg_mul_sq ha).integrableOn (integrable_exp_neg_mul_sq ha).integrableOn]
  have htail := integral_Ioi_exp_neg_mul_sq_le ha hT
  rw [hsplit]
  linarith

end QOU.MathlibExt
