import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Trace

/-!
# Backing: the uniform bound `|Δ⁽ⁿ⁾| ≤ 2 d_q ‖ρ(β)‖_op` (`prop:delta-max-uniform-bound`)

On a finite-dimensional inner product space `W` over `𝕜 = ℝ` or `ℂ` of dimension `d`,
the trace of an operator is bounded by `d` times its operator norm (via an orthonormal
basis, `Tr x = Σ ⟪eᵢ, x eᵢ⟫`). Hence the difference of two traces of operators whose
norms are bounded by `r` is bounded by `2 d r`, uniformly in the level `n`.

The statement is analytic in substance (operator norms on an inner product space over
`ℝ` or `ℂ`), so it lives behind the transcendental boundary, as one declaration whose only
non-algebraic input is the Cauchy–Schwarz bound `‖⟪eᵢ, x eᵢ⟫‖ ≤ ‖x‖` on an orthonormal basis.

Archimedean step: T3 `delta_max_uniform_bound` (the Hilbert-space bound
`‖⟪eᵢ, x eᵢ⟫‖ ≤ ‖x‖_op` on an orthonormal basis).

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/delta-max-uniform-bound.md
-/

namespace QOU.Transcendental.MassTheory.Backing.DeltaMaxUniformBound

open scoped InnerProductSpace

variable {𝕜 W : Type*} [RCLike 𝕜] [NormedAddCommGroup W] [InnerProductSpace 𝕜 W]
  [FiniteDimensional 𝕜 W]

/-- **`prop:delta-max-uniform-bound`.** Let `W` be a finite-dimensional inner product space
over `ℝ` or `ℂ` (the Jones–Wenzl module, `d_q = dim W`), let `x_free n`, `x_atom n` be the
level-`n` operators whose traces are the two tower masses, and assume (the hypothesis of the
statement) `‖x_• n‖_op ≤ ‖ρ(β)‖_op` for all `n ≥ 1`. Then for every `n ≥ 1`,
`|Tr x_free n − Tr x_atom n| ≤ 2 d_q ‖ρ(β)‖_op`, independent of `n`. -/
theorem delta_max_uniform_bound (xFree xAtom : ℕ → (W →L[𝕜] W)) (normRho : ℝ)
    (hFree : ∀ n, 1 ≤ n → ‖xFree n‖ ≤ normRho) (hAtom : ∀ n, 1 ≤ n → ‖xAtom n‖ ≤ normRho)
    (n : ℕ) (hn : 1 ≤ n) :
    ‖LinearMap.trace 𝕜 W (xFree n : W →ₗ[𝕜] W) - LinearMap.trace 𝕜 W (xAtom n : W →ₗ[𝕜] W)‖
      ≤ 2 * (Module.finrank 𝕜 W : ℝ) * normRho := by
  have hd : (0 : ℝ) ≤ Module.finrank 𝕜 W := Nat.cast_nonneg _
  -- Step 1: `‖Tr_W x‖ ≤ dim W · ‖x‖_op`, via an orthonormal basis.
  have norm_trace_le : ∀ x : W →L[𝕜] W,
      ‖LinearMap.trace 𝕜 W (x : W →ₗ[𝕜] W)‖ ≤ (Module.finrank 𝕜 W : ℝ) * ‖x‖ := by
    intro x
    let b := stdOrthonormalBasis 𝕜 W
    have htr : LinearMap.trace 𝕜 W (x : W →ₗ[𝕜] W) = ∑ i, ⟪b i, x (b i)⟫_𝕜 := by
      rw [LinearMap.trace_eq_matrix_trace 𝕜 b.toBasis]
      apply Fintype.sum_congr
      intro i
      rw [Matrix.diag_apply, LinearMap.toMatrix_apply, b.coe_toBasis, b.coe_toBasis_repr_apply,
        b.repr_apply_apply]
      rfl
    rw [htr]
    calc ‖∑ i, ⟪b i, x (b i)⟫_𝕜‖ ≤ ∑ i, ‖⟪b i, x (b i)⟫_𝕜‖ := norm_sum_le _ _
      _ ≤ ∑ _i : Fin (Module.finrank 𝕜 W), ‖x‖ := by
          refine Finset.sum_le_sum fun i _ => ?_
          calc ‖⟪b i, x (b i)⟫_𝕜‖ ≤ ‖b i‖ * ‖x (b i)‖ := norm_inner_le_norm _ _
            _ ≤ ‖b i‖ * (‖x‖ * ‖b i‖) := by gcongr; exact x.le_opNorm _
            _ = ‖x‖ := by rw [b.norm_eq_one]; ring
      _ = (Module.finrank 𝕜 W : ℝ) * ‖x‖ := by simp
  have h1 := norm_trace_le (xFree n)
  have h2 := norm_trace_le (xAtom n)
  have h1' : (Module.finrank 𝕜 W : ℝ) * ‖xFree n‖ ≤ Module.finrank 𝕜 W * normRho :=
    mul_le_mul_of_nonneg_left (hFree n hn) hd
  have h2' : (Module.finrank 𝕜 W : ℝ) * ‖xAtom n‖ ≤ Module.finrank 𝕜 W * normRho :=
    mul_le_mul_of_nonneg_left (hAtom n hn) hd
  calc _ ≤ ‖LinearMap.trace 𝕜 W (xFree n : W →ₗ[𝕜] W)‖ +
          ‖LinearMap.trace 𝕜 W (xAtom n : W →ₗ[𝕜] W)‖ := norm_sub_le _ _
    _ ≤ 2 * (Module.finrank 𝕜 W : ℝ) * normRho := by linarith

end QOU.Transcendental.MassTheory.Backing.DeltaMaxUniformBound
