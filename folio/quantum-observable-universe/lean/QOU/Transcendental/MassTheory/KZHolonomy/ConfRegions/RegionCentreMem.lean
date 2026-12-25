import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.EArcHalf
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge.KzGaugeOfBraidConj
import QOU.Transcendental.MathlibExt.PathLebesgue
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Prod.Lex
import QOU.Core.KZConfRegionsOrder

/-!
# `ConfRegions`, step 9 of 13: `regionCentre_mem`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 regionCentre_mem
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex
variable {m : ℕ}

lemma regionCentre_mem (τ : Equiv.Perm (Fin (m + 1))) (j : Fin m) :
    regionCentre τ j ∈ region τ j :=
  genPath_comp_mem_region τ j ⟨by norm_num, by norm_num⟩


end KZHolonomy
