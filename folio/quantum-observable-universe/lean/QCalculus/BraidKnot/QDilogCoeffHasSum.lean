import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.Ring

/-!
# QOU.BraidKnot.QDilogCoeffHasSum — `[CommRing R]` & `PowerSeries R` Coefficient Expansion

Front F1 of epic `qou-mtwr` and `qou-dk7p` §7c formal-series strangulation.

Proves over **every** `[CommRing R]` (`0` `ℝ`, `0` `HasSum`):
1. `cleared_odd_geom_coeff`: $(1 - p^{2n}) \sum_{m < M} p^{(1 + 2m)n} = p^n (1 - p^{2nM})$.
2. `one_sub_pow_mul_formalOddPowerSeries`: in `PowerSeries R` (`X = q⁻¹`), for every $n \ge 1$,
   $(1 - X^{2n}) \cdot \sum_{m \ge 0} X^{(2m+1)n} = X^n$.

The archimedean `HasSum` specialization on `ℝ` (`q > 1`) lives behind the boundary in
`QOU/Transcendental/QCalculus/QDilogCoeffHasSumReal.lean`. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.QDilogCoeffHasSum

/-- Cleared finite geometric expansion of the `n`-th symmetric `q`-dilogarithm coefficient
over **every** `[CommRing R]`:
$(1 - p^{2n}) \sum_{m < M} p^{(1 + 2m)n} = p^n (1 - p^{2nM})$. -/
theorem cleared_odd_geom_coeff {R : Type*} [CommRing R] (p : R) (n M : ℕ) :
    (1 - p ^ (2 * n)) * (∑ m ∈ Finset.range M, p ^ ((1 + 2 * m) * n)) =
      p ^ n * (1 - p ^ (2 * n * M)) := by
  induction M with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    have h1 : (1 + 2 * k) * n = n + 2 * n * k := by ring
    have h2 : 2 * n * (k + 1) = 2 * n + 2 * n * k := by ring
    rw [h1, h2, pow_add, pow_add]
    ring

/-- Formal series $\sum_{m \ge 0} X^{(2m+1)n} \in R⟦X⟧$ (`n ≥ 1`) over `[CommRing R]`. -/
def formalOddPowerSeries (R : Type*) [CommRing R] (n : ℕ) : PowerSeries R :=
  PowerSeries.mk fun d => if d % n = 0 ∧ (d / n) % 2 = 1 then 1 else 0

/-- Exact formal identity in `PowerSeries R` (`X = q⁻¹`) for $n \ge 1$:
$(1 - X^{2n}) \cdot \sum_{m \ge 0} X^{(2m+1)n} = X^n$. -/
theorem one_sub_pow_mul_formalOddPowerSeries {R : Type*} [CommRing R] {n : ℕ} (hn : 1 ≤ n) :
    (1 - PowerSeries.X ^ (2 * n)) * formalOddPowerSeries R n = PowerSeries.X ^ n := by
  ext d
  rw [sub_mul, one_mul, map_sub, PowerSeries.coeff_X_pow_mul', formalOddPowerSeries,
    PowerSeries.coeff_mk, PowerSeries.coeff_X_pow]
  by_cases hd2 : 2 * n ≤ d
  · rw [if_pos hd2, PowerSeries.coeff_mk]
    have hdn : d ≠ n := by omega
    rw [if_neg hdn]
    have hmod : (d - 2 * n) % n = d % n := by
      have hsub : d = (d - 2 * n) + n * 2 := by omega
      conv_rhs => rw [hsub, Nat.add_mul_mod_self_left]
    by_cases hm0 : d % n = 0
    · have hdiv : (d - 2 * n) / n + 2 = d / n := by
        have hsub : d = (d - 2 * n) + n * 2 := by omega
        conv_rhs => rw [hsub, Nat.add_mul_div_left _ _ (by omega : 0 < n)]
      have hpar : ((d - 2 * n) / n) % 2 = (d / n) % 2 := by omega
      by_cases hp1 : (d / n) % 2 = 1
      · simp [hmod, hm0, hpar, hp1]
      · simp [hmod, hm0, hpar, hp1]
    · simp [hmod, hm0]
  · rw [if_neg hd2, sub_zero]
    by_cases hdn : d = n
    · subst hdn
      simp [Nat.div_self (by omega : 0 < d)]
    · rw [if_neg hdn]
      by_cases hm0 : d % n = 0
      · obtain ⟨k, hk⟩ := Nat.dvd_of_mod_eq_zero hm0
        subst hk
        rw [Nat.mul_div_right k (by omega : 0 < n)]
        have hk2 : k < 2 := by
          by_contra hge
          push_neg at hge
          have : 2 * n ≤ n * k := by nlinarith
          exact hd2 this
        rcases k with _ | _ | k
        · simp
        · exfalso; exact hdn (Nat.mul_one n)
        · omega
      · simp [hm0]

end QOU.BraidKnot.QDilogCoeffHasSum
