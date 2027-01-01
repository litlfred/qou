import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.GaussIntIsometry

/-!
# Gauss's linking integral under a linear map: `exists_basis_vector`

One step towards `gaussInt_linear`; see `LinkingLinear.lean`.

Archimedean step: T2 gaussInt_linear linking integral under linear maps
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- A vector of a family of determinant `d ≠ 0` can be replaced by a basis vector, up to sign. -/
lemma exists_basis_vector (c : Fin 3 → E3) (i : Fin 3)
    (h : LinearMap.det (colMap c) ≠ 0) : ∃ (j : Fin 3) (s : ℝ), s ^ 2 = 1 ∧
      0 < LinearMap.det (colMap c) *
        LinearMap.det (colMap (Function.update c i (s • (Pi.single j 1 : E3)))) := by
  simp only [det_colMap, AlternatingMap.map_update_smul, smul_eq_mul] at h ⊢
  obtain ⟨j, hj⟩ : ∃ j : Fin 3,
      (Pi.basisFun ℝ (Fin 3)).det (Function.update c i ((Pi.single j 1 : E3))) ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    refine h ?_
    have e : c i = c i 0 • (Pi.single 0 1 : E3) + c i 1 • (Pi.single 1 1 : E3) +
        c i 2 • (Pi.single 2 1 : E3) := by
      funext l; fin_cases l <;> simp
    rw [← Function.update_eq_self i c, e]
    simp only [AlternatingMap.map_update_add, AlternatingMap.map_update_smul, hcon, smul_zero,
      add_zero]
  rcases (mul_ne_zero h hj).lt_or_gt with h1 | h1
  · exact ⟨j, -1, by norm_num, by linarith⟩
  · exact ⟨j, 1, by norm_num, by linarith⟩

end MathlibExt.KhesinClosed
