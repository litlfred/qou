import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.NumberTheory.NumberField.InfinitePlace.Embeddings
import Mathlib.NumberTheory.NumberField.InfinitePlace.Basic
import Mathlib.LinearAlgebra.StdBasis

/-!
# Bounded sets in an arithmetic group are finite, step 1 of 6: `finite_norm_le`

The overview is in `QOU.Transcendental.MathlibExt.DiscreteLinearGroup`.

Archimedean step: T3 `DiscreteLinearGroup.finite_norm_le`
-/

namespace MathlibExt.DiscreteLinearGroup

section General

variable {Γ M ι : Type*} [Group Γ] [MulAction Γ M] [Fintype ι] {𝕜 V : ι → Type*}
  [∀ i, NontriviallyNormedField (𝕜 i)] [∀ i, NormedAddCommGroup (V i)] [∀ i, NormedSpace (𝕜 i) (V i)]

/-- Only finitely many elements of a discrete group of operators are bounded by `R`. -/
theorem finite_norm_le (f : Γ →* (∀ i, V i →L[𝕜 i] V i)ˣ) (j : M → ∀ i, V i)
    (hj : ∀ γ m i, j (γ • m) i = (f γ : ∀ i, V i →L[𝕜 i] V i) i (j m i))
    (hfin : ∀ R : ℝ, {m | ‖j m‖ ≤ R}.Finite) {s : Set M}
    (hsf : s.Finite) (hs : ∀ γ : Γ, (∀ m ∈ s, γ • m = m) → γ = 1) (R : ℝ) :
    {γ : Γ | ‖(f γ : ∀ i, V i →L[𝕜 i] V i)‖ ≤ R}.Finite := by
  have hinj : Function.Injective fun (γ : Γ) (m : s) => γ • (m : M) := by
    intro γ δ h
    refine (inv_mul_eq_one.1 (hs _ fun m hm => ?_)).symm
    rw [mul_smul, inv_smul_eq_iff]
    exact congrFun h ⟨m, hm⟩
  have := hsf.to_subtype
  refine Set.Finite.of_finite_image ((Set.Finite.pi' fun m : s => hfin (R * ‖j m‖)).subset ?_)
    hinj.injOn
  rintro _ ⟨γ, hγ, rfl⟩ m
  have hR : 0 ≤ R := (norm_nonneg _).trans hγ
  refine (pi_norm_le_iff_of_nonneg (mul_nonneg hR (norm_nonneg _))).2 fun i => ?_
  rw [hj]
  exact (ContinuousLinearMap.le_opNorm _ _).trans (mul_le_mul
    ((norm_le_pi_norm _ i).trans hγ) (norm_le_pi_norm (j m) i) (norm_nonneg _) hR)

end General

end MathlibExt.DiscreteLinearGroup
