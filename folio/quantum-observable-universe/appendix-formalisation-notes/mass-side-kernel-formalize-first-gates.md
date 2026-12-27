<!-- lean-terms: context -->

*The **:defterm[`MassSideKernel` typeclass]{#mass-side-kernel-formalize-first-gates}** is the parametric Lean class that bundles the mass-theory analogs of three formalize-first gates for a candidate `linking_weight` function $w(q)$: anchor stability, the $q=1$ shadow, and direction sanity. Instantiating `MassSideKernel` requires clearing these three mass-side gates simultaneously.*

Three parametric classes implement the anchor-stable, $q=1$ shadow (open categorical gap), and direction-sanity gates for the mass side; the bar-even invariant is a structural identity proved separately and is not a field of the bundle. The direction-sanity check uses an additive threshold. The $q=1$ shadow uses an `Option ℝ` parameter to accommodate hypothetical anchors. This infrastructure evaluates future candidates through a unified Lean class-instance attempt.
