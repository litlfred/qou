import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ValueFormula

/-!
# The terms from the branches do not depend on the surgery: `isTangent_branch`

Archimedean step: T1 LabelData.isTangent_branch
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.AngledGluing QOU.Core.NeumannGluing Equiv ExtendedBloch

open MathlibExt.PermFourWeight QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ Γ' : Subgroup SL2C} {z z' : Fin n → ℂ}

/-- A solution of the equations of Neumann, plus the branches, is a tangent direction with even periods. -/
theorem LabelData.isTangent_branch (E : LabelData h Γ z) {ι : Type*} {l m : ι → (linkSides h).Curve}
    (he : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (logParam z) φ = 2 * (Real.pi * I)) {c' c'' : Fin n → ℂ} (hc : IsSolution h l m c' c'')
    {N : Fin n × Fin 3 → ℤ} (hN : ∀ x, E.L.edgeLog x = logParam z x + N x * (Real.pi * I)) (hN1 : ∀ i, ∑ c, N (i, c) = -1) :
    IsTangent G (fun k => logTriple 1 c' c'' k + N k) ∧ ∀ C : (linkSides h).Curve, C.eval (linkCochain (logTriple 1 c' c'')) = 0 →
      ∃ k : ℤ, C.eval (linkCochain fun k => logTriple 1 c' c'' k + N k) = 2 * k := by
  have hp : (Real.pi : ℂ) * I ≠ 0 := by simp [Real.pi_ne_zero]
  have hf : (fun k => logTriple 1 c' c'' k + (N k : ℂ)) = fun k => logTriple 1 c' c'' k - (Real.pi * I)⁻¹ * (logParam z k - 1 * E.L.edgeLog k) := by
    funext k
    rw [hN]
    have := inv_mul_cancel₀ hp
    linear_combination (-(N k : ℂ)) * this
  refine ⟨⟨fun i => ?_, fun φ hφ => ?_⟩, fun C hC => ?_⟩
  · rw [sum_add_distrib, sum_logTriple, ← Int.cast_sum, hN1]; push_cast; ring
  · rw [hf, edgeSum_sub_mul, edgeSum_sub_mul, hc.edge φ hφ, he φ hφ, E.isTangent.edge φ hφ, mul_zero, sub_zero]
    linear_combination (-2 : ℂ) * inv_mul_cancel₀ hp
  · obtain ⟨k, hk⟩ := exp_eq_exp_iff_exists_int.1 (E.exp_eval C)
    refine ⟨k, ?_⟩
    rw [hf, eval_sub_mul, eval_sub_mul, hC, hk]
    linear_combination (2 * k : ℂ) * inv_mul_cancel₀ hp

end QOU.HyperbolicVolume.Neumann
