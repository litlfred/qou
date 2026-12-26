import QOU.Transcendental.MathlibExt.WeakDecomposition.MemOfOrthogonal

/-!
# The decomposition of a closed vector into a limit of exact vectors and an invariant vector

Let `V` be a real Hilbert space with a subspace `S` of smooth vectors, a subspace `E` of exact
vectors and a subspace `E'` of coexact vectors, and let `C` be a symmetric operator on `S` with
values in `E + E'`.  Suppose that smoothing operators `P`, with adjoints `P'`, commute with `C`,
map `V` to `S`, and approximate the identity.  If the smooth vectors that are annihilated by `C` lie
in a closed subspace `I`, then each vector that is orthogonal to `E'` is the sum of a limit of exact
vectors and a vector of `I`.

In the application `V` consists of the square-integrable forms, `C` is the Casimir operator, and `I`
is the space of invariant forms.  No regularity theorem for elliptic operators is used.

* `WeakDecomposition.mem_of_orthogonal`: a vector orthogonal to `E` and to `E'` lies in `I`.
* `WeakDecomposition.exists_add_eq`: the decomposition.

Archimedean step: T3 `WeakDecomposition.exists_add_eq`
-/

namespace MathlibExt.WeakDecomposition

open Filter
open scoped Topology InnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {S : Submodule ℝ V}
  {C : S →ₗ[ℝ] S} {E E' I : Submodule ℝ V} {ι : Type*} {l : Filter ι} {P P' : ι → V → S}

/-- **A vector that is orthogonal to the coexact vectors is the sum of a limit of exact vectors and
an invariant vector.** -/
theorem exists_add_eq [CompleteSpace V] [l.NeBot]
    (hC : ∀ v w : S, ⟪(C v : V), w⟫_ℝ = ⟪(v : V), C w⟫_ℝ)
    (hCE : ∀ v : S, (C v : V) ∈ E ⊔ E') (hPP' : ∀ i v w, ⟪(P i v : V), w⟫_ℝ = ⟪v, P' i w⟫_ℝ)
    (hP'C : ∀ i (v : S), P' i (C v) = C (P' i v)) (hP : ∀ v, Tendsto (fun i => (P i v : V)) l (𝓝 v))
    (hI : IsClosed (I : Set V)) (hCI : ∀ v : S, C v = 0 → (v : V) ∈ I)
    (hEE' : ∀ e ∈ E, ∀ e' ∈ E', ⟪e, e'⟫_ℝ = 0) {ω : V} (hω : ∀ e ∈ E', ⟪ω, e⟫_ℝ = 0) :
    ∃ β ∈ E.topologicalClosure, ∃ θ ∈ I, β + θ = ω := by
  have : CompleteSpace E.topologicalClosure := E.isClosed_topologicalClosure.completeSpace_coe
  let β : V := E.topologicalClosure.starProjection ω
  have hβ : β ∈ E.topologicalClosure := Submodule.starProjection_apply_mem _ ω
  refine ⟨β, hβ, ω - β, ?_, add_sub_cancel β ω⟩
  refine mem_of_orthogonal hC hCE hPP' hP'C hP hI hCI (fun e he => ?_) fun e' he' => ?_
  · exact Submodule.starProjection_inner_eq_zero ω e (E.le_topologicalClosure he)
  · have h : E.topologicalClosure ≤ (ℝ ∙ e')ᗮ :=
      E.topologicalClosure_minimal (fun e he => Submodule.mem_orthogonal_singleton_iff_inner_left.2
        (hEE' e he e' he')) (Submodule.isClosed_orthogonal _)
    rw [inner_sub_left, hω e' he', Submodule.mem_orthogonal_singleton_iff_inner_left.1 (h hβ),
      sub_zero]

end MathlibExt.WeakDecomposition
