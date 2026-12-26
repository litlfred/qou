import QOU.Transcendental.SolovayKitaev.TangentExp.NormLeOfEigenbasis

/-!
# det of eigenbasis

The determinant of an operator with an orthonormal basis of eigenvectors.

One step of `TangentExp.lean`.

Archimedean step: T3 `det_of_eigenbasis`
-/

namespace QOU.InformationTheory

open Filter Topology

section Operators

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]

omit [FiniteDimensional ℂ E] in
/-- The determinant of an operator with an orthonormal basis of eigenvectors. -/
theorem det_of_eigenbasis {ι : Type*} [Fintype ι] [DecidableEq ι] (b : OrthonormalBasis ι ℂ E)
    {A : E →L[ℂ] E} {z : ι → ℂ} (hA : ∀ i, A (b i) = z i • b i) :
    LinearMap.det (A : E →ₗ[ℂ] E) = ∏ i, z i := by
  have h := b.toBasis.det_comp (A : E →ₗ[ℂ] E) b.toBasis
  have e : (A : E →ₗ[ℂ] E) ∘ b.toBasis = fun i => z i • b.toBasis i := by
    funext i; simp [hA]
  rw [e, show b.toBasis.det (fun i => z i • b.toBasis i) = _ from
    b.toBasis.det.toMultilinearMap.map_smul_univ _ _] at h
  change _ • b.toBasis.det b.toBasis = _ at h
  rw [Module.Basis.det_self] at h
  simpa using h.symm

end Operators

end QOU.InformationTheory
