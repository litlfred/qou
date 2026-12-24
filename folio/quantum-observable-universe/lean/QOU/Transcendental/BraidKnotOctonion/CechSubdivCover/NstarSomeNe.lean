import QOU.Transcendental.BraidKnotOctonion.CechSubdivCover.FamSubdiv
import QOU.Transcendental.BraidKnotOctonion.CechSubdivCover
import QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv
import QOU.Transcendental.BraidKnotOctonion.CechSameNerve

/-!
# `CechSubdivCover`, step 4 of 6: `nstar_some_ne`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSubdivCover` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nstar_some_ne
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
theorem nstar_some_ne {w : T.V} (hwa : w ≠ a) :
    T.nstar (a := a) (b := b) (some w) = ostar T.F a b w := by
  ext x
  change 0 < bwd a b x.1 (some w) ↔ 0 < x.1 w ∧ (w = b → x.1 a < x.1 b)
  by_cases hwb : w = b
  · subst hwb
    rw [bwd_b_pos hab]
    have := x.2.1 a
    constructor
    · intro h; exact ⟨by linarith, fun _ => h⟩
    · intro h; exact h.2 rfl
  · rw [bwd_some_pos hwa hwb]; simp [hwb]


end Tri
end StepCover
end CentralExtension.Cech.PL
