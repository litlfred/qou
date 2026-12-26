<!-- lean-terms: context -->

*The **:defterm[`BarEvenKernel` typeclass]{#q-beta-bar-even-kernel-typeclass}** is the parametric Lean class that bundles three of the four formalize-first gates for a kernel candidate $F(q)$: radius of convergence, the $q=1$ shadow, and direction sanity. Instantiating `BarEvenKernel` is equivalent to clearing these three gates simultaneously.*

This bundles the radius-of-convergence, $q=1$ shadow, and direction-sanity checks into a single step for Lean. It operationalises the pre-flight checklist. The $\S 4(a)$ field encodes the [radius-of-convergence conjecture](../mass-habiro-plancherel/q-beta-radius-of-convergence-gate.md) as a test condition; the class defines the checklist and does not assert that conjecture. The fourth invariant, bar-evenness, is not a field of the class: it is a structural identity in `CommRing R`, proved separately. The composition theorem lifts the bundle into the individual gate classes.
