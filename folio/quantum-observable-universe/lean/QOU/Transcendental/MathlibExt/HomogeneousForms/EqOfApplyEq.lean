import QOU.Transcendental.MathlibExt.HomogeneousForms.MemInvariantsIff

/-!
# Invariant forms on a homogeneous open set, step 6 of 14: `eq_of_apply_eq`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.eq_of_apply_eq`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

/-- An invariant form is determined by its value at a point whose orbit is `U`. -/
theorem eq_of_apply_eq (hp : p ∈ U) (ht : ∀ x ∈ U, ∃ g, A.act g p = x) {η ζ : smoothForms F U n}
    (hη : η ∈ (A.formsρ σ n).invariants) (hζ : ζ ∈ (A.formsρ σ n).invariants)
    (h : η.1 p = ζ.1 p) : η = ζ := by
  refine ext fun x hx => ?_
  obtain ⟨g, rfl⟩ := ht x hx
  rw [← (A.mem_invariants_iff σ η).1 hη g p hp, ← (A.mem_invariants_iff σ ζ).1 hζ g p hp, h]

end SmoothAction

end MathlibExt.SmoothForms
