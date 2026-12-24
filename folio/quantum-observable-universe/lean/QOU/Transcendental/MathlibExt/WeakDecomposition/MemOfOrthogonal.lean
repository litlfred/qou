import Mathlib.Analysis.InnerProductSpace.Projection.Basic

/-!
# The decomposition of a closed vector into a limit of exact vectors and an invariant vector, step 1 of 2: `mem_of_orthogonal`

The overview is in `QOU.Transcendental.MathlibExt.WeakDecomposition`.

Archimedean step: T3 `WeakDecomposition.mem_of_orthogonal`
-/

namespace MathlibExt.WeakDecomposition

open Filter
open scoped Topology InnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {S : Submodule ℝ V}
  {C : S →ₗ[ℝ] S} {E E' I : Submodule ℝ V} {ι : Type*} {l : Filter ι} {P P' : ι → V → S}

/-- A vector that is orthogonal to the exact and to the coexact vectors lies in `I`. -/
theorem mem_of_orthogonal [l.NeBot] (hC : ∀ v w : S, ⟪(C v : V), w⟫_ℝ = ⟪(v : V), C w⟫_ℝ)
    (hCE : ∀ v : S, (C v : V) ∈ E ⊔ E') (hPP' : ∀ i v w, ⟪(P i v : V), w⟫_ℝ = ⟪v, P' i w⟫_ℝ)
    (hP'C : ∀ i (v : S), P' i (C v) = C (P' i v)) (hP : ∀ v, Tendsto (fun i => (P i v : V)) l (𝓝 v))
    (hI : IsClosed (I : Set V)) (hCI : ∀ v : S, C v = 0 → (v : V) ∈ I) {θ : V}
    (hE : ∀ e ∈ E, ⟪θ, e⟫_ℝ = 0) (hE' : ∀ e ∈ E', ⟪θ, e⟫_ℝ = 0) : θ ∈ I := by
  have h₁ (v : S) : ⟪θ, C v⟫_ℝ = 0 := by
    obtain ⟨e, he, e', he', h⟩ := Submodule.mem_sup.1 (hCE v)
    rw [← h, inner_add_right, hE e he, hE' e' he', add_zero]
  refine hI.mem_of_tendsto (hP θ) (Eventually.of_forall fun i => hCI _ (Subtype.ext ?_))
  refine (inner_self_eq_zero (𝕜 := ℝ)).1 (?_ : ⟪(C (P i θ) : V), C (P i θ)⟫_ℝ = 0)
  rw [hC, hPP', hP'C]
  exact h₁ _

end MathlibExt.WeakDecomposition
