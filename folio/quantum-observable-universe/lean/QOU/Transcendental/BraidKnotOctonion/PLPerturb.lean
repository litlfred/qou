/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.EventuallyReachesPolyOf

set_option autoImplicit false

/-!
# Small perturbations of a polygonal link are Δ-equivalences (issue #8902)

Let the vertices of every component of a polygonal link `L₀` depend continuously on a
parameter `x`, with `L₀` the configuration at `x₀`. Then for `x` near `x₀` every polygonal link
with the vertices at `x` is Δ-equivalent to `L₀`. The components are moved one at a time with
`PolygonalLink.eventually_reaches_polyOf`; the other components enter as a finite family of
segments.

## What is a THEOREM here

* `PolygonalLink.ext'` — links agree when their component counts and components do.
* `PolygonalLink.rest_eq_iUnion_segment` — the rest of a link of `polyOf` components is the
  union of the edges of the other components.
* `PolygonalLink.eventually_deltaEquiv` — **small vertex perturbations are Δ-equivalences.**
* `PolygonalLink.deltaEquiv_of_preconnected` — **a path of polygonal links with fixed vertex
  counts is a Δ-equivalence** (any preconnected parameter space, e.g. `[0, 1]`).

Archimedean step: T3 `ext'`. The remaining 4 statement(s) of this file are one per module in the `PLPerturb/` chain; import `QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected` for all of them.

-/

namespace QOU.MathlibExt.PL

open Set Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink

omit [NormedAddCommGroup E] [NormedSpace ℝ E] in
/-- **Extensionality** with a component-count equation. -/
theorem ext' {E : Type*} [AddCommGroup E] [Module ℝ E] {A B : PolygonalLink ℝ E} (hk : A.k = B.k)
    (h : ∀ i, B.comp (Fin.cast hk i) = A.comp i) : A = B := by
  cases A with
  | mk k comp s d =>
    cases B with
    | mk k' comp' s' d' =>
      simp only at hk
      subst hk
      simp only [PolygonalLink.mk.injEq, true_and, heq_eq_eq]
      funext i
      exact (h i).symm

variable {L₀ : PolygonalLink ℝ E} {N : Fin L₀.k → ℕ}

/-- The edges of the components other than `c`, indexed by component and edge. -/
abbrev OtherEdges (N : Fin L₀.k → ℕ) (c : Fin L₀.k) : Type :=
  Σ i : {i : Fin L₀.k // i ≠ c}, Fin (N i.1 + 3)


end PolygonalLink
end QOU.MathlibExt.PL
