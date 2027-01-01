Interactive periodic table visualizing the knot-theoretic nuclear
shell structure read from the linking constraints and
Borromean binding conditions.  Elements are arranged by nuclear shell
rows (stability pairs) and :refterm[proton]{#meqou-standard-model:categorical-proton} sub-shell filling order
(Mayer--Jensen).  Controls allow switching between nuclear sub-shell,
:refterm[electron]{#meqou-standard-model:electron-knot} block, and fill-order column modes.

Each element tile displays the knot-particle identification per the
GB-NF / confinement source of truth
([confined-particle](#meqou-standard-model:def:confined-particle)) at $q_0$, all at shell
level $\ell = 1$ except the :refterm[neutrino]{#meqou-standard-model:neutrino-knot} at $\ell = 0$:
**protons** as Borromean baryons $B_3(\mathrm{uud})$ (3-strand
flavored Borromean rings),
**neutrons** as $B_3(\mathrm{udd})$,
**electrons** as the word $\sigma_0\sigma_1\sigma_0 \in B_3$, whose closure is the Hopf link (the simulator still draws the backup reading, the trefoil $3_1$, closure of $\sigma_1^3$ in $B_2$),
and **neutrinos** as unknots $\unknot$ (vacuum drag).
The :refterm[fermion--boson decomposition]{#meqou-foundations:fermion-boson-decomposition} classifies the $T(2,n)$ entries via
[fermions are knots, bosons are antiparallel links](#meqou-standard-model:rem:fermion-boson-weight), which rests on the [component count](#meqou-standard-model:prop:fermion-boson-knot-link):
in the $T(2,n)$ family, fermions are single-component odd-$n$ torus knots and bosons are
even-$n$ 2-component links. That rule does not decide the electron's statistics, which remain open.
Building-block data including Jones polynomials and hyperbolic
volumes is in
([building-block knots](#meqou-empirics:rem:building-block-knots)).

**Views:**

1. **Default**: knot-centric layout with electron block coloring
2. **Magic numbers**: shell closures from linking number constraints
3. **Binding energy**: $B/A$ gradient
4. **Alpha clusters**: $k_\alpha$ sub-link count (Borromean decomposition)
5. **:refterm[Transfer matrix]{#meqou-standard-model:transfer-matrix-operator}**: Skein polynomial numerator span bound $(A-1)(A+3)$, denominator dividing $(q^2+1)^{A-1}$
6. **Shell eigenvalues**: $\lambda_+^n$ at outermost electron shell
