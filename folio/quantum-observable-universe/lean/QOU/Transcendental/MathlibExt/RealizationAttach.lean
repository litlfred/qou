import QOU.Transcendental.MathlibExt.RealizationAttach.RetractHomotopic

/-!
# Attaching one simplex to a simplicial set

`SSet.IsAttach f y` says that `K` is obtained from the subcomplex `f : F ⟶ K` by attaching the
nondegenerate simplex `y` along its boundary.

* `SSet.IsAttach.retract_homotopic`: `|F|` is a deformation retract of `|K|` without the centre of `y`.
* `SSet.IsAttach.cellHomeo`: the interior of the simplex is homeomorphic to `|K|` without `|F|`.

Archimedean step: T3 `quasiIso_toPunctured`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

/-- `|F|` and the complement of the centre have the same homology. -/
theorem quasiIso_toPunctured (k : Type u) [Ring k] :
    QuasiIso ((TopCat.chains k).map h.toPunctured) := by
  rw [quasiIso_iff]
  intro i
  rw [quasiIsoAt_iff_isIso_homologyMap]
  exact isIso_homologyMap_of_homotopic _ h.retract
    (h.toPunctured_retract ▸ ContinuousMap.Homotopic.refl _) h.retract_homotopic.symm i

end IsAttach

end SSet
