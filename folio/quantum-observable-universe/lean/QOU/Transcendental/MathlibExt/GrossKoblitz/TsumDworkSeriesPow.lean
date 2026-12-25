import QOU.Transcendental.MathlibExt.GrossKoblitz.HasSumCoeffPow

/-!
# Gross–Koblitz formula: `tsum_dworkSeries_pow`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 tsum_dworkSeries_pow
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E] [CompleteSpace E] [IsUltrametricDist E]

/-- **Dwork's series takes `p`-th roots of unity as values** at the Teichmüller points `x^p = x`. -/
theorem tsum_dworkSeries_pow (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) {x : ℤ_[p]}
    (hx : x ^ p = x) : (∑' n, dworkSeries p ϖ n * algebraMap ℚ_[p] E x ^ n) ^ p = 1 := by
  letI : Algebra ℚ E := ((algebraMap ℚ_[p] E).comp (algebraMap ℚ ℚ_[p])).toAlgebra
  have halg : ∀ q : ℚ, algebraMap ℚ E q = algebraMap ℚ_[p] E (q : ℚ_[p]) := fun q => rfl
  set τ := algebraMap ℚ_[p] E x
  have hp0 : (p : ℚ_[p]) ≠ 0 := Nat.cast_ne_zero.mpr hp.out.ne_zero
  have hτ : τ ^ p = τ := by rw [← map_pow, ← PadicInt.coe_pow, hx]
  have hpE : (p : E) * algebraMap ℚ E (1 / p) = 1 := by
    rw [halg, ← map_natCast (algebraMap ℚ_[p] E), ← map_mul]
    rw [← Rat.cast_natCast, ← Rat.cast_mul, mul_one_div_cancel (Nat.cast_ne_zero.mpr hp.out.ne_zero),
      Rat.cast_one, map_one]
  have hϖp : ϖ ^ p = ϖ * (-(p : E)) := by
    rw [← hϖ, ← pow_succ', Nat.sub_add_cancel hp.out.one_lt.le]
  have hy : (ϖ * τ) ^ p * algebraMap ℚ E (1 / p) = -(ϖ * τ) := by
    rw [mul_pow, hτ, hϖp]; linear_combination (-(ϖ * τ)) * hpE
  -- the exponential `exp(p π τ)`
  have hsum : ∀ z : E, ‖z‖ ≤ ‖ϖ‖ → Summable fun n => PowerSeries.coeff n (expPow 1 ((p : E) * z)) := by
    intro z hz
    have hlt : (p : ℝ)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (by exact_mod_cast hp.out.one_lt)
    refine summable_of_norm_le (g := fun n => ((p : ℝ)⁻¹) ^ n) (fun n => ?_)
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) hlt)
    have hpn : ‖(p : E)‖ = (p : ℝ)⁻¹ := by
      rw [← map_natCast (algebraMap ℚ_[p] E), norm_algebraMap', Padic.norm_p]
    have hf : 0 < ‖(n.factorial : ℚ_[p])‖ := norm_pos_iff.mpr (Nat.cast_ne_zero.mpr n.factorial_ne_zero)
    rw [coeff_expPow_one, halg, norm_mul, norm_algebraMap', mul_pow, norm_mul, norm_pow, hpn, mul_assoc]
    refine mul_le_of_le_one_right (by positivity) ?_
    have hc : ‖(n.factorial : ℚ_[p])‖ * ‖((PowerSeries.coeff n (PowerSeries.exp ℚ) : ℚ) : ℚ_[p])‖ = 1 := by
      rw [← norm_mul, ← Rat.cast_natCast, ← Rat.cast_mul, factorial_mul_coeff_exp, Rat.cast_one, norm_one]
    rw [norm_pow]
    refine le_of_mul_le_mul_left ?_ hf
    rw [mul_one, mul_left_comm, hc, mul_one]
    exact (pow_le_pow_left₀ (norm_nonneg _) hz n).trans (norm_pow_le_factorial hϖ n)
  have hz : ‖ϖ * τ‖ ≤ ‖ϖ‖ := by
    rw [norm_mul, norm_algebraMap', padic_norm_e_of_padicInt]
    exact mul_le_of_le_one_right (norm_nonneg _) (norm_le_one x)
  obtain ⟨M, hM⟩ := hsum _ hz
  obtain ⟨M', hM'⟩ := hsum (-(ϖ * τ)) (by rwa [norm_neg])
  have hMM : M * M' = 1 := by
    have h1 := hasSum_coeff_mul hM hM'
    rw [expPow_mul one_ne_zero, mul_neg, add_neg_cancel, expPow_zero 1 one_ne_zero] at h1
    refine h1.unique ?_
    convert hasSum_ite_eq 0 (1 : E) using 2 with n
    rw [PowerSeries.coeff_one]
  have hMp : HasSum (fun n => PowerSeries.coeff n (expPow p ((p : E) * (ϖ * τ)))) M := by
    refine ((mul_right_injective₀ hp.out.ne_zero).hasSum_iff fun n hn => ?_).mp ?_
    · exact coeff_expPow_of_not_dvd (fun ⟨m, hm⟩ => hn ⟨m, hm.symm⟩) _
    · convert hM using 2 with n
      simp only [Function.comp_apply]
      rw [coeff_expPow_mul hp.out.ne_zero, coeff_expPow_one]
  -- Dwork's series
  have hf : HasSum (fun n => PowerSeries.coeff n (expPow 1 (ϖ * τ) * expPow p (-(ϖ * τ))))
      (∑' n, dworkSeries p ϖ n * τ ^ n) := by
    convert (summable_dworkSeries hp2 hϖ x).hasSum using 2 with n
    rw [← hy, coeff_expPow_mul_expPow hp.out.ne_zero, halg, dworkSeries]; ring
  have h2 := hasSum_coeff_mul (hasSum_coeff_pow hf p) hMp
  rw [mul_pow, expPow_pow one_ne_zero, expPow_pow hp.out.ne_zero, mul_assoc,
    expPow_mul hp.out.ne_zero, mul_neg, neg_add_cancel, expPow_zero p hp.out.ne_zero, mul_one] at h2
  exact mul_right_cancel₀ (left_ne_zero_of_mul_eq_one hMM) ((h2.unique hM).trans (one_mul M).symm)

end MoritaGamma
