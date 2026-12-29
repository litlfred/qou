import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The bound for the heat sum over the Hecke tower converges

Bean `qou-zljf`. At most `2^(m²)` partitions have the longest side `m`, each of weight at most `D^(m⁴)` and rate at
least `q^(m-3)`. The series of these bounds converges for `q > 1` and `t > 0` (`tail_summable`): the exponential of
an exponential beats a power of `m`.

Archimedean step: T2 tail_summable
-/

set_option autoImplicit false

namespace QOU.Core.HeckeTowerRates

open Finset Filter Real

/-- The bound for all diagrams of side `m`. For `m < 3` the exponential is at most `1`. -/
noncomputable def sideBound (D q t : ℝ) (m : ℕ) : ℝ :=
  2 ^ m ^ 2 * (D ^ m ^ 4 * if 3 ≤ m then exp (-(t * q ^ (m - 3))) else 1)

theorem tail_summable {D q t : ℝ} (hD : 1 ≤ D) (hq : 1 < q) (ht : 0 < t) :
    Summable (sideBound D q t) := by
  have hq0 : (0 : ℝ) < q := by linarith
  have h2D : (1 : ℝ) ≤ 2 * D := by linarith
  have hL : (0 : ℝ) ≤ log (2 * D) := log_nonneg h2D
  have lim : Tendsto (fun m : ℕ => (m : ℝ) ^ 4 / q ^ m) atTop (nhds 0) :=
    tendsto_pow_const_div_const_pow_of_one_lt 4 hq
  have hc : 0 < t / (q ^ 3 * (log (2 * D) + 1)) := by positivity
  have ev : ∀ᶠ m : ℕ in atTop, ‖sideBound D q t m‖ ≤ exp (-1) ^ m := by
    filter_upwards [lim.eventually_lt_const hc, eventually_ge_atTop 3] with m hm h3
    have hqm : (0 : ℝ) < q ^ m := pow_pos hq0 _
    have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast (by omega : 1 ≤ m)
    have key : (log (2 * D) + 1) * (m : ℝ) ^ 4 ≤ t * q ^ (m - 3) := by
      have e : q ^ m = q ^ (m - 3) * q ^ 3 := by rw [← pow_add]; congr 1; omega
      rw [div_lt_iff₀ hqm, div_mul_eq_mul_div, lt_div_iff₀ (by positivity), e] at hm
      have hq3 : (0 : ℝ) < q ^ 3 := pow_pos hq0 _
      nlinarith [hm, hq3]
    have nn : 0 ≤ sideBound D q t m := by unfold sideBound; split_ifs <;> positivity
    rw [norm_of_nonneg nn, sideBound, if_pos h3]
    have a : (2 : ℝ) ^ m ^ 2 * D ^ m ^ 4 ≤ exp (log (2 * D) * (m : ℝ) ^ 4) := by
      have : exp (log (2 * D) * (m : ℝ) ^ 4) = (2 * D) ^ m ^ 4 := by
        rw [show log (2 * D) * (m : ℝ) ^ 4 = ((m ^ 4 : ℕ) : ℝ) * log (2 * D) by push_cast; ring,
          exp_nat_mul, exp_log (by linarith)]
      rw [this, mul_pow]
      exact mul_le_mul_of_nonneg_right
        (pow_le_pow_right₀ one_le_two (Nat.pow_le_pow_right (by omega) (by omega))) (by positivity)
    calc (2 : ℝ) ^ m ^ 2 * (D ^ m ^ 4 * exp (-(t * q ^ (m - 3))))
        = (2 ^ m ^ 2 * D ^ m ^ 4) * exp (-(t * q ^ (m - 3))) := by ring
      _ ≤ exp (log (2 * D) * (m : ℝ) ^ 4) * exp (-(t * q ^ (m - 3))) :=
          mul_le_mul_of_nonneg_right a (exp_pos _).le
      _ = exp (log (2 * D) * (m : ℝ) ^ 4 - t * q ^ (m - 3)) := by rw [← exp_add]; ring_nf
      _ ≤ exp (m * (-1)) := by
          refine exp_le_exp.mpr ?_
          have : (m : ℝ) ≤ (m : ℝ) ^ 4 := le_self_pow₀ hm1 (by norm_num)
          nlinarith [key]
      _ = exp (-1) ^ m := by rw [exp_nat_mul]
  refine Summable.of_norm_bounded_eventually_nat (summable_geometric_of_lt_one (exp_pos _).le ?_) ev
  rw [← exp_zero]
  exact exp_lt_exp.mpr (by norm_num)

#print axioms tail_summable
end QOU.Core.HeckeTowerRates
