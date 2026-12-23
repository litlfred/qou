import QOU.Transcendental.InformationTheory.BraidDensity.BraidWords.ExistsPhase

/-!
# exists extension

A unitary operator on a subspace, extended by the identity on the complement, becomes an operator
of determinant one after multiplication by a phase.

One step of `BraidWords.lean`.

Archimedean step: T3 `exists_extension`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Encode

/-- A unitary operator on a subspace, extended by the identity on the complement, becomes an operator
of determinant one after multiplication by a phase. -/
theorem exists_extension {E W : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [FiniteDimensional ℂ E] [NormedAddCommGroup W] [InnerProductSpace ℂ W] [FiniteDimensional ℂ W]
    [CompleteSpace E] [CompleteSpace W] (J : E →ₗᵢ[ℂ] W) (U : unitary (E →L[ℂ] E)) :
    ∃ (g : W →L[ℂ] W) (z : ℂ), g ∈ unitary (W →L[ℂ] W) ∧ LinearMap.det (g : W →ₗ[ℂ] W) = 1 ∧
      ‖z‖ = 1 ∧ ∀ ψ, g (J ψ) = z • J ((U : E →L[ℂ] E) ψ) := by
  set j : E →L[ℂ] W := J.toContinuousLinearMap with hj
  set j' : W →L[ℂ] E := ContinuousLinearMap.adjoint j with hj'
  have hjj : ∀ ψ, j' (j ψ) = ψ := fun ψ => by
    refine ext_inner_right ℂ fun φ => ?_
    rw [hj', ContinuousLinearMap.adjoint_inner_left]
    exact J.inner_map_map ψ φ
  let ext : (E →L[ℂ] E) → (W →L[ℂ] W) := fun A => (j.comp (A.comp j')) + (1 - j.comp j')
  have hmul : ∀ A A', ext A * ext A' = ext (A * A') := fun A A' => by
    refine ContinuousLinearMap.ext fun w => ?_
    show j (A (j' (j (A' (j' w)) + (w - j (j' w))))) + ((j (A' (j' w)) + (w - j (j' w))) -
      j (j' (j (A' (j' w)) + (w - j (j' w))))) = j (A (A' (j' w))) + (w - j (j' w))
    simp only [map_add, map_sub, hjj, sub_self, add_zero]; abel
  have hone : ext 1 = 1 := by
    refine ContinuousLinearMap.ext fun w => ?_
    show j (j' w) + (w - j (j' w)) = w
    abel
  have hstar : ∀ A, star (ext A) = ext (star A) := fun A => by
    simp only [ext, star_add, star_sub, star_one, ContinuousLinearMap.star_eq_adjoint,
      ContinuousLinearMap.adjoint_comp, hj', ContinuousLinearMap.adjoint_adjoint]
    rfl
  set g₀ := ext U with hg₀
  have hg₀u : g₀ ∈ unitary (W →L[ℂ] W) := by
    refine unitary.mem_iff.2 ⟨?_, ?_⟩
    · rw [hg₀, hstar, hmul, unitary.star_mul_self_of_mem U.2, hone]
    · rw [hg₀, hstar, hmul, unitary.mul_star_self_of_mem U.2, hone]
  have hact : ∀ ψ, g₀ (J ψ) = J ((U : E →L[ℂ] E) ψ) := fun ψ => by
    show j ((U : E →L[ℂ] E) (j' (j ψ))) + (j ψ - j (j' (j ψ))) = _
    rw [hjj, sub_self, add_zero]; rfl
  obtain ⟨z, h1, h2, h3⟩ := exists_phase hg₀u
  exact ⟨z • g₀, z, h1, h2, h3, fun ψ => by rw [ContinuousLinearMap.smul_apply, hact]⟩

end Encode

end QOU.PathTower
