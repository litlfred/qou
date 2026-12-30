import QOU.Transcendental.BraidKnotOctonion.CechSubdivCover.NstarSomeNe
import QOU.Transcendental.BraidKnotOctonion.CechSubdivCover
import QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv
import QOU.Transcendental.BraidKnotOctonion.CechSameNerve

/-!
# `CechSubdivCover`, step 5 of 6: `fam_subdiv_eq_split`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSubdivCover` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fam_subdiv_eq_split
-/

set_option linter.unusedSectionVars false

open CategoryTheory Opposite TopologicalSpace
open CentralExtension.CechGerbe

namespace CentralExtension.Cech.PL

variable {X : Type} [TopologicalSpace X]

section StepCover

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
  {ι₀ : Type} {U₀ : ι₀ → Opens X}

namespace Tri

variable (T : Tri X) {a b : T.V} (hab : a ≠ b)


include hab in
/-- The new star cover is the split of the shrunk one at `a`. -/
theorem fam_subdiv_eq_split :
    (T.subdiv hab).fam = splitFam (fun w => tr T.H (ostar T.F a b w)) a
      (tr T.H (T.nstar (a := a) (b := b) none)) (tr T.H (T.nstar (a := a) (b := b) (some a))) := by
  funext x
  erw [fam_subdiv]
  cases x with
  | none => rfl
  | some w =>
    by_cases hw : w = a
    · subst hw; simp
    · rw [splitFam_some_ne hw, T.nstar_some_ne hab hw]


end Tri
end StepCover
end CentralExtension.Cech.PL
