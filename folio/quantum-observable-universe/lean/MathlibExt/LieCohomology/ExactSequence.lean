import MathlibExt.LieCohomology.CasimirHomotopy
import Mathlib.Algebra.Lie.Quotient
import Mathlib.LinearAlgebra.Alternating.Basic

/-!
# Exactness of the cochain complex and extensions of modules

`Exact n M` says that every `(n + 1)`-cocycle of the Lie algebra `L` with values in `M` is a
coboundary, i.e. `H^{n+1}(L, M) = 0`. If `N` is a submodule of `M` whose quotient map has a linear
section, exactness for `N` and `M ⧸ N` gives exactness for `M` (`Exact.of_submodule`).
-/

set_option autoImplicit false

namespace LieCohomology

open Finset Function

variable {R L M : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [AddCommGroup M] [Module R M]
variable [LieRingModule L M] [LieModule R L M] {n : ℕ}

/-- Every `(n + 1)`-cocycle with values in `M` is a coboundary. -/
def Exact (R L M : Type*) [CommRing R] [LieRing L] [LieAlgebra R L] [AddCommGroup M] [Module R M]
    [LieRingModule L M] [LieModule R L M] (n : ℕ) : Prop :=
  ∀ f : L [⋀^Fin (n + 1)]→ₗ[R] M, d R L M (n + 1) f = 0 → ∃ g, d R L M n g = f

/-- The differential commutes with a homomorphism of modules. -/
theorem d_postcomp {M' : Type*} [AddCommGroup M'] [Module R M'] [LieRingModule L M']
    [LieModule R L M'] (T : M →ₗ⁅R,L⁆ M') (f : L [⋀^Fin n]→ₗ[R] M) :
    d R L M' n ((T : M →ₗ[R] M').compAlternatingMap f) =
      (T : M →ₗ[R] M').compAlternatingMap (d R L M n f) :=
  map_d (R := R) (L := L) (L' := L) (M := M) (M' := M') LieHom.id (T : M →ₗ[R] M')
    (fun x m => T.map_lie x m) f

/-- A cocycle with values in a submodule is a cocycle of the submodule. -/
theorem exists_restrict (N : LieSubmodule R L M) (f : L [⋀^Fin (n + 1)]→ₗ[R] M)
    (hf : d R L M (n + 1) f = 0) (hN : ∀ v, f v ∈ N) :
    ∃ f' : L [⋀^Fin (n + 1)]→ₗ[R] N, d R L N (n + 1) f' = 0 ∧
      (N.incl : N →ₗ[R] M).compAlternatingMap f' = f := by
  refine ⟨f.codRestrict N.toSubmodule hN, ?_, by ext v; rfl⟩
  have h : (N.incl : N →ₗ[R] M).compAlternatingMap
      (d R L N (n + 1) (f.codRestrict N.toSubmodule hN)) = 0 := by
    rw [← d_postcomp]; exact hf
  ext v
  exact DFunLike.congr_fun h v

/-- If the values of the cocycles lie in exact submodules, the module is exact. -/
theorem exact_of_forall_values
    (h : ∀ f : L [⋀^Fin (n + 1)]→ₗ[R] M, ∃ N : LieSubmodule R L M, (∀ v, f v ∈ N) ∧ Exact R L N n) :
    Exact R L M n := fun f hf => by
  obtain ⟨N, hN, he⟩ := h f
  obtain ⟨f', hf', e⟩ := exists_restrict N f hf hN
  obtain ⟨g, hg⟩ := he f' hf'
  exact ⟨(N.incl : N →ₗ[R] M).compAlternatingMap g, by rw [d_postcomp, hg, e]⟩

/-- **Extensions.** Exactness for a submodule and for the quotient gives exactness. -/
theorem Exact.of_submodule {N : LieSubmodule R L M} (hN : Exact R L N n)
    (hQ : Exact R L (M ⧸ N) n) (s : (M ⧸ N) →ₗ[R] M)
    (hs : ∀ q, LieSubmodule.Quotient.mk' N (s q) = q) : Exact R L M n := fun f hf => by
  obtain ⟨g, hg⟩ := hQ ((LieSubmodule.Quotient.mk' N : M →ₗ[R] M ⧸ N).compAlternatingMap f) (by
    rw [d_postcomp, hf]; ext v; exact (LieSubmodule.Quotient.mk' N).toLinearMap.map_zero)
  let g' : L [⋀^Fin n]→ₗ[R] M := s.compAlternatingMap g
  have hg' : (LieSubmodule.Quotient.mk' N : M →ₗ[R] M ⧸ N).compAlternatingMap g' = g := by
    ext v; exact hs (g v)
  obtain ⟨f', hf', e⟩ := exists_restrict N (f - d R L M n g') (by rw [map_sub, hf, d_d, sub_zero])
    fun v => by
      rw [← LieSubmodule.Quotient.mk_eq_zero' (N := N)]
      have h1 := DFunLike.congr_fun hg v
      rw [← hg', d_postcomp] at h1
      change (LieSubmodule.Quotient.mk' N).toLinearMap (f v - d R L M n g' v) = 0
      rw [LinearMap.map_sub, sub_eq_zero]
      exact h1.symm
  obtain ⟨k, hk⟩ := hN f' hf'
  refine ⟨g' + (N.incl : N →ₗ[R] M).compAlternatingMap k, ?_⟩
  rw [map_add, d_postcomp, hk, e, add_sub_cancel]

end LieCohomology
