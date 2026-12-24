import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SumEps

/-!
# `GaroufalidisWheelerConnection`, step 64 of 111: `c_asymp`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 c_asymp
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

variable {q : ℂ}

/-- `(q;q)_∞² c_m - (m + 1 - 2 λ) → 0` -/
theorem c_asymp (hq : ‖q‖ < 1) :
    Tendsto (fun m : ℕ => pochInf q q ^ 2 * cCoef q m - (m + 1 - 2 * lambertSum q)) atTop (𝓝 0) := by
  have cCoef_eq : ∀ (q : ℂ) (k : ℕ), cCoef q k =
      ∑ x ∈ antidiagonal k, (qPoch q x.1)⁻¹ * (qPoch q x.2)⁻¹ := by
    intro q k
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => (qPoch q a)⁻¹ * (qPoch q b)⁻¹)]
    refine sum_congr rfl fun i _ => ?_
    rw [← prod_one_sub_mul_pow, ← prod_one_sub_mul_pow, one_div, mul_inv]; rfl
  obtain ⟨K, h0, hK⟩ := eps_bound hq
  have h1 := (tendsto_add_atTop_iff_nat 1).2 (sum_eps hq).tendsto_sum_nat
  have h2 : Tendsto (fun m : ℕ => ∑ x ∈ antidiagonal m, (1 - tailPoch q x.1) * (1 - tailPoch q x.2)) atTop (𝓝 0) := by
    have t := ((summable_npow hq).mul_right (K * K)).tendsto_atTop_zero
    refine squeeze_zero_norm (fun m => ?_) t
    refine (norm_sum_le _ _).trans ((sum_le_card_nsmul _ _ (‖q‖ ^ m * (K * K)) fun x hx => ?_).trans ?_)
    · rw [norm_mul, ← mem_antidiagonal.1 hx]
      calc _ ≤ (K * ‖q‖ ^ x.1) * (K * ‖q‖ ^ x.2) :=
            mul_le_mul (hK _) (hK _) (norm_nonneg _) (by positivity)
        _ = _ := by rw [pow_add]; ring
    · rw [Finset.Nat.card_antidiagonal, nsmul_eq_mul]; push_cast; exact le_of_eq (by ring)
  have e : ∀ m : ℕ, pochInf q q ^ 2 * cCoef q m - (m + 1 - 2 * lambertSum q) =
      2 * (lambertSum q - ∑ n ∈ range (m + 1), (1 - tailPoch q n)) +
        ∑ x ∈ antidiagonal m, (1 - tailPoch q x.1) * (1 - tailPoch q x.2) := by
    intro m
    have a1 : pochInf q q ^ 2 * cCoef q m = ∑ x ∈ antidiagonal m, tailPoch q x.1 * tailPoch q x.2 := by
      rw [cCoef_eq, mul_sum]; exact sum_congr rfl fun x _ => by unfold tailPoch; ring
    have a2 : ∑ x ∈ antidiagonal m, (1 - tailPoch q x.1) = ∑ n ∈ range (m + 1), (1 - tailPoch q n) :=
      Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a _ => 1 - tailPoch q a) m
    have a3 : ∑ x ∈ antidiagonal m, (1 - tailPoch q x.2) = ∑ n ∈ range (m + 1), (1 - tailPoch q n) := by
      rw [← a2, ← Finset.Nat.sum_antidiagonal_swap]; rfl
    have a4 : ∑ x ∈ antidiagonal m, (1 : ℂ) = m + 1 := by simp
    have a5 : ∑ x ∈ antidiagonal m, tailPoch q x.1 * tailPoch q x.2 =
        ∑ x ∈ antidiagonal m, (1 : ℂ) - ∑ x ∈ antidiagonal m, (1 - tailPoch q x.1) -
          ∑ x ∈ antidiagonal m, (1 - tailPoch q x.2) +
          ∑ x ∈ antidiagonal m, (1 - tailPoch q x.1) * (1 - tailPoch q x.2) := by
      rw [← sum_sub_distrib, ← sum_sub_distrib, ← sum_add_distrib]
      exact sum_congr rfl fun x _ => by ring
    rw [a1, a5, a4, a2, a3]; ring
  simp only [e]
  simpa using ((h1.const_sub (lambertSum q)).const_mul 2).add h2

end QOU.QCalculus.GaroufalidisWheelerConnection
