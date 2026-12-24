import QOU.Transcendental.MathlibExt.SingularLebesgue

/-!
# The Lebesgue number lemma along one simplex

If each point of the image of a singular simplex `σ` has one of the sets `U α` as a neighbourhood,
then `σ` satisfies the Lebesgue condition for `U`. The sets need not cover the whole space. This is
`MathlibExt.SingularLebesgue.exists_leb` for the identity of the simplex and the sets `σ⁻¹(U α)`.
-/

set_option autoImplicit false

namespace MathlibExt.SingularLebesgueLocal

open Set MathlibExt.LinearSimplices MathlibExt.SmallSingularChains MathlibExt.SingularAffine

universe u

/-- A simplex whose points have neighbourhoods among the `U α` is Lebesgue for `U`. -/
theorem exists_leb_of_range {X : Type u} [TopologicalSpace X] {ι : Type*} {U : ι → Set X} {n : ℕ}
    (σ : C(Δ n, X)) (hU : ∀ t, ∃ α, U α ∈ nhds (σ t)) :
    ∃ r, Leb (A := singular X) (inSets U) σ r := by
  obtain ⟨r, hr⟩ := SingularLebesgue.exists_leb (U := fun α => σ ⁻¹' U α)
    (fun t => (hU t).imp fun _ h => σ.continuous.continuousAt h) (ContinuousMap.id (Δ n))
  refine ⟨r, fun a v hv => (hr a v hv).imp fun α hα => ?_⟩
  rintro _ ⟨t, rfl⟩
  exact hα ⟨t, rfl⟩

end MathlibExt.SingularLebesgueLocal
