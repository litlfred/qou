import Mathlib.Analysis.InnerProductSpace.Spectrum

/-!
# A vector as a sum of eigenvectors of a symmetric operator

Archimedean step: T3 `LinearMap.exists_eigenvector_sum_of_symmetric`: the spectral theorem on a
stable finite-dimensional subspace, over `ℝ` or `ℂ`. The version over a commutative ring, for an
operator with a split separable polynomial, is `LinearMap.exists_eigenvector_sum`.
-/

set_option autoImplicit false

namespace LinearMap

open Finset

section Symmetric

variable {𝕜 M : Type*} [RCLike 𝕜] [AddCommGroup M] [Module 𝕜 M]

/-- **The spectral theorem on a stable subspace**: a symmetric operator splits each vector of a
stable finite-dimensional subspace into eigenvectors in the subspace, with real eigenvalues. -/
theorem exists_eigenvector_sum_of_symmetric (B : InnerProductSpace.Core 𝕜 M) (T : M →ₗ[𝕜] M)
    (hT : ∀ x y, B.inner (T x) y = B.inner x (T y)) (W : Submodule 𝕜 M) [FiniteDimensional 𝕜 W]
    (hW : ∀ x ∈ W, T x ∈ W) {a : M} (ha : a ∈ W) :
    ∃ (s : Finset ℝ) (f : ℝ → M), a = ∑ μ ∈ s, f μ ∧
      ∀ μ ∈ s, f μ ∈ W ∧ T (f μ) = (μ : 𝕜) • f μ := by
  letI : NormedAddCommGroup M := @InnerProductSpace.Core.toNormedAddCommGroup 𝕜 M _ _ _ B
  letI : InnerProductSpace 𝕜 M := InnerProductSpace.ofCore B
  have hT' : T.IsSymmetric := hT
  have hS : (T.restrict hW).IsSymmetric := hT'.restrict_invariant hW
  let b := hS.eigenvectorBasis rfl
  let e := hS.eigenvalues rfl
  let g : Fin (Module.finrank 𝕜 W) → M := fun i => b.repr ⟨a, ha⟩ i • (b i : M)
  have hg : a = ∑ i, g i := by
    have h := congrArg (Subtype.val : W → M) (b.sum_repr ⟨a, ha⟩)
    rw [Submodule.coe_sum] at h
    exact h.symm
  refine ⟨univ.image e, fun μ => ∑ i with e i = μ, g i, ?_, fun μ _ => ⟨?_, ?_⟩⟩
  · rw [hg]
    exact (sum_fiberwise_of_maps_to (fun i _ => mem_image_of_mem e (mem_univ i)) g).symm
  · exact W.sum_mem fun i _ => W.smul_mem _ (b i).2
  · rw [map_sum, smul_sum]
    refine sum_congr rfl fun i hi => ?_
    have h := congrArg (Subtype.val : W → M) (hS.apply_eigenvectorBasis rfl i)
    have h1 : T (b i : M) = (e i : 𝕜) • (b i : M) := h
    rw [map_smul, h1, (mem_filter.1 hi).2, smul_comm]

end Symmetric

end LinearMap
