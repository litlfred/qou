Before [NS regularity](#def:ns-regular-qou) is defined, this remark restates the QOU observability axiom $\mathrm{Hom}(\emptystrand, \mathrm{Ad}(A)) = 0$ in fluid terms.

**Categorical statement.**
No morphism $\phi \colon \emptystrand \to \mathrm{Ad}(A)$ exists within $\mathbf{C}$. The adjoint representation of the Frobenius--Hopf object $A$ admits no trivial sub-object.

**Gauge-theoretic translation.**
$H^0(M, \mathrm{Ad}(P)) = 0$: no nonzero section of the adjoint bundle $\mathrm{Ad}(P) = P \times_G \mathfrak{g}$ remains gauge-equivariant. Every infinitesimal gauge transformation operates nontrivially against some observable.

**No contact-geometric translation.**
Observability does not translate into everywhere non-degeneracy of a Levi form $\mathcal{L}_\varTheta$: on the three-dimensional flow domain the plane field $\ker\varTheta = \xi^\perp$ perpendicular to the vorticity direction $\xi$ has Levi datum given by the single scalar $\xi\cdot\mathrm{curl}\,\xi$ ([core Levi form](#prop:core-levi-form)), and no result in this chapter links the non-vanishing of that scalar to $\mathrm{Hom}(\emptystrand, \mathrm{Ad}(A)) = 0$.

**Fluid-dynamical translation.**
Evaluated on the [brane fluid](#sec:brane-fluid):

1. **No stagnant directions.** Every spatial direction in the :refterm[brane]{#meqou-annexes:brane} actively drives fluid dynamics. The gauge structure strictly forbids directions supporting an identically zero velocity field.
2. **No hidden laminar sectors.** If $\mathrm{Hom}(\emptystrand, \mathrm{Ad}(A)) \neq 0$, a gauge symmetry would render a designated direction dynamically trivial, yielding a guaranteed laminar sector. Observability precludes this: every direction forces dynamic engagement.
3. **Vortex stretching is isotropic.** The [weight-space decomposition](#meqou-foundations:def:weight-decomposition) of the adjoint bundle lacks a trivial component. Consequently, the stretching term $(\omega \cdot \nabla)v$ applies pressure in all directions. Vorticity cannot vent into a "neutral" axis.

**The alternative: what $\mathrm{Hom}(\emptystrand, \mathrm{Ad}(A)) \neq 0$ implies.**

A surviving morphism $\phi \colon \emptystrand \to \mathrm{Ad}(A)$ would establish a **preferred direction** operating in the brane:

- A designated axis where vortex stretching zeroes out.
- A physical channel permitting vorticity to drain without local concentration.

This structural leak would provide an algebraic **laminar channel**: vorticity could relax along the preferred gauge direction without nonlinear engagement.

**Observability excludes such a gauge-invariant neutral axis within the model.** Every internal direction of the brane fluid participates in the gauge-covariant coupling; whether classical vortex interactions concentrate or remain smooth in the $q \to 1^+$ degeneration remains a separate analytical question.
