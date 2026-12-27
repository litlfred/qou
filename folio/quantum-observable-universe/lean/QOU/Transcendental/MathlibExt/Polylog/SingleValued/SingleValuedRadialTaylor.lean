import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ReflectedPolylogExpNeg
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.CoeffRadialPolyOdd

/-!
# `SingleValued`, `singleValued_radial_taylor`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 singleValued_radial_taylor
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- For even functions a Taylor expansion from the left is one from both sides. -/
theorem isLittleO_punctured_of_even {f g : ℝ → ℝ} {n : ℕ} (hf : ∀ t, f (-t) = f t) (hg : ∀ t, g (-t) = g t)
    (h : (fun t => f t - g t) =o[𝓝[<] 0] fun t : ℝ => t ^ n) : (fun t => f t - g t) =o[𝓝[≠] 0] fun t : ℝ => t ^ n := by
  rw [← Set.Iio_union_Ioi, nhdsWithin_union]
  refine h.sup ?_
  have h1 : Tendsto (fun t : ℝ => -t) (𝓝[>] 0) (𝓝[<] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have := (continuous_neg (G := ℝ)).tendsto 0
      rw [neg_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t (ht : 0 < t)
      exact neg_lt_zero.2 ht
  have h2 := h.comp_tendsto h1
  refine (h2.congr_left fun t => ?_).trans_isBigO (IsBigO.of_bound 1 (Eventually.of_forall fun t => ?_))
  · simp only [Function.comp, hf, hg]
  · simp

theorem eval_neg_of_odd_coeff {P : Polynomial ℝ} (h : ∀ k, Odd k → P.coeff k = 0) (t : ℝ) : P.eval (-t) = P.eval t := by
  rw [Polynomial.eval_eq_sum_range, Polynomial.eval_eq_sum_range]
  refine Finset.sum_congr rfl fun k _ => ?_
  rcases Nat.even_or_odd k with hk | hk
  · rw [hk.neg_pow]
  · rw [h k hk, zero_mul, zero_mul]

theorem reflectedPolylog_left {n : ℕ} {c : ℕ → ℝ} {u : ℂ} (hu : ‖u‖ = 1) {t : ℝ} (ht : t < 0) :
    reflectedPolylog n c (Complex.exp t * u) = correctedPolylog n c (Complex.exp t * u) := by
  rw [reflectedPolylog, if_pos]
  rw [norm_exp_mul_of_norm_one hu]; exact Real.exp_le_one_iff.2 ht.le

/-- `D_n` has a Taylor expansion of order `n` across the unit circle along every ray. -/
theorem singleValued_radial_taylor (n : ℕ) {u : ℂ} (hu : ‖u‖ = 1) (h1 : u ≠ 1) :
    (fun t : ℝ => singleValued n (Complex.exp t * u) - (radialPoly n (ramakrishnanCoeff n) u).eval t) =o[𝓝[≠] 0] fun t : ℝ => t ^ n := by
  refine isLittleO_punctured_of_even (fun t => reflectedPolylog_exp_neg n _ hu t)
    (eval_neg_of_odd_coeff fun k hk => coeff_radialPoly_ramakrishnanCoeff_odd n hu h1 hk) ?_
  refine (correctedPolylog_radial_taylor n (ramakrishnanCoeff n) hu h1).congr' ?_ EventuallyEq.rfl
  filter_upwards [self_mem_nhdsWithin] with t ht
  rw [singleValued, reflectedPolylog_left hu ht]

end Polylog
