import QOU.Transcendental.MathlibExt.BasicForms.DLogContractionCons

/-!
# Invariant forms on the cone without a component along the scalars

Let `A` be a real Banach algebra with involution, and `N` a homogeneous function on the cone of the
elements `g g*`.  If the invariant forms of degree `n` are closed, then an invariant form of degree
`n + 1` is the sum of an invariant form that vanishes on the direction of the scalars and of the
differential of a form that is invariant under the units `g` with `N(g g*) = 1`.

* `HermitianSquares.HomogeneousFunction.pullNormalise_eq`: an invariant form that vanishes on the
  direction of the scalars is fixed by the pullback along the normalisation.
* `HermitianSquares.HomogeneousFunction.contraction`: the contraction with the field `y ↦ y`.
* `HermitianSquares.HomogeneousFunction.logContraction`: its product with `log N`.
* `HermitianSquares.HomogeneousFunction.exists_basic_add_d`: the decomposition.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.exists_basic_add_d`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms Poincare
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

/-- **The component along the scalars is exact.**  An invariant form is the sum of an invariant form
without a component along the scalars and the differential of a form that is invariant under the
elements `g` with `N(g g*) = 1`. -/
theorem exists_basic_add_d {η : smoothForms F (cone A) (n + 1)}
    (hη : η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) (n + 1)).invariants)
    (hd : ∀ ζ ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n).invariants, SmoothForms.d ζ = 0) :
    ∃ τ ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) (n + 1)).invariants,
      (∀ w, τ.1 1 (Fin.cons 1 w) = 0) ∧ ∃ θ : smoothForms F (cone A) n,
        (∀ g : Aˣ, N.toFun ((action A).act g 1) = 1 → pullAct g θ = θ) ∧
          η = τ + SmoothForms.d θ := by
  have h := mem_invariants_iff_pullAct.1 hη
  have hc : contraction η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n).invariants :=
    mem_invariants_iff_pullAct.2 fun g => by rw [pullAct_contraction, h]
  refine ⟨η - SmoothForms.d (N.logContraction η), Submodule.sub_mem _ hη
    (mem_invariants_iff_pullAct.2 fun g => ?_), fun w => ?_, N.logContraction η, fun g hg => ?_,
    (sub_add_cancel _ _).symm⟩
  · refine (d_pull _ _ _).symm.trans ((congrArg SmoothForms.d
      (N.pullAct_logContraction g (h g))).trans ?_)
    rw [map_add, map_smul, hd _ hc, smul_zero, zero_add]
  · exact sub_eq_zero.2 (N.d_logContraction_cons η w).symm
  · rw [N.pullAct_logContraction g (h g), hg, Real.log_one, zero_smul, zero_add]

end HomogeneousFunction

end MathlibExt.HermitianSquares
