/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.BraidDiagram
import QOU.Transcendental.BraidKnotOctonion.GenBraid.Isotopy

set_option autoImplicit false

/-!
# The skew picture of a braid word has the same closure

`deltaEquiv_skew_path`: when the middle vertices of the crossings move along a continuous path in `(0, 1)`, the closures at the two ends
are Δ-equivalent.

Archimedean step: T3 deltaEquiv_skew_path

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot

/-- **Moving the middle vertices of the crossings is a braid isotopy.** -/
theorem deltaEquiv_skew_path {n : ℕ} (w : BraidWord n) {θ : unitInterval → ℝ} (hθ : Continuous θ) (h0 : ∀ t, 0 < θ t)
    (h1 : ∀ t, θ t < 1) : DeltaEquiv ((skewBraid w (θ 0) (h0 0) (h1 0)).genClosure (skew_distinct (h0 0) (h1 0)))
      ((skewBraid w (θ 1) (h0 1) (h1 1)).genClosure (skew_distinct (h0 1) (h1 1))) :=
  GenBraid.deltaEquiv_of_isotopy (fun t => skewBraid w (θ t) (h0 t) (h1 t))
    (fun j => by
      change Continuous fun t : unitInterval => ((j.val / 2 : ℕ) : ℝ) + (j.val % 2 : ℕ) * θ t
      fun_prop)
    (fun p j => by
      change Continuous fun t : unitInterval => (skewY w p (j.val / 2) ((j.val % 2 : ℕ) * θ t), _)
      unfold skewY; fun_prop) (fun _ => rfl) (fun t => skew_distinct (h0 t) (h1 t))

end QOU.MathlibExt.PL.GeomBraid
