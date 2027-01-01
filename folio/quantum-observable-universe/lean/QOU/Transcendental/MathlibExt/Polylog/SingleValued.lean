import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ExistsSvPartNeZero
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ReflectedPolylogEqSum
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.CoeffRadialPolyOddOfExpansion

/-!
# Single-valued polylogarithms are determined modulo products

For real numbers `c 0 = 1, c 1, …, c n` let `f_c` be the imaginary part (even `n`) or the real part (odd `n`) of `∑_{r<n} c_r (log|z|)^r Li_{n-r}(z) + c_n (log|z|)^n` on the unit
disc, continued to the plane by `f_c(1/z) = (-1)^{n+1} f_c(z)` (`reflectedPolylog`). The single-valued polylogarithm `D_n` (`singleValued`) has `c_r = (-1)^r / r!` for `r < n` and
`c_n = 1 / (2 n!)` (Zagier 1990, §1).

The function `t ↦ f_c(eᵗ u)` is even for `|u| = 1`. Each `Li_m(eᵗ u)` has the one-sided Taylor expansion `∑ tⁱ/i! · Li_{m-i}(u)` of order `m`, by induction on `m`
(`polylog_radial_taylor`). So `f_c` has a Taylor expansion of order `n` across the circle exactly if the odd coefficients of its one-sided expansion vanish. These are
`∑_{r≤k} c_r / (k-r)!` times a value that is not zero at some `u`. So the condition says that `c(x) eˣ` is even below degree `n`, and that `c_n` is adjusted
(`radial_expansion_iff`).

Archimedean step: T2 radial_expansion_iff

-- Ref: [zagier1990] DOI 10.1007/BF01453591
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- **`D_n` is the only choice modulo products.** A correction of `Li_n` by products with powers of the logarithm has a Taylor expansion of order `n`
across the unit circle, along every ray, exactly if it is `D_n` plus a combination of the products `log ^ i · D_{n-i}` with `i > 0` even. -/
theorem radial_expansion_iff {n : ℕ} {c : ℕ → ℝ} (hc0 : c 0 = 1) :
    (∀ u : ℂ, ‖u‖ = 1 → u ≠ 1 → ∃ p : Polynomial ℝ,
      (fun t : ℝ => reflectedPolylog n c (Complex.exp t * u) - p.eval t) =o[𝓝[≠] 0] fun t : ℝ => t ^ n) ↔
    ∃ b : ℕ → ℝ, b 0 = 1 ∧ ∀ z : ℂ, reflectedPolylog n c z =
      ∑ i ∈ (Finset.range n).filter Even, b i * Real.log ‖z‖ ^ i * singleValued (n - i) z := by
  have he : ∀ k : ℕ, (k.factorial : ℝ) * (1 / (k.factorial : ℝ)) = 1 := fun k => mul_one_div_cancel (by exact_mod_cast k.factorial_ne_zero)
  constructor
  · intro h
    have hS : ∀ k < n, Odd k → ∑ r ∈ Finset.range (k + 1), c r * (1 / ((k - r).factorial : ℝ)) = 0 := fun k hk ho => by
      obtain ⟨u, hu, h1, h2⟩ := exists_svPart_boundaryPolylog_ne_zero (n := n) (m := n - k) (by omega) (by
        rw [Nat.even_sub hk.le]; have := Nat.not_even_iff_odd.2 ho; tauto)
      have h3 := coeff_radialPoly_odd_of_expansion hu h1 (h u hu h1) ho hk.le
      rw [radialPoly, MathlibExt.coeff_sum_monomial, if_pos hk.le, radialCoeff, MathlibExt.sum_filter_le hk, if_neg hk.ne', add_zero] at h3
      exact (mul_eq_zero.1 h3).resolve_left h2
    refine ⟨fun i => ∑ s ∈ Finset.range (i + 1), c s * (1 / ((i - s).factorial : ℝ)), by simp [hc0], ?_⟩
    have hE' : ∀ r < n, c r = ∑ i ∈ (Finset.range (r + 1)).filter Even,
        (∑ s ∈ Finset.range (i + 1), c s * (1 / ((i - s).factorial : ℝ))) * ((-1) ^ (r - i) / ((r - i).factorial : ℝ)) := fun r hr => by
      rw [MathlibExt.eq_sum_even_of_convolution (e := fun k => 1 / (k.factorial : ℝ)) (MathlibExt.sum_alternating_mul he) hS r hr]
      simp only [div_eq_mul_one_div ((-1 : ℝ) ^ _)]
    refine reflectedPolylog_eq_sum hE' fun hne => ?_
    have h3 := coeff_radialPoly_odd_of_expansion (u := -1) (by simp) (by norm_num [Complex.ext_iff]) (h (-1) (by simp) (by norm_num [Complex.ext_iff]))
      (Nat.not_even_iff_odd.1 hne) le_rfl
    have h1n : svPart n 1 = 1 := by rw [svPart, if_neg hne]; simp
    rw [radialPoly, MathlibExt.coeff_sum_monomial, if_pos le_rfl, radialCoeff, MathlibExt.sum_filter_le_self, if_pos rfl, Nat.sub_self,
      svPart_boundaryPolylog_zero hne (by simp) (by norm_num [Complex.ext_iff]), h1n, mul_one] at h3
    have h4 : ∑ r ∈ Finset.range n, c r * (1 / ((n - r).factorial : ℝ)) =
        ∑ i ∈ (Finset.range n).filter Even, (∑ s ∈ Finset.range (i + 1), c s * (1 / ((i - s).factorial : ℝ))) * (1 / ((n - i).factorial : ℝ)) := by
      set b : ℕ → ℝ := fun i => ∑ s ∈ Finset.range (i + 1), c s * (1 / ((i - s).factorial : ℝ))
      have h5 : ∀ r ∈ Finset.range n, c r * (1 / ((n - r).factorial : ℝ)) = ∑ i ∈ (Finset.range n).filter Even,
          if i ≤ r then b i * ((-1) ^ (r - i) / ((r - i).factorial : ℝ)) * (1 / ((n - r).factorial : ℝ)) else 0 := fun r hr => by
        have hr := Finset.mem_range.1 hr
        rw [hE' r hr, Finset.sum_mul, ← Finset.sum_filter, Finset.filter_filter]
        refine Finset.sum_congr ?_ fun _ _ => rfl
        ext i
        simp only [Finset.mem_filter, Finset.mem_range]
        constructor
        · rintro ⟨h1, h2⟩; exact ⟨by omega, h2, by omega⟩
        · rintro ⟨h1, h2, h3⟩; exact ⟨by omega, h2⟩
      rw [Finset.sum_congr rfl h5, Finset.sum_comm]
      refine Finset.sum_congr rfl fun i hi => ?_
      obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hi
      have h1 := Finset.mem_range.1 h1
      have ho : Odd (n - i) := by
        rw [Nat.odd_sub h1.le]; simp [h2, Nat.not_even_iff_odd.1 hne]
      have h6 := MathlibExt.sum_alternating_mul_lt he (k := n - i) (by omega)
      rw [ho.neg_one_pow] at h6
      conv_lhs => rw [show n = i + (n - i) by omega, Finset.sum_range_add]
      rw [Finset.sum_eq_zero (s := Finset.range i), zero_add]
      · have h7 : ∀ r ∈ Finset.range (n - i), (if i ≤ i + r then b i * ((-1) ^ (i + r - i) / ((i + r - i).factorial : ℝ)) *
            (1 / ((i + (n - i) - (i + r)).factorial : ℝ)) else 0) = b i * (((-1) ^ r * (1 / (r.factorial : ℝ))) * (1 / ((n - i - r).factorial : ℝ))) := fun r hr => by
          rw [if_pos (Nat.le_add_right _ _), Nat.add_sub_cancel_left, show i + (n - i) - (i + r) = n - i - r by omega, mul_assoc, div_eq_mul_one_div ((-1 : ℝ) ^ r)]
        rw [Finset.sum_congr rfl h7, ← Finset.mul_sum, h6]; ring
      · intro r hr
        rw [if_neg (by have := Finset.mem_range.1 hr; omega)]
    have h8 : ∀ i ∈ (Finset.range n).filter Even, (∑ s ∈ Finset.range (i + 1), c s * (1 / ((i - s).factorial : ℝ))) * (1 / (2 * ((n - i).factorial : ℝ))) =
        (∑ s ∈ Finset.range (i + 1), c s * (1 / ((i - s).factorial : ℝ))) * (1 / ((n - i).factorial : ℝ)) * (1 / 2) := fun i _ => by
      rw [mul_assoc, one_div_mul_one_div, mul_comm (2 : ℝ)]
    rw [Finset.sum_congr rfl h8, ← Finset.sum_mul, ← h4]
    linarith
  · rintro ⟨b, -, hb⟩ u hu h1
    refine ⟨∑ i ∈ (Finset.range n).filter Even, Polynomial.monomial i (b i) * radialPoly (n - i) (ramakrishnanCoeff (n - i)) u, ?_⟩
    have h2 : ∀ t : ℝ, reflectedPolylog n c (Complex.exp t * u) -
        (∑ i ∈ (Finset.range n).filter Even, Polynomial.monomial i (b i) * radialPoly (n - i) (ramakrishnanCoeff (n - i)) u).eval t =
        ∑ i ∈ (Finset.range n).filter Even, b i * t ^ i *
          (singleValued (n - i) (Complex.exp t * u) - (radialPoly (n - i) (ramakrishnanCoeff (n - i)) u).eval t) := fun t => by
      rw [hb, norm_exp_mul_of_norm_one hu, Real.log_exp, Polynomial.eval_finset_sum, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Polynomial.eval_mul, Polynomial.eval_monomial]; ring
    simp only [h2]
    refine IsLittleO.fun_sum fun i hi => ?_
    have h3 : (fun t : ℝ => b i * t ^ i) =O[𝓝[≠] 0] fun t : ℝ => t ^ i := (isBigO_refl _ _).const_mul_left _
    refine (h3.mul_isLittleO (singleValued_radial_taylor (n - i) hu h1)).congr_right fun t => ?_
    rw [← pow_add, Nat.add_sub_cancel' (Finset.mem_range.1 (Finset.mem_filter.1 hi).1).le]

end Polylog
