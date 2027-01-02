import Mathlib.Analysis.Asymptotics.Lemmas
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Algebra.Polynomial.Inductions

/-!
# `SingleValued`, `coeff_eq_zero_of_isLittleO`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 coeff_eq_zero_of_isLittleO
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- A real polynomial that is `o(tⁿ)` at `0` from the left has no coefficient of degree `≤ n`. -/
theorem coeff_eq_zero_of_isLittleO {P : Polynomial ℝ} {n : ℕ} (h : (fun t => P.eval t) =o[𝓝[<] 0] fun t : ℝ => t ^ n) :
    ∀ k ≤ n, P.coeff k = 0 := by
  induction n generalizing P with
  | zero =>
    intro k hk
    obtain rfl : k = 0 := by omega
    have h1 : Tendsto (fun t => P.eval t) (𝓝[<] 0) (𝓝 0) := by simpa using h
    have h2 := (P.continuous.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Set.Iio 0))
    rw [Polynomial.coeff_zero_eq_eval_zero]
    exact tendsto_nhds_unique h2 h1
  | succ n ih =>
    have h0 : P.coeff 0 = 0 := by
      have h1 : Tendsto (fun t => P.eval t) (𝓝[<] 0) (𝓝 0) := by
        refine h.trans_tendsto ?_
        have : Tendsto (fun t : ℝ => t ^ (n + 1)) (𝓝 0) (𝓝 (0 ^ (n + 1))) := (continuous_pow _).tendsto 0
        rw [zero_pow (Nat.succ_ne_zero n)] at this
        exact this.mono_left nhdsWithin_le_nhds
      rw [Polynomial.coeff_zero_eq_eval_zero]
      exact tendsto_nhds_unique ((P.continuous.tendsto 0).mono_left nhdsWithin_le_nhds) h1
    have h1 : (fun t => P.divX.eval t) =o[𝓝[<] 0] fun t : ℝ => t ^ n := by
      refine isLittleO_iff.2 fun ε hε => ?_
      filter_upwards [isLittleO_iff.1 h hε, self_mem_nhdsWithin] with t ht (ht0 : t < 0)
      have h2 : P.eval t = P.divX.eval t * t := by
        conv_lhs => rw [← P.divX_mul_X_add, h0]
        simp
      rw [h2, pow_succ, norm_mul, norm_mul, ← mul_assoc] at ht
      exact le_of_mul_le_mul_right ht (norm_pos_iff.2 ht0.ne)
    rintro (_ | k) hk
    · exact h0
    · rw [← Polynomial.coeff_divX]; exact ih h1 k (by omega)

end Polylog
