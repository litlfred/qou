import QOU.Transcendental.MathlibExt.AveragedForms.EqZeroOfAverageable

/-!
# An invariant form with an integrable family of primitives is zero

Let `G` act smoothly and transitively on an open set `U` such that the `G`-invariant forms are
closed.  Let `G` also act on a probability space `Y` by measure-preserving maps, and let `Ξ` be an
equivariant family of smooth forms on `U`, indexed by `Y`, that is locally dominated together
with its first derivatives.  If `d Ξ(y) = η` for all `y`, with `η` a `G`-invariant form, then `η = 0`.

The example is `Y = G ⧸ Γ`, for a subgroup `Γ` of finite covolume, and `Ξ(gΓ) = g ξ`,
for a `Γ`-invariant form `ξ` on `U`.  So an invariant form that is the derivative of a
`Γ`-invariant form `ξ` with integrable first derivatives is zero.

* `SmoothForms.Averageable`: the integrability condition.
* `SmoothForms.SmoothAction.eq_zero_of_averageable`: the statement above.
* `SmoothForms.SmoothAction.eq_zero_of_averageable_translates`: the case of `G ⧸ Γ`.

Archimedean step: T3 `SmoothForms.SmoothAction.eq_zero_of_averageable_translates`
-/

namespace MathlibExt.SmoothForms

open MeasureTheory Set TopologicalSpace ManifoldForms
open scoped Topology ContDiff

namespace SmoothAction

variable {G E Y : Type} [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E} [MeasurableSpace Y] {μ : Measure Y}

variable [CompleteSpace F]

section Quotient

variable (Γ : Subgroup G) {σ : G →* (F →L[ℝ] F)}

omit [MeasurableSpace Y] [CompleteSpace F] in
/-- The translates of a `Γ`-invariant form, as a family on `G ⧸ Γ`. -/
noncomputable def translates (ξ : smoothForms F U n) (hξ : ∀ γ ∈ Γ, A.formsρ σ n γ ξ = ξ) :
    G ⧸ Γ → smoothForms F U n :=
  Quotient.lift (fun g => A.formsρ σ n g ξ) fun g h hgh => by
    have h₁ := hξ _ (QuotientGroup.leftRel_apply.1 hgh)
    rw [map_mul] at h₁
    calc A.formsρ σ n g ξ = A.formsρ σ n g (A.formsρ σ n g⁻¹ (A.formsρ σ n h ξ)) :=
          (congrArg (A.formsρ σ n g) h₁).symm
      _ = A.formsρ σ n h ξ := (A.formsρ σ n).self_inv_apply g _

/-- Let `Γ` have finite covolume in `G`.  An invariant form that is the derivative of a
`Γ`-invariant form whose translates can be averaged over `G ⧸ Γ` is zero. -/
theorem eq_zero_of_averageable_translates [MeasurableSpace (G ⧸ Γ)] {ν : Measure (G ⧸ Γ)}
    [IsProbabilityMeasure ν] [MeasurableConstSMul G (G ⧸ Γ)] [SMulInvariantMeasure G (G ⧸ Γ) ν]
    (hp : p ∈ U) (ht : ∀ x ∈ U, ∃ g, A.act g p = x) (S : A.LocalSection σ p)
    (hcl : ∀ ζ ∈ (A.formsρ σ n).invariants, d ζ = 0) {ξ : smoothForms F U n}
    (hξ : ∀ γ ∈ Γ, A.formsρ σ n γ ξ = ξ)
    (h : Averageable ν U fun y => (A.translates Γ ξ hξ y).1)
    (hη : d ξ ∈ (A.formsρ σ (n + 1)).invariants) : d ξ = 0 := by
  refine A.eq_zero_of_averageable hp ht S hcl h (fun g y => g • y)
    (fun g => ⟨measurable_const_smul g, Measure.ext fun s hs => by
      rw [Measure.map_apply (measurable_const_smul g) hs]
      exact SMulInvariantMeasure.measure_preimage_smul g hs⟩)
    (fun g => measurableEmbedding_const_smul g) ?_ ?_
  · intro g y
    induction y using QuotientGroup.induction_on with
    | H k => exact (LinearMap.congr_fun (map_mul (A.formsρ σ n) g k) ξ).symm
  · intro y
    induction y using QuotientGroup.induction_on with
    | H k => exact (A.d_formsρ σ k ξ).trans (hη k)

end Quotient

end SmoothAction

end MathlibExt.SmoothForms
