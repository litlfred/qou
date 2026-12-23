import QOU.MathlibExt.CoveringAction.IsCoveringMapToTop

/-!
# Coverings from free actions

* `IsCoveringMap.of_mulAction`: let `G` act on `E` by homeomorphisms, such that every point has a
  neighbourhood that all `g ≠ 1` move off itself. A quotient map `p : E → B` whose fibres are the
  orbits is a covering map.
* `SSet.isCoveringMap_toTop`: let `G` act on a simplicial set `E` whose vertices are labelled, such that
  the action on the labels is free. If the fibres of `p : E ⟶ K` are the orbits, then the realization
  of `p` is a covering map.
-/
