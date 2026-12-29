import QOU.Transcendental.MathlibExt.StarHomNaturality.PullFormsRho

/-!
# Naturality of the classes of invariant forms for homomorphisms of algebras, step 2 of 9: `pull_mem_invariants`

The overview is in `QOU.Transcendental.MathlibExt.StarHomNaturality`.

Archimedean step: T3 `SmoothForms.EquivariantMap.pull_mem_invariants`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace CategoryTheory
open scoped ContDiff

variable {G G' E E' : Type} [Group G] [Group G'] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] {U : Opens E} {U' : Opens E'}

namespace EquivariantMap

variable {A' : SmoothAction G' U'} {A : SmoothAction G U} {ρ : G' →* G}
  (φ : EquivariantMap A' A ρ) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {σ : G →* (F →L[ℝ] F)} {σ' : G' →* (F →L[ℝ] F)} (hσ : ∀ g, σ (ρ g) = σ' g)

include hσ in
theorem pull_mem_invariants {n : ℕ} {η : smoothForms F U n}
    (hη : η ∈ (A.formsρ σ n).invariants) :
    φ.pull n η ∈ (A'.formsρ σ' n).invariants := fun g =>
  (φ.pull_formsρ hσ n g η).symm.trans (congrArg _ (hη (ρ g)))

end EquivariantMap

end MathlibExt.SmoothForms
