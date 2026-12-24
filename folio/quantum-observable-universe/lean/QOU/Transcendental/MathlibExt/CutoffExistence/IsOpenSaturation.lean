import QOU.Transcendental.MathlibExt.CutoffExistence.ExistsExhaustion

/-!
# A properly discontinuous action has a cutoff function, step 3 of 5: `isOpen_saturation`

The overview is in `QOU.Transcendental.MathlibExt.CutoffExistence`.

Archimedean step: T3 `SmoothForms.SmoothAction.isOpen_saturation`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped Topology ContDiff

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction Γ U)

namespace SmoothAction

/-- The action is properly discontinuous: a compact subset of `U` meets only finitely many of its
translates. -/
def IsProperlyDiscontinuous : Prop :=
  ∀ K : Set E, IsCompact K → K ⊆ U → {g : Γ | ∃ x ∈ K, A.act g x ∈ K}.Finite

variable {A}

theorem isOpen_saturation {S : Set E} (hS : IsOpen S) : IsOpen (A.saturation S) := by
  rw [SetAction.saturation_eq_iUnion]
  exact isOpen_iUnion fun g => (A.contDiffOn g).continuousOn.isOpen_inter_preimage U.isOpen hS

end SmoothAction

end MathlibExt.SmoothForms
