import QOU.Transcendental.InformationTheory.UniversalGates.Operators

/-!
# Placed operators do not grow

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `norm_placeOp_le`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- An operator on `k` wires, applied to the wires `σ` among `n`. -/
noncomputable def placeOp (σ : Fin k → Fin n) : WireOp k →ₗ[ℝ] WireOp n where
  toFun A := op (placeKernel σ (op.symm A))
  map_add' A B := by
    rw [← map_add]; congr 1; funext x y
    simp only [placeKernel, map_add, Pi.add_apply]; split_ifs <;> simp
  map_smul' c A := by
    rw [RingHom.id_apply, ← map_smul]; congr 1; funext x y
    simp only [placeKernel, map_smul, Pi.smul_apply]; split_ifs <;> simp

/-- Applying an operator to some of the wires does not increase its norm. -/
lemma norm_placeOp_le {σ : Fin k → Fin n} (hσ : Function.Injective σ) (A : WireOp k) :
    ‖placeOp σ A‖ ≤ ‖A‖ := by
  have hglue : ∀ (v : WireSpace n) (x : BitVec n) (y : BitVec k),
      placeOp σ A v (glueBits σ x y) =
        A (WithLp.toLp 2 fun y' => v (glueBits σ x y') : WireSpace k) y := by
    intro v x y
    conv_rhs => rw [← op.apply_symm_apply A]
    exact applyRealOp_placeKernel hσ _ _ _ _
  refine ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _) fun v => ?_
  refine (sq_le_sq₀ (norm_nonneg _) (by positivity)).1 ?_
  rw [mul_pow, norm_sq_wire, norm_sq_wire]
  refine le_of_mul_le_mul_left ?_ (pow_pos (two_pos (α := ℝ)) k)
  rw [← normSq_glue hσ, mul_left_comm, ← normSq_glue hσ, Finset.mul_sum]
  refine Finset.sum_le_sum fun x _ => ?_
  have h := pow_le_pow_left₀ (norm_nonneg _)
    (A.le_opNorm (WithLp.toLp 2 fun y' => v (glueBits σ x y') : WireSpace k)) 2
  rw [mul_pow, norm_sq_wire, norm_sq_wire] at h
  refine le_trans (le_of_eq ?_) h
  exact Finset.sum_congr rfl fun y _ =>
    congrArg (· ^ 2) (hglue v x y)

end QOU.InformationTheory.ToffoliHadamard.Universal
