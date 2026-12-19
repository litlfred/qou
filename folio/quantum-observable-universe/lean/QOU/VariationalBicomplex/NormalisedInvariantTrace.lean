import Mathlib.Data.Matrix.Basis
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# A normalised invariant state on `End(V)` is the trace over the dimension

N-table pass against the Haar results (thread "Solve global inverse problem on
aether filtrations"). Row N18 absorbs former N15: the electroweak trace has the
scale `1/dim V₁`, which the register records as a premise. This file proves that
the scale is forced once the functional on `End(V)` is

* invariant under the (undeformed) adjoint action, `φ (A B − B A) = 0`, and
* normalised, `φ 1 = 1`:

then `dim V · φ = trace` (`card_mul_phi_eq_trace`). What stays a choice is which
invariance is meant: under the quantum adjoint action the invariant functional is
the quantum trace, with scale `1/dim_q V` instead; that version is not
formalised here.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.VariationalBicomplex

open Matrix

variable {K n : Type*} [CommRing K] [Fintype n] [DecidableEq n]

theorem phi_single_off (φ : Matrix n n K →ₗ[K] K) (hc : ∀ A B, φ (A * B) = φ (B * A))
    {i j : n} (h : i ≠ j) : φ (single i j 1) = 0 := by
  have e1 : single i j (1 : K) = single i i 1 * single i j 1 := by
    rw [single_mul_single_same, one_mul]
  have e2 : single i j (1 : K) * single i i 1 = 0 := by rw [single_mul_single_of_ne (h := h.symm)]
  rw [e1, hc, e2, map_zero]

theorem phi_single_diag (φ : Matrix n n K →ₗ[K] K) (hc : ∀ A B, φ (A * B) = φ (B * A))
    (i j : n) : φ (single i i 1) = φ (single j j 1) := by
  have e1 : single i i (1 : K) = single i j 1 * single j i 1 := by
    rw [single_mul_single_same, one_mul]
  have e2 : single j j (1 : K) = single j i 1 * single i j 1 := by
    rw [single_mul_single_same, one_mul]
  rw [e1, hc, ← e2]

theorem phi_eq_smul_trace (φ : Matrix n n K →ₗ[K] K) (hc : ∀ A B, φ (A * B) = φ (B * A))
    (i₀ : n) (A : Matrix n n K) : φ A = φ (single i₀ i₀ 1) * trace A := by
  conv_lhs => rw [matrix_eq_sum_single A]
  simp only [map_sum]
  have h : ∀ i j, φ (single i j (A i j)) = if i = j then A i j * φ (single i₀ i₀ 1) else 0 := by
    intro i j
    have : single i j (A i j) = A i j • single i j (1 : K) := by
      rw [smul_single, smul_eq_mul, mul_one]
    rw [this, map_smul, smul_eq_mul]
    split_ifs with hij
    · subst hij; rw [phi_single_diag φ hc i i₀]
    · rw [phi_single_off φ hc hij, mul_zero]
  simp only [h, Finset.sum_ite_eq, Finset.mem_univ, if_true, trace, diag, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

/-- **A normalised tracial functional on `n × n` matrices is the trace divided by `n`.** -/
theorem card_mul_phi_eq_trace (φ : Matrix n n K →ₗ[K] K) (hc : ∀ A B, φ (A * B) = φ (B * A))
    (hnorm : φ 1 = 1) (i₀ : n) (A : Matrix n n K) :
    (Fintype.card n : K) * φ A = trace A := by
  have h1 := phi_eq_smul_trace φ hc i₀ 1
  rw [hnorm, trace_one] at h1
  rw [phi_eq_smul_trace φ hc i₀ A, ← mul_assoc, mul_comm (Fintype.card n : K), ← h1, one_mul]

end QOU.VariationalBicomplex
