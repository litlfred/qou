import QOU.Transcendental.MathlibExt.ConvergentSeries.Evals
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# The value of the geometric series

Archimedean step: T3 evals_geometric
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries

theorem evals_geometric {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (h1 : ρ < 1) (hκ : ‖κ‖ ≤ ρ) (d : ℕ) {p : ℂ⟦X⟧}
    (hp : (1 - X ^ (d + 1)) * p = 1) : Evals ρ κ p (1 - ρ)⁻¹ (1 - κ ^ (d + 1))⁻¹ := by
  have e : p = mk fun n => if d + 1 ∣ n then (1 : ℂ) else 0 := by
    have : (1 - X ^ (d + 1)) * (mk fun n => if d + 1 ∣ n then (1 : ℂ) else 0) = 1 := by
      ext n
      rw [sub_mul, one_mul, map_sub, coeff_X_pow_mul', coeff_mk, coeff_one]
      by_cases h : d + 1 ≤ n
      · rw [if_pos h, coeff_mk, if_neg (by omega : n ≠ 0)]
        simp only [(Nat.dvd_sub_iff_left h dvd_rfl), sub_self]
      · rw [if_neg h, sub_zero]
        rcases Nat.eq_zero_or_pos n with rfl | h0
        · simp
        · rw [if_neg (fun hd => h (Nat.le_of_dvd h0 hd)), if_neg h0.ne']
    exact (mul_left_cancel₀ (left_ne_zero_of_mul_eq_one hp) (hp.trans this.symm))
  have inj : Function.Injective fun i : ℕ => (d + 1) * i := fun a b h => Nat.eq_of_mul_eq_mul_left d.succ_pos h
  have r1 : ρ ^ (d + 1) ≤ ρ := by
    rw [pow_succ]; exact mul_le_of_le_one_left hρ (pow_le_one₀ hρ h1.le)
  refine ⟨⟨(1 - ρ ^ (d + 1))⁻¹, inv_anti₀ (by linarith) (by linarith), ?_⟩, ?_⟩
  · refine (inj.hasSum_iff fun n hn => ?_).1 ?_
    · rw [e, coeff_mk, if_neg (fun ⟨c, hc⟩ => hn ⟨c, hc.symm⟩)]; simp
    · refine (hasSum_geometric_of_lt_one (by positivity) (r1.trans_lt h1)).congr_fun fun n => ?_
      simp only [Function.comp_apply]
      rw [e, coeff_mk, if_pos (dvd_mul_right _ _), norm_one, one_mul, pow_mul]
  · refine (inj.hasSum_iff fun n hn => ?_).1 ?_
    · rw [e, coeff_mk, if_neg (fun ⟨c, hc⟩ => hn ⟨c, hc.symm⟩)]; simp
    · refine (hasSum_geometric_of_norm_lt_one (ξ := κ ^ (d + 1)) ?_).congr_fun fun n => ?_
      · rw [norm_pow]; exact (pow_le_pow_left₀ (norm_nonneg _) hκ _).trans_lt (r1.trans_lt h1)
      · simp only [Function.comp_apply]
        rw [e, coeff_mk, if_pos (dvd_mul_right _ _), one_mul, pow_mul]

end ConvergentSeries
