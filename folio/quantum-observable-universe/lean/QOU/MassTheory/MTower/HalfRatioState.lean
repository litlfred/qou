import QOU.MassTheory.MTower.ChebyshevStates
import QOU.StandardModel.OpenStrandTraceUniqueness
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.Tactic.FieldSimp

/-!
# Is the v_weak factor `[2]/2` a single state? (algebraic `[Field K]` core)

Algebraic core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/HalfRatioState.lean`:
* `qi_eq_chebyshevU`: `[k+1]_δ = U_k(δ/2)` over any `[Field K]` (`2 ≠ 0`).
* `normalised_power_trace_chebyshevT`: `(q^k + q^{−k})/2 = T_k((q + q⁻¹)/2)`.
* `tracial_normalised_eq_half_trace`, `half_ratio_is_normalised_trace_of_K`: on `M₂(K)`, the
  unique normalised trace evaluated on `diag(q, q⁻¹)` is `(q + q⁻¹)/2`.
* `ew_tree_trace_scale`, `ew_tree_dims`.

The archimedean `Real.cosh (Real.log q)` identity `half_ratio_cosh` lives behind the boundary in
`QOU/Transcendental/MassTheory/MTower/HalfRatioStateReal.lean`. Imports `ChebyshevStates` directly
so this file is 100% untainted (`0` transcendental imports). No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTower.HalfRatioState

open Polynomial
open QOU.MTower.SuqStates (qi qi_two qi_add_two_eq classical_dim)

section Field

variable {K : Type*} [Field K]

/-- `[k+1]_δ = U_k(δ/2)`: the multiplicative state is the second-kind Chebyshev polynomial in `δ/2`. -/
theorem qi_eq_chebyshevU (h2 : (2 : K) ≠ 0) (δ : K) :
    ∀ k : ℕ, qi δ (k + 1) = (Chebyshev.U K (k : ℤ)).eval (δ / 2) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => simp [qi, Chebyshev.U_zero]
    | 1, _ =>
      simp only [Nat.cast_one, Chebyshev.U_one, eval_mul, eval_X, eval_ofNat]
      rw [qi_two]
      field_simp
    | m + 2, ih =>
      have e : ((m + 2 : ℕ) : ℤ) = (m : ℤ) + 2 := by push_cast; ring
      rw [e, Chebyshev.U_add_two]
      simp only [eval_sub, eval_mul, eval_X, eval_ofNat]
      rw [qi_add_two_eq]
      have a := ih (m + 1) (by omega)
      have b := ih m (by omega)
      have e1 : ((m + 1 : ℕ) : ℤ) = (m : ℤ) + 1 := by push_cast; ring
      rw [e1] at a
      rw [a, b]
      field_simp

/-- `(q^k + q^{−k})/2 = T_k((q + q⁻¹)/2)`: the first-kind Chebyshev values at `x = [2]/2` are the
normalised traces of `K^k = diag(q^k, q^{−k})` on `V₁`. -/
theorem normalised_power_trace_chebyshevT (h2 : (2 : K) ≠ 0) (q : K) (hq : q ≠ 0) :
    ∀ k : ℕ, (q ^ k + q⁻¹ ^ k) / 2 = (Chebyshev.T K (k : ℤ)).eval ((q + q⁻¹) / 2) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ =>
      simp only [pow_zero, Nat.cast_zero, Chebyshev.T_zero, eval_one]
      field_simp; norm_num
    | 1, _ => simp [Chebyshev.T_one]
    | m + 2, ih =>
      have e : ((m + 2 : ℕ) : ℤ) = (m : ℤ) + 2 := by push_cast; ring
      rw [e, Chebyshev.T_add_two]
      simp only [eval_sub, eval_mul, eval_X, eval_ofNat]
      have a := ih (m + 1) (by omega)
      have b := ih m (by omega)
      have e1 : ((m + 1 : ℕ) : ℤ) = (m : ℤ) + 1 := by push_cast; ring
      rw [e1] at a
      rw [← a, ← b]
      have hp : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
      have key : q ^ (m + 2) + q⁻¹ ^ (m + 2) =
          (q + q⁻¹) * (q ^ (m + 1) + q⁻¹ ^ (m + 1)) - (q ^ m + q⁻¹ ^ m) := by
        linear_combination (-(q⁻¹ ^ m + q ^ m)) * hp
      rw [key]
      field_simp

end Field

section Trace

variable {K : Type*} [Field K]

open Matrix

/-- On `M₂`, a tracial linear functional with `f 1 = 1` is `trace/2`. -/
theorem tracial_normalised_eq_half_trace (h2 : (2 : K) ≠ 0)
    (f : Matrix (Fin 2) (Fin 2) K →ₗ[K] K) (hf : ∀ A B, f (A * B) = f (B * A)) (h1 : f 1 = 1)
    (A : Matrix (Fin 2) (Fin 2) K) : f A = A.trace / 2 := by
  have hA := QOU.StandardModel.OpenStrandTraceUniqueness.tracial_eq_smul_trace f hf 0 A
  have hI := QOU.StandardModel.OpenStrandTraceUniqueness.tracial_eq_smul_trace f hf 0 1
  rw [h1, Matrix.trace_one, Fintype.card_fin] at hI
  have c : f (single 0 0 1) = 1 / 2 := by
    field_simp
    push_cast at hI
    linear_combination -hI
  rw [hA, c]
  ring

/-- **`[2]/2` is one state on one object.** -/
theorem half_ratio_is_normalised_trace_of_K (h2 : (2 : K) ≠ 0)
    (f : Matrix (Fin 2) (Fin 2) K →ₗ[K] K) (hf : ∀ A B, f (A * B) = f (B * A)) (h1 : f 1 = 1)
    (q : K) : f (diagonal ![q, q⁻¹]) = (q + q⁻¹) / 2 := by
  rw [tracial_normalised_eq_half_trace h2 f hf h1, trace_diagonal, Fin.sum_univ_two]
  simp

end Trace

/-- The tree factor is `c · qdim(W)`, `qdim W = [2][4][6][8]`, at the scale `c = 1/2`. -/
theorem ew_tree_trace_scale {R : Type*} [Field R] (δ a b c : R) :
    δ / 2 * a * b * c = (1 / 2) * (δ * a * b * c) := by ring

/-- Classical dimensions: `dim V₁ = 2`, `dim W = dim(V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇) = 384`. -/
theorem ew_tree_dims :
    qi (2 : ℚ) 2 = 2 ∧ qi (2 : ℚ) 2 * qi (2 : ℚ) 4 * qi (2 : ℚ) 6 * qi (2 : ℚ) 8 = 384 := by
  simp only [classical_dim]; norm_num

end QOU.MTower.HalfRatioState
