import QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv.ContinuousBwd
import QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv

/-!
# `CechEdgeSubdiv`, step 3 of 4: `homeo_apply`

Split from `QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 homeo_apply
-/

open Topology TopologicalSpace

set_option linter.unusedSectionVars false

namespace CentralExtension.Cech.PL

variable {V : Type} [Fintype V] [DecidableEq V]

variable {F : Finset (Finset V)} {a b : V}

/-- **Edge subdivision is a homeomorphism of realisations.** -/
noncomputable def homeo (F : Finset (Finset V)) (hab : a ≠ b) : PSpace (sub F a b) ≃ₜ PSpace F where
  toFun q := ⟨fwd a b q.1, fwd_mem hab q.2⟩
  invFun p := ⟨bwd a b p.1, bwd_mem hab p.2⟩
  left_inv q := Subtype.ext (bwd_fwd hab q.2)
  right_inv p := Subtype.ext (fwd_bwd hab p.1)
  continuous_toFun := (continuous_fwd.comp continuous_subtype_val).subtype_mk _
  continuous_invFun := (continuous_bwd.comp continuous_subtype_val).subtype_mk _

theorem homeo_apply (hab : a ≠ b) (q : PSpace (sub F a b)) :
    (homeo F hab q).1 = fwd a b q.1 := rfl

end CentralExtension.Cech.PL
