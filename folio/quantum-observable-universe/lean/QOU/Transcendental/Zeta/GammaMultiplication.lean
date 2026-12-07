import MathlibExt.RootsOfUnityProduct
import QOU.Core.GammaMultiplicationAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# Gauss's multiplication formula for `Γ`, proved

Archimedean step: T1 gauss_multiplication

For every `n ≥ 1` and every `z ∈ ℂ`,
`∏_{k<n} Γ(z + k/n) = (2π)^{(n−1)/2} n^{1/2 − nz} Γ(nz)`
(Gauss 1812; Artin, *The Gamma Function*, §3). Mathlib has only `n = 2`
(`Complex.Gamma_mul_Gamma_add_half`); this file proves every `n`, with no axioms beyond Lean's core three, by
the route Mathlib uses for `n = 2`:

* `GaussReal.G_eq_Gamma` : `G_n(x) = n^{x−1} ∏_{k<n} Γ((x+k)/n) / P_n(1)` is log-convex, has
  `G(x+1) = x G(x)` and `G(1) = 1`, so `G = Γ` on `x > 0` (Bohr–Mollerup,
  `Real.eq_Gamma_of_log_convex`). This is the archimedean input.
* `prod_sin_pi_div` : `2^{n−1} ∏_{k=1}^{n−1} sin(πk/n) = n`, from the algebraic identity
  `∏ (1 − ζ^k) = n` (`MathlibExt.RootsOfUnityProduct`) by taking absolute values.
* `GaussReal.P_one_eq` : `∏_{k=1}^{n−1} Γ(k/n) = (2π)^{(n−1)/2} / √n`, by pairing `k` with
  `n − k` in Euler's reflection formula and using the sine product.
* `GaussReal.prod_Gamma_add_div` : the formula for real `x > 0`.
* `gauss_multiplication` : the formula for all `z ∈ ℂ`, by the identity theorem applied to the
  entire functions `∏ 1/Γ(z + k/n)` and `(2π)^{−(n−1)/2} n^{nz − 1/2} / Γ(nz)`.

The only analysis is Bohr–Mollerup (log-convexity) and the identity theorem; the constant is
algebra (roots of unity) plus Euler reflection.
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication

open Complex Finset RootsOfUnityProduct
open scoped Real Topology

noncomputable section

/-- `1 - e^{2iθ} = -2i sin θ e^{iθ}`. -/
theorem one_sub_exp_two_mul (θ : ℂ) : 1 - exp (2 * θ * I) = -2 * I * sin θ * exp (θ * I) := by
  rw [sin, show 2 * θ * I = θ * I + θ * I by ring, exp_add]
  have h1 : exp (-θ * I) * exp (θ * I) = 1 := by rw [← exp_add]; simp
  have h2 : I * I = -1 := I_mul_I
  linear_combination (-1 : ℂ) * h1 + (exp (-θ * I) * exp (θ * I) - exp (θ * I) * exp (θ * I)) * h2

/-- `|1 − e^{2iθ}| = 2|sin θ|` for real `θ`. -/
theorem norm_one_sub_exp_two_mul (θ : ℝ) :
    ‖1 - exp (2 * (θ : ℂ) * I)‖ = 2 * |Real.sin θ| := by
  rw [one_sub_exp_two_mul, norm_mul, norm_mul, norm_mul, norm_exp_ofReal_mul_I, ← ofReal_sin,
    norm_real, norm_neg, norm_I, Real.norm_eq_abs]
  norm_num

/-- `2^{n−1} ∏_{k=1}^{n−1} sin(πk/n) = n`: absolute values of `∏ (1 − ζ^k) = n`. -/
theorem prod_sin_pi_div (n : ℕ) (hn : 0 < n) :
    2 ^ (n - 1) * ∏ k ∈ range (n - 1), Real.sin (π * ((1 + k) / n)) = n := by
  have hζ := isPrimitiveRoot_exp n hn.ne'
  have h := prod_one_sub_pow_eq hn hζ
  rw [prod_Ico_eq_prod_range] at h
  have h2 := congrArg norm h
  rw [norm_prod, norm_natCast] at h2
  rw [show (2 : ℝ) ^ (n - 1) = ∏ _k ∈ range (n - 1), (2 : ℝ) by simp, ← prod_mul_distrib]
  refine Eq.trans (prod_congr rfl fun k hk => ?_) h2
  have hk' : (k : ℝ) + 1 < n := by
    have := mem_range.mp hk; exact_mod_cast (by omega : k + 1 < n)
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  have hθ : 0 < π * ((1 + k) / n) := by positivity
  have hθ' : π * ((1 + k) / n) < π := by
    rw [mul_lt_iff_lt_one_right Real.pi_pos, div_lt_one hnR]; linarith
  rw [← exp_nat_mul, show ((1 + k : ℕ) : ℂ) * (2 * π * I / n) =
      2 * ((π * ((1 + k) / n) : ℝ) : ℂ) * I by push_cast; ring,
    norm_one_sub_exp_two_mul, abs_of_pos (Real.sin_pos_of_pos_of_lt_pi hθ hθ')]

namespace GaussReal
open Real Set

/-- The product `P_n(x) = ∏_{k<n} Γ((x+k)/n)`. -/
noncomputable def P (n : ℕ) (x : ℝ) : ℝ := ∏ k ∈ range n, Real.Gamma ((x + k) / n)

/-- `P_n(x) > 0` for `x > 0`. -/
theorem P_pos (n : ℕ) {x : ℝ} (hx : 0 < x) : 0 < P n x := by
  rcases n.eq_zero_or_pos with rfl | hn
  · simp [P]
  refine prod_pos fun k _ => Gamma_pos_of_pos ?_
  have : (0 : ℝ) < n := by exact_mod_cast hn
  positivity

/-- `P_n(x+1) = (x/n) P_n(x)`: the factor `Γ((x+n)/n)` is `(x/n) Γ(x/n)`. -/
theorem P_add_one (n : ℕ) (hn : 0 < n) {x : ℝ} (hx : 0 < x) :
    P n (x + 1) = x / n * P n x := by
  have hnR : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have hG : Real.Gamma (x / n) ≠ 0 := (Gamma_pos_of_pos (by positivity)).ne'
  have key := QOU.Core.GammaMultiplicationAlgebra.translate_prod Real.Gamma (1 / n) x n
    (by field_simp) (by
      rw [show 1 / (n : ℝ) * x = x / n by ring]
      exact Real.Gamma_add_one (by positivity))
  simp only [one_div, inv_mul_eq_div] at key
  have hP1 : P n (x + 1) = ∏ k ∈ range n, Real.Gamma ((x + 1 + k) / n) := rfl
  have hP : P n x = ∏ k ∈ range n, Real.Gamma ((x + k) / n) := rfl
  rw [hP1, hP]
  refine mul_left_cancel₀ hG ?_
  rw [key]; ring

/-- `x ↦ log Γ((x+k)/n)` is convex on `x > 0`. -/
theorem convexOn_log_Gamma_affine (n : ℕ) (hn : 0 < n) (k : ℕ) :
    ConvexOn ℝ (Ioi 0) fun x : ℝ => Real.log (Real.Gamma ((x + k) / n)) := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨convex_Ioi 0, fun x hx y hy a b ha hb hab => ?_⟩
  have hx' : (x + k) / n ∈ Ioi (0 : ℝ) := by
    have : (0 : ℝ) < x := hx; simp only [Set.mem_Ioi]; positivity
  have hy' : (y + k) / n ∈ Ioi (0 : ℝ) := by
    have : (0 : ℝ) < y := hy; simp only [Set.mem_Ioi]; positivity
  have := convexOn_log_Gamma.2 hx' hy' ha hb hab
  simp only [smul_eq_mul, Function.comp_apply] at this ⊢
  convert this using 3
  linear_combination (-(k : ℝ) / n) * hab

/-- `x ↦ ∑_{k<m} log Γ((x+k)/n)` is convex on `x > 0`. -/
theorem convexOn_sum_log_Gamma (n : ℕ) (hn : 0 < n) (m : ℕ) :
    ConvexOn ℝ (Ioi 0) fun x : ℝ => ∑ k ∈ range m, Real.log (Real.Gamma ((x + k) / n)) := by
  induction m with
  | zero => simpa using convexOn_const (0 : ℝ) (convex_Ioi (0 : ℝ))
  | succ m ih =>
    simp_rw [sum_range_succ]; exact ih.add (convexOn_log_Gamma_affine n hn m)

/-- The Bohr–Mollerup normalisation `G_n(x) = n^{x-1} P_n(x) / P_n(1)`. -/
noncomputable def G (n : ℕ) (x : ℝ) : ℝ := (n : ℝ) ^ (x - 1) * P n x / P n 1

/-- Bohr–Mollerup: `G_n = Γ` on `x > 0`. -/
theorem G_eq_Gamma (n : ℕ) (hn : 0 < n) {x : ℝ} (hx : 0 < x) : G n x = Real.Gamma x := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  have hP1 := P_pos n one_pos
  refine eq_Gamma_of_log_convex ?_ (fun {y} hy => ?_) (fun {y} hy => ?_) ?_ hx
  · have hlog : 0 ≤ Real.log n := Real.log_nonneg (by exact_mod_cast hn)
    refine ((((convexOn_id (convex_Ioi (0 : ℝ))).smul hlog).add
      (convexOn_sum_log_Gamma n hn n)).add_const (-Real.log n - Real.log (P n 1))).congr ?_
    intro y hy
    have hy : (0 : ℝ) < y := hy
    have hGk : ∀ k ∈ range n, Real.Gamma ((y + k) / n) ≠ 0 := fun k _ =>
      (Gamma_pos_of_pos (by positivity)).ne'
    simp only [Function.comp_apply, G, Pi.add_apply, smul_eq_mul, id]
    rw [Real.log_div (mul_pos (by positivity) (P_pos n hy)).ne' hP1.ne',
      Real.log_mul (by positivity) (P_pos n hy).ne', Real.log_rpow hnR, show P n y = ∏ k ∈ range n, Real.Gamma ((y + k) / n) from rfl, Real.log_prod _ _ hGk]
    ring
  · rw [G, G, P_add_one n hn hy, add_sub_cancel_right, Real.rpow_sub hnR, Real.rpow_one]
    field_simp
  · unfold G; have := P_pos n hy; positivity
  · simp [G, hP1.ne']

/-- `(∏_{k=1}^{n−1} Γ(k/n))² = (2π)^{n−1} / n` (reflection + sine product), `n = m + 1`. -/
theorem P_one_sq (m : ℕ) :
    P (m + 1) 1 ^ 2 = (2 * π) ^ m / (m + 1 : ℕ) := by
  set n := m + 1 with hn
  have hnR : (0 : ℝ) < n := by exact_mod_cast Nat.succ_pos m
  have hP : P n 1 = ∏ k ∈ range m, Real.Gamma ((1 + k) / n) := by
    rw [P, hn, prod_range_succ, ← hn]
    rw [show (1 + ((m : ℕ) : ℝ)) / n = 1 by rw [hn]; push_cast; field_simp; ring, Real.Gamma_one,
      mul_one]
  have hsin := prod_sin_pi_div n (Nat.succ_pos m)
  rw [show n - 1 = m by omega] at hsin
  have hrefl : ∀ k ∈ range m, Real.Gamma ((1 + k) / n) * Real.Gamma ((1 + ((m - 1 - k : ℕ) : ℝ)) / n) *
      Real.sin (π * ((1 + k) / n)) = π := by
    intro k hk
    have hk := mem_range.mp hk
    have hk' : (k : ℝ) + 1 < n := by rw [hn]; exact_mod_cast (by omega : k + 1 < m + 1)
    have hθ : 0 < π * ((1 + k) / n) := by positivity
    have hθ' : π * ((1 + k) / n) < π := by
      rw [mul_lt_iff_lt_one_right Real.pi_pos, div_lt_one hnR]; linarith
    have hs := (Real.sin_pos_of_pos_of_lt_pi hθ hθ').ne'
    have hrf : (1 + ((m - 1 - k : ℕ) : ℝ)) / n = 1 - (1 + k) / n := by
      have h := congrArg (Nat.cast (R := ℝ)) (show m - 1 - k + k + 1 = m by omega)
      push_cast at h
      rw [hn]; push_cast; field_simp; linarith
    rw [hrf, Real.Gamma_mul_Gamma_one_sub]
    exact div_mul_cancel₀ _ hs
  have key := QOU.Core.GammaMultiplicationAlgebra.reflection_prod_sq
    (fun k => Real.Gamma ((1 + k) / n)) (fun k => Real.sin (π * ((1 + k) / n))) π m n hrefl hsin
  rw [hP, sq, eq_div_iff hnR.ne']
  linear_combination key

/-- `P_n(1) = ∏_{k=1}^{n} Γ(k/n) = (2π)^{(n−1)/2} n^{−1/2}`. -/
theorem P_one_eq (n : ℕ) (hn : 0 < n) :
    P n 1 = (2 * π) ^ (((n : ℝ) - 1) / 2) * (n : ℝ) ^ (-(1 / 2 : ℝ)) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hnR : (0 : ℝ) < (m + 1 : ℕ) := by exact_mod_cast Nat.succ_pos m
  have h2π : (0 : ℝ) < 2 * π := by positivity
  refine (pow_left_inj₀ (P_pos _ one_pos).le (by positivity) two_ne_zero).1 ?_
  rw [P_one_sq]
  conv_rhs => rw [mul_pow, ← Real.rpow_mul_natCast h2π.le, ← Real.rpow_mul_natCast hnR.le]
  push_cast
  rw [show ((m : ℝ) + 1 - 1) / 2 * 2 = m by ring, show -(1 / 2 : ℝ) * 2 = -1 by norm_num,
    Real.rpow_neg_one, Real.rpow_natCast, div_eq_mul_inv]

/-- **Gauss multiplication formula**, real form, for `x > 0`. -/
theorem prod_Gamma_add_div (n : ℕ) (hn : 0 < n) {x : ℝ} (hx : 0 < x) :
    ∏ k ∈ range n, Real.Gamma (x + k / n) =
      (2 * π) ^ (((n : ℝ) - 1) / 2) * (n : ℝ) ^ ((1 : ℝ) / 2 - n * x) * Real.Gamma (n * x) := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  have h := G_eq_Gamma n hn (mul_pos hnR hx)
  have hPx : P n (n * x) = ∏ k ∈ range n, Real.Gamma (x + k / n) :=
    prod_congr rfl fun k _ => by congr 1; field_simp
  rw [G, hPx, P_one_eq n hn, div_eq_iff (by positivity)] at h
  have hne : (n : ℝ) ^ (n * x - 1) ≠ 0 := (Real.rpow_pos_of_pos hnR _).ne'
  rw [← mul_right_inj' hne, h, show (1 : ℝ) / 2 - n * x = -(1 / 2) - (n * x - 1) by ring,
    Real.rpow_sub hnR]
  field_simp
  rw [← Real.rpow_add hnR, ← Real.rpow_add hnR]
  ring_nf

end GaussReal

/-- **Gauss multiplication formula** over `ℂ`. -/
theorem gauss_multiplication (n : ℕ) (hn : 1 ≤ n) (z : ℂ) :
    ∏ k ∈ range n, Gamma (z + k / n) =
      (2 * π) ^ (((n : ℂ) - 1) / 2) * (n : ℂ) ^ ((1 : ℂ) / 2 - n * z) * Gamma (n * z) := by
  have hn0 : (n : ℂ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  suffices (fun z : ℂ => ∏ k ∈ range n, (Gamma (z + k / n))⁻¹) = fun z : ℂ =>
      ((2 * π : ℂ) ^ (((n : ℂ) - 1) / 2))⁻¹ * (n : ℂ) ^ ((n : ℂ) * z - 1 / 2) *
        (Gamma ((n : ℂ) * z))⁻¹ by
    have h := congr_arg Inv.inv (congr_fun this z)
    simp only [prod_inv_distrib, inv_inv, mul_inv] at h
    rw [h, ← cpow_neg, neg_sub]
  have h1 : AnalyticOnNhd ℂ (fun z : ℂ => ∏ k ∈ range n, (Gamma (z + k / n))⁻¹) Set.univ := by
    refine DifferentiableOn.analyticOnNhd ?_ isOpen_univ
    refine (Differentiable.fun_finset_prod fun k _ => ?_).differentiableOn
    exact differentiable_one_div_Gamma.comp (differentiable_id.add (differentiable_const _))
  have h2 : AnalyticOnNhd ℂ (fun z : ℂ =>
      ((2 * π : ℂ) ^ (((n : ℂ) - 1) / 2))⁻¹ * (n : ℂ) ^ ((n : ℂ) * z - 1 / 2) *
        (Gamma ((n : ℂ) * z))⁻¹) Set.univ := by
    refine DifferentiableOn.analyticOnNhd ?_ isOpen_univ
    refine (Differentiable.mul ?_ ?_).differentiableOn
    · refine (differentiable_const _).mul fun t => ?_
      exact DifferentiableAt.const_cpow ((differentiableAt_id.const_mul _).sub_const _) (Or.inl hn0)
    · exact differentiable_one_div_Gamma.comp (differentiable_id.const_mul _)
  have h3 : Filter.Tendsto ((↑) : ℝ → ℂ) (𝓝[≠] 1) (𝓝[≠] 1) := by
    rw [tendsto_nhdsWithin_iff]; constructor
    · exact tendsto_nhdsWithin_of_tendsto_nhds continuous_ofReal.continuousAt
    · exact eventually_nhdsWithin_iff.mpr (Filter.Eventually.of_forall fun t ht => ofReal_ne_one.mpr ht)
  refine AnalyticOnNhd.eq_of_frequently_eq h1 h2 (h3.frequently ?_)
  refine ((Filter.Eventually.filter_mono nhdsWithin_le_nhds) ?_).frequently
  refine (eventually_gt_nhds zero_lt_one).mp (Filter.Eventually.of_forall fun t ht => ?_)
  have hR := GaussReal.prod_Gamma_add_div n (by omega) ht
  have hR' := congrArg ((↑) : ℝ → ℂ) hR
  push_cast [← Gamma_ofReal] at hR'
  rw [ofReal_cpow (by positivity), ofReal_cpow (by positivity)] at hR'
  push_cast at hR'
  rw [prod_inv_distrib, hR', mul_inv, mul_inv, ← cpow_neg (n : ℂ), neg_sub]

end

end QOU.Transcendental.Zeta.GammaMultiplication
