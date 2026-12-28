import Mathlib.Analysis.InnerProductSpace.Rayleigh

/-!
# A symmetric operator has an eigenvector in every invariant subspace of finite dimension

Archimedean step: T2 exists_eigen_in
-/

set_option autoImplicit false

namespace MathlibExt.Covariant

/-- A symmetric operator that maps a nonzero real subspace of finite dimension to itself has an
eigenvector in it. -/
theorem exists_eigen_in {V : Type*} [AddCommGroup V] [Module ℝ V] (ip : InnerProductSpace.Core ℝ V)
    (S : V →ₗ[ℝ] V) (hsym : ∀ f g, ip.inner (S f) g = ip.inner f (S g)) (W : Submodule ℝ V)
    [FiniteDimensional ℝ W] [Nontrivial W] (hW : ∀ v ∈ W, S v ∈ W) :
    ∃ (μ : ℝ) (v : V), v ∈ W ∧ v ≠ 0 ∧ S v = μ • v := by
  letI : NormedAddCommGroup V := ip.toNormedAddCommGroup
  letI : InnerProductSpace ℝ V := InnerProductSpace.ofCore ip
  have hs : (S.restrict hW).IsSymmetric := fun x y => hsym x y
  obtain ⟨v, hv⟩ := hs.hasEigenvalue_iSup_of_finiteDimensional.exists_hasEigenvector
  exact ⟨_, v, v.2, fun h => hv.2 (Subtype.ext h), congrArg Subtype.val hv.apply_eq_smul⟩

end MathlibExt.Covariant
