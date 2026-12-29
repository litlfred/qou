/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainCut.CutsUnionCons

/-!
# Cutting a cycle of arcs along paths of arcs: `dset_subset_pset`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainCut`.

Archimedean step: T3 `dset_subset_pset`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

theorem dset_subset_pset {ds : List (E × Bool)} {e : E} (he : e ∈ ds.map Prod.fst) (b : Bool) :
    dset p (e, b) ⊆ pset p ds := by
  obtain ⟨x, hx, rfl⟩ := List.mem_map.1 he
  intro z hz
  exact mem_pset.2 ⟨x, hx, hz⟩

end Chain

end MathlibExt.Rado
