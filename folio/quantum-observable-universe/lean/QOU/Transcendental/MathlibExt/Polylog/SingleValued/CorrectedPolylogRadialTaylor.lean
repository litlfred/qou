import QOU.Transcendental.MathlibExt.Polylog.SingleValued.PolylogRadialTaylor
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ReflectedPolylogInv

/-!
# `SingleValued`, `correctedPolylog_radial_taylor`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 correctedPolylog_radial_taylor
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- The Taylor polynomial of order `n` at `t = 0` of `t ↦ f_c(eᵗ u)`, from the left. -/
noncomputable def radialPoly (n : ℕ) (c : ℕ → ℝ) (u : ℂ) : Polynomial ℝ :=
  ∑ k ∈ Finset.range (n + 1), Polynomial.monomial k (svPart n (boundaryPolylog (n - k) u) *
    ∑ r ∈ (Finset.range n).filter (· ≤ k), c r * (1 / ((k - r).factorial : ℝ))) + Polynomial.monomial n (c n * svPart n 1)

theorem coeff_radialPoly (n : ℕ) (c : ℕ → ℝ) (u : ℂ) {k : ℕ} (hk : k ≤ n) : (radialPoly n c u).coeff k =
    svPart n (boundaryPolylog (n - k) u) * ∑ r ∈ (Finset.range n).filter (· ≤ k), c r * (1 / ((k - r).factorial : ℝ)) +
      if n = k then c n * svPart n 1 else 0 := by
  rw [radialPoly, Polynomial.coeff_add, Polynomial.finset_sum_coeff, Polynomial.coeff_monomial]
  simp only [Polynomial.coeff_monomial]
  rw [Finset.sum_ite_eq' , if_pos (Finset.mem_range.2 (by omega))]

theorem coeff_radialPoly_of_lt (n : ℕ) (c : ℕ → ℝ) (u : ℂ) {k : ℕ} (hk : n < k) : (radialPoly n c u).coeff k = 0 := by
  rw [radialPoly, Polynomial.coeff_add, Polynomial.finset_sum_coeff, Polynomial.coeff_monomial, if_neg hk.ne, add_zero]
  refine Finset.sum_eq_zero fun i hi => ?_
  rw [Polynomial.coeff_monomial, if_neg]
  have := Finset.mem_range.1 hi
  omega

theorem norm_svPart_le (n : ℕ) (w : ℂ) : ‖svPart n w‖ ≤ ‖w‖ := by
  unfold svPart
  split_ifs
  · exact abs_im_le_norm w
  · exact abs_re_le_norm w

theorem svPart_isLittleO (n : ℕ) {G : ℝ → ℂ} {l : Filter ℝ} {g : ℝ → ℝ} (h : G =o[l] g) : (fun t => svPart n (G t)) =o[l] g :=
  (IsBigO.of_bound 1 (Eventually.of_forall fun t => by rw [one_mul]; exact norm_svPart_le n _)).trans_isLittleO h

/-- The corrected polylogarithm has a one-sided Taylor expansion of order `n` at every point `u ≠ 1` of the unit circle. -/
theorem correctedPolylog_radial_taylor (n : ℕ) (c : ℕ → ℝ) {u : ℂ} (hu : ‖u‖ = 1) (h1 : u ≠ 1) :
    (fun t : ℝ => correctedPolylog n c (Complex.exp t * u) - (radialPoly n c u).eval t) =o[𝓝[<] 0] fun t : ℝ => t ^ n := by
  have key : ∀ t : ℝ, correctedPolylog n c (Complex.exp t * u) - (radialPoly n c u).eval t =
      svPart n (∑ r ∈ Finset.range n, ((c r * t ^ r : ℝ) : ℂ) * (polylog (n - r) (Complex.exp t * u) -
        ∑ i ∈ Finset.range (n - r + 1), (t : ℂ) ^ i / (i.factorial : ℂ) * boundaryPolylog (n - r - i) u)) := fun t => by
    have h2 : (radialPoly n c u).eval t = svPart n (∑ r ∈ Finset.range n, ((c r * t ^ r : ℝ) : ℂ) *
        ∑ i ∈ Finset.range (n - r + 1), (t : ℂ) ^ i / (i.factorial : ℂ) * boundaryPolylog (n - r - i) u) + svPart n ((c n * t ^ n : ℝ) : ℂ) := by
      have h3 : svPart n ((c n * t ^ n : ℝ) : ℂ) = c n * svPart n 1 * t ^ n := by
        have := svPart_ofReal_mul n (c n * t ^ n) 1
        rw [mul_one] at this
        rw [this]; ring
      rw [radialPoly, Polynomial.eval_add, Polynomial.eval_monomial, h3, Polynomial.eval_finset_sum, map_sum]
      congr 1
      simp only [Polynomial.eval_monomial]
      simp only [Finset.mul_sum, Finset.sum_mul, map_sum]
      simp only [Finset.sum_filter]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun r hr => ?_
      have hr := Finset.mem_range.1 hr
      rw [show n + 1 = r + (n - r + 1) by omega, Finset.sum_range_add, Finset.sum_eq_zero, zero_add]
      · refine Finset.sum_congr rfl fun i hi => ?_
        rw [if_pos (Nat.le_add_right _ _), Nat.add_sub_cancel_left, Nat.sub_sub]
        have h4 : ((c r * t ^ r : ℝ) : ℂ) * ((t : ℂ) ^ i / (i.factorial : ℂ) * boundaryPolylog (n - (r + i)) u) =
            ((c r * t ^ r * (t ^ i / i.factorial) : ℝ) : ℂ) * boundaryPolylog (n - (r + i)) u := by push_cast; ring
        rw [h4, svPart_ofReal_mul]; ring
      · intro i hi
        rw [if_neg (by have := Finset.mem_range.1 hi; omega)]
    rw [h2, correctedPolylog, norm_exp_mul_of_norm_one hu, Real.log_exp, map_add, add_sub_add_right_eq_sub, ← map_sub, ← Finset.sum_sub_distrib]
    simp only [mul_sub]
  simp only [key]
  refine svPart_isLittleO n (IsLittleO.sum fun r hr => ?_)
  have hr := Finset.mem_range.1 hr
  have h2 : (fun t : ℝ => ((c r * t ^ r : ℝ) : ℂ)) =O[𝓝[<] 0] fun t : ℝ => t ^ r := by
    refine IsBigO.of_bound |c r| (Eventually.of_forall fun t => ?_)
    rw [Complex.norm_real, norm_mul, Real.norm_eq_abs]
  refine (h2.mul_isLittleO (polylog_radial_taylor (n - r) hu h1)).congr_right fun t => ?_
  rw [← pow_add, Nat.add_sub_cancel' hr.le]

end Polylog
