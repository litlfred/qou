import QOU.Transcendental.InformationTheory.UniversalGates.ProductKernel

/-!
# Orthogonal kernels as unitary operators

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `isOrthogonal_of_unitary`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- An orthogonal kernel as a unitary operator. -/
noncomputable def opU (κ : BitVec k → BitVec k → ℝ) (h : IsOrthogonal κ) : unitary (WireOp k) :=
  ⟨op κ, by
    have h1 : star (op κ) * op κ = 1 := by
      refine (ContinuousLinearMap.norm_map_iff_adjoint_comp_self (op κ)).1 fun v => ?_
      refine (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 ?_
      rw [norm_sq_wire, norm_sq_wire]; exact h v
    refine Unitary.mem_iff.2 ⟨h1, ?_⟩
    have h2 : (star (op κ)).toLinearMap * (op κ).toLinearMap = 1 :=
      congrArg ContinuousLinearMap.toLinearMap h1
    ext1 v
    exact LinearMap.congr_fun (mul_eq_one_comm.1 h2) v⟩

/-- A real unitary operator has an orthogonal kernel. -/
lemma isOrthogonal_of_unitary (u : unitary (WireOp k)) : IsOrthogonal (op.symm u.1) := by
  intro Φ
  have h := (ContinuousLinearMap.norm_map_iff_adjoint_comp_self u.1).2 (Unitary.mem_iff.1 u.2).1
    (WithLp.toLp 2 Φ)
  have h2 : normSq (R := ℝ) (op (op.symm u.1) (WithLp.toLp 2 Φ)) = normSq (R := ℝ) Φ := by
    rw [op.apply_symm_apply]
    exact (norm_sq_wire _).symm.trans ((congrArg (· ^ 2) h).trans (norm_sq_wire _))
  exact h2

end QOU.InformationTheory.ToffoliHadamard.Universal
