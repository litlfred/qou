The mass $\mathfrak{m}(\varrho)$ of a vortex in any :refterm[quantum observable universe]{#quantum-observable-universe} ([mass identity](#def:mass-identity)) decomposes as a sum of a descended holonomy contribution and finitely many transient contributions localised at the exceptional divisors of the brane boundary ([brane boundary](#def:brane-boundary)):

$$
  \mathfrak{m}(\varrho)
  = 
  \mathrm{Hol}_{\nabla_A}(\varrho_0;\mathfrak{G})
  + 
  \sum_{i=1}^{N}
  \Phi_q(z_i),
$$

where $\Phi_q(z_i)$ gives the quantum dilogarithm ([quantum dilogarithm](#def:quantum-dilogarithm-disambiguation)) evaluated at the $i$-th blow-up centre $z_i$, and $\varrho_0$ forms the unknot core of $\varrho$. Every term lies in the coefficient ring of the [mass identity](#def:mass-identity); absolute values enter only when a value is compared with a measurement.

**Relationship to the brane-tower conjecture**

The analogous decomposition for morphisms supported along the recursive brane tower ([recursive brane tower](#def:recursive-brane-tower)) is itself conjectural ([Topological Decomposition of Mass](#conj:topological-mass)); only its upper bound is proved ([upper bound](#prop:topological-mass-upper-bound)). That conjecture uses the :refterm[descent projection]{#descent-involution} $\hat\tau_n$ and Frobenius categorical traces to split $\mathfrak{m}(\varrho)$ into descended and transient parts.

The present conjecture concerns the vortex case: $\varrho$ forms a closed cycle whose support does not necessarily factor through a finite brane-tower extension. The holonomy $\mathrm{Hol}_{\nabla_A}$ along $\varrho_0$ (the flat gauge-field holonomy of the base-level connection) replaces the :refterm[descent]{#descent}-trace part. The quantum-dilogarithm sum stands for the transient blow-up contributions at the exceptional divisors of the brane boundary $\partial A$. These contributions cannot be the transient traces of $\varrho$, because [a transient trace is not a quantum dilogarithm](#prop:transient-trace-not-dilogarithm).
