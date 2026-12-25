import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.LinearAlgebra.BilinearForm.Properties

/-!
# Two symmetric forms, one positive definite, have a common diagonal basis

Let `M` and `C` be symmetric bilinear forms on a finite-dimensional real vector space, with `M`
positive definite. There is a basis that is orthonormal for `M` and orthogonal for `C`.

The operator `T` with `M (T x) y = C x y` is symmetric for the inner product `M`, and the basis is
its eigenbasis.
-/

set_option autoImplicit false

namespace MathlibExt.LinearAlgebra

variable {E : Type*} [AddCommGroup E] [Module ℝ E] [FiniteDimensional ℝ E]

/-- **Simultaneous diagonalisation.** -/
theorem exists_basis_diagonal (M C : LinearMap.BilinForm ℝ E) (hM : ∀ x y, M x y = M y x)
    (hpos : ∀ x, x ≠ 0 → 0 < M x x) (hC : ∀ x y, C x y = C y x) :
    ∃ (v : Module.Basis (Fin (Module.finrank ℝ E)) ℝ E) (t : Fin (Module.finrank ℝ E) → ℝ),
      (∀ i j, M (v i) (v j) = if i = j then 1 else 0) ∧
      ∀ i j, C (v i) (v j) = if i = j then t i else 0 := by
  let core : InnerProductSpace.Core ℝ E :=
    { inner := fun x y => M x y
      conj_inner_symm := fun x y => by simp [hM x y]
      re_inner_nonneg := fun x => by
        by_cases hx : x = 0
        · simp [hx]
        · exact (hpos x hx).le
      add_left := fun x y z => by simp
      smul_left := fun x y r => by simp
      definite := fun x hx => by
        by_contra h
        exact absurd hx (hpos x h).ne' }
  letI : NormedAddCommGroup E := InnerProductSpace.Core.toNormedAddCommGroup (cd := core)
  letI : InnerProductSpace ℝ E := InnerProductSpace.ofCore core.toCore
  have hin : ∀ x y : E, inner ℝ x y = M x y := fun _ _ => rfl
  have hnd : M.Nondegenerate := ⟨fun x h => by
      by_contra hx
      exact absurd (h x) (hpos x hx).ne', fun x h => by
      by_contra hx
      exact absurd (h x) (hpos x hx).ne'⟩
  let T : E →ₗ[ℝ] E := (M.toDual hnd).symm.toLinearMap ∘ₗ C
  have hT : ∀ x y, M (T x) y = C x y := fun x y => by
    simp [T, LinearMap.BilinForm.apply_toDual_symm_apply]
  have hsym : T.IsSymmetric := fun x y => by
    rw [hin, hin, hM x (T y), hT, hT, hC]
  let v := hsym.eigenvectorBasis rfl
  refine ⟨v.toBasis, hsym.eigenvalues rfl, fun i j => ?_, fun i j => ?_⟩
  · rw [← hin, OrthonormalBasis.coe_toBasis]
    exact orthonormal_iff_ite.1 v.orthonormal i j
  · rw [OrthonormalBasis.coe_toBasis, ← hT, ← hin]
    have h1 : T (v i) = ((hsym.eigenvalues rfl i : ℝ)) • v i := by
      exact hsym.apply_eigenvectorBasis rfl i
    rw [h1, inner_smul_left, orthonormal_iff_ite.1 v.orthonormal i j]
    simp

end MathlibExt.LinearAlgebra
