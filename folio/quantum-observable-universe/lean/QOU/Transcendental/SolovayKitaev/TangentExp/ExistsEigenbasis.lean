import QOU.Transcendental.SolovayKitaev.TangentExp.ExpApplyEigenvector

/-!
# exists eigenbasis

A unitary operator has an orthonormal basis of eigenvectors.

One step of `TangentExp.lean`.

Archimedean step: T3 `exists_eigenbasis`
-/

namespace QOU.InformationTheory

open Filter Topology

section Operators

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]

/-- A unitary operator has an orthonormal basis of eigenvectors. -/
theorem exists_eigenbasis [CompleteSpace E] {u : E →L[ℂ] E} (hu : u ∈ unitary (E →L[ℂ] E)) :
    ∃ (b : OrthonormalBasis (Fin (Module.finrank ℂ E)) ℂ E) (θ : Fin (Module.finrank ℂ E) → ℝ),
      ∀ i, u (b i) = Complex.exp (Complex.I * θ i) • b i := by
  have : IsStarNormal u :=
    ⟨by rw [Commute, SemiconjBy, (unitary.mem_iff.1 hu).1, (unitary.mem_iff.1 hu).2]⟩
  have hfin : (spectrum ℂ u).Finite := by
    refine (Module.End.finite_spectrum u.toLinearMap).subset ?_
    exact AlgHom.spectrum_apply_subset
      ({ toFun := fun f => LinearMap.toContinuousLinearMap f, map_one' := rfl,
         map_mul' := fun _ _ => rfl, map_zero' := rfl, map_add' := fun _ _ => rfl,
         commutes' := fun _ => rfl } : Module.End ℂ E →ₐ[ℂ] (E →L[ℂ] E)) u.toLinearMap
  set H : E →L[ℂ] E := cfc (fun z : ℂ => (z.arg : ℂ)) u with hH
  have hc : ∀ f : ℂ → ℂ, ContinuousOn f (spectrum ℂ u) := fun f => hfin.continuousOn f
  have hsa : IsSelfAdjoint H := by
    rw [IsSelfAdjoint, hH, ← cfc_star]
    exact cfc_congr fun z _ => by simp
  have hexp : NormedSpace.exp ℂ (Complex.I • H) = u := by
    have e : Complex.I • H = cfc (fun z : ℂ => Complex.I * z.arg) u := by
      rw [hH, ← cfc_smul _ _ u (hc _)]; rfl
    have hn : IsStarNormal (Complex.I • H) := by rw [e]; exact cfc_predicate _ _
    have hcont : Continuous (NormedSpace.exp ℂ : ℂ → ℂ) := by
      rw [← Complex.exp_eq_exp_ℂ]; exact Complex.continuous_exp
    rw [← CFC.exp_eq_normedSpace_exp (𝕜 := ℂ) hn, e,
      ← cfc_comp (NormedSpace.exp ℂ) _ u ‹_› hcont.continuousOn (hc _)]
    conv_rhs => rw [← cfc_id ℂ u]
    refine cfc_congr fun z hz => ?_
    have hz1 : ‖z‖ = 1 := by simpa using spectrum.subset_circle_of_unitary hu hz
    have := Complex.norm_mul_exp_arg_mul_I z
    rw [hz1, Complex.ofReal_one, one_mul, mul_comm] at this
    show NormedSpace.exp ℂ (Complex.I * (z.arg : ℂ)) = z
    rw [← Complex.exp_eq_exp_ℂ]; exact this
  have hsym : (H : E →ₗ[ℂ] E).IsSymmetric := hsa.isSymmetric
  refine ⟨hsym.eigenvectorBasis rfl, hsym.eigenvalues rfl, fun i => ?_⟩
  conv_lhs => rw [← hexp]
  refine exp_apply_eigenvector _ ?_
  rw [ContinuousLinearMap.smul_apply]
  have := hsym.apply_eigenvectorBasis rfl i
  rw [ContinuousLinearMap.coe_coe] at this
  rw [this, smul_smul]; rfl

end Operators

end QOU.InformationTheory
