The :refterm[proton]{#categorical-proton} is a :refterm[hadron]{#hadron}. Its three constituents link in a Borromean configuration.

**Constituent quarks as unknots.**
Quarks are unknots $K_{0_1}$ distinguished by their crossing orientation within the Borromean link. The :refterm[up quark]{#up-quark} $\mathfrak{u}$ carries positive crossing orientation. The :refterm[down quark]{#down-quark} $\mathfrak{d}$ carries negative crossing orientation. The proton $\mathfrak{p}$ comprises two up quarks and one down quark:

$$
  \mathfrak{p} = [\mathfrak{u}, \mathfrak{u}, \mathfrak{d}]_p \oplus \mathcal{L}_{\mathrm{Bor}},
$$

where $\mathcal{L}_{\mathrm{Bor}}$ is the Borromean link.

**Borromean property.**
The Borromean link requires all three components to remain linked. Removing any single component unlinks the remaining two:

- Remove $\mathfrak{u}_1$: the pair $(\mathfrak{u}_2, \mathfrak{d})$ has linking number zero and separates.
- Remove $\mathfrak{u}_2$: the pair $(\mathfrak{u}_1, \mathfrak{d})$ unlinks.
- Remove $\mathfrak{d}$: the pair $(\mathfrak{u}_1, \mathfrak{u}_2)$ unlinks.

The three components form a non-trivial link. Their pairwise linking numbers vanish, but their Milnor triple linking number $\bar{\mu}(123) = \pm 1$ is non-zero. Three-component links in $S^3$ are classified up to link homotopy by the pairwise linking numbers and Milnor's triple linking number; these correspond to the Pontryagin invariants of a characteristic map $T^3 \to S^2$, and when the pairwise numbers vanish the triple number is given by an integral formula, the helicity of an associated vector field on $T^3$ \cite{dgkmsv2013}. This provides the topological mechanism for quark confinement. No single quark can be extracted without dissolving the entire structure. Any two-body subsystem remains topologically trivial.

**Mass from the linking matrix.**
The proton mass decomposes into constituent masses and binding energy:

$$
  \mathfrak{m}_{\mathfrak{p}} = 2\mathfrak{m}(\mathfrak{u}) + \mathfrak{m}(\mathfrak{d}) + \mathfrak{E}_{\mathrm{bind}}.
$$

The binding energy $\mathfrak{E}_{\mathrm{bind}}$ originates from the Borromean linking. Because the individual quark masses $\mathfrak{m}(\mathfrak{u})$ and $\mathfrak{m}(\mathfrak{d})$ are small, the binding energy dominates. The mass of the proton arises overwhelmingly from topological complexity.

The :refterm[crossing energy]{#crossing-energy} does not supply this binding. The Borromean link admits the braid representation $\beta_{\mathrm{Bor}} = (\sigma_0^{-1}\sigma_1)^3 \in B_3$, with three positive and three negative crossings, so

$$
  \mathfrak{E}_{\mathrm{cross}}(\beta_{\mathrm{Bor}}) = 3q - 3q^{-1} = 3(q - q^{-1}),
$$

which is positive for $q > 1$. The binding is topological instead. The Brunnian property of $\mathcal{L}_{\mathrm{Bor}}$ ([topological confinement](#rem:borromean-topological-confinement)) holds the three constituents together, and the mass of the proton is read from the Jones–Markov trace of the braid class of $\beta_{\mathrm{Bor}}$ through the [mass identity](#def:mass-identity), in the normalisation of the [Borromean observable](#def:f-bor-borromean-observable).

**Stability of the proton.**
The proton is the lightest baryon and cannot decay. Topologically, the Borromean link of three unknots is the simplest non-trivial three-component link carrying the correct charge and color quantum numbers. No sequence of Reidemeister moves or Markov stabilizations simplifies it further while preserving the baryon number.
