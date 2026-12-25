import QOU.Transcendental.MathlibExt.GrossKoblitz.NormTsumDworkSeriesSubLe

/-!
# Gross–Koblitz formula: `eq_of_pow_eq_one`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 eq_of_pow_eq_one
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E] [CompleteSpace E] [IsUltrametricDist E]

omit [CompleteSpace E] in
/-- Two `p`-th roots of unity that agree modulo `π²` are equal. -/
theorem eq_of_pow_eq_one {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) {u v : E} (hu : u ^ p = 1)
    (hv : v ^ p = 1) (h : ‖u - v‖ ≤ ‖ϖ‖ ^ 2) : u = v := by
  have hp1 := hp.out.one_lt
  have hv0 : v ≠ 0 := by rintro rfl; rw [zero_pow hp.out.ne_zero] at hv; exact zero_ne_one hv
  have hnv : ‖v‖ = 1 := by
    have := congrArg norm hv
    rw [norm_pow, norm_one] at this
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hp.out.ne_zero).mp this
  by_contra hne
  set w := u / v
  have hw1 : w ≠ 1 := fun h1 => hne ((div_eq_one_iff_eq hv0).mp h1)
  have hwp : w ^ p = 1 := by rw [div_pow, hu, hv, div_one]
  have hprim : IsPrimitiveRoot w p := by
    have := orderOf_eq_prime hwp hw1
    exact this ▸ IsPrimitiveRoot.orderOf w
  have hnw : ‖w‖ = 1 := by
    have := congrArg norm hwp
    rw [norm_pow, norm_one] at this
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hp.out.ne_zero).mp this
  have h1w : ‖1 - w‖ ≤ ‖ϖ‖ ^ 2 := by
    rw [← norm_neg, neg_sub, show w - 1 = (u - v) / v by rw [sub_div, div_self hv0], norm_div, hnv,
      div_one]; exact h
  obtain ⟨n, hn⟩ : ∃ n, p = n + 1 := ⟨p - 1, (Nat.sub_add_cancel hp1.le).symm⟩
  have hprod := (hn ▸ hprim : IsPrimitiveRoot w (n + 1)).prod_one_sub_pow_eq_order
  have h2 : ‖(p : E)‖ ≤ (‖ϖ‖ ^ 2) ^ n := by
    rw [hn, Nat.cast_succ, ← hprod, norm_prod]
    refine (prod_le_prod₀ (fun _ _ => norm_nonneg _) fun k _ => ?_).trans_eq
      ((prod_const _).trans (by rw [card_range]))
    rw [← mul_neg_geom_sum, norm_mul]
    refine (mul_le_of_le_one_right (norm_nonneg _) ?_).trans h1w
    refine IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg zero_le_one fun i _ => ?_
    rw [norm_pow, hnw, one_pow]
  have h3 : p - 1 = n := by omega
  have h4 := norm_uniformizer_pow hϖ
  rw [h3] at h4
  rw [← pow_mul, mul_comm, pow_mul, h4, ← map_natCast (algebraMap ℚ_[p] E), norm_algebraMap',
    Padic.norm_p, sq] at h2
  have h5 : (0 : ℝ) < (p : ℝ)⁻¹ := inv_pos.mpr (Nat.cast_pos.mpr hp.out.pos)
  have h6 : (p : ℝ)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (by exact_mod_cast hp1)
  exact absurd h2 (not_le.mpr (mul_lt_of_lt_one_left h5 h6))

end MoritaGamma
