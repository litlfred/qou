This example evaluates the crossing energy ([crossing energy](#def:crossing-energy)) of the trefoil knot and then shows how binding arises in hadrons.

**Single crossing energy.**
Each crossing in a knot diagram carries Skein weight $q$ (positive crossing) or $-q^{-1}$ (negative crossing). For a positive crossing, the energy contribution is

$$
  \mathfrak{E}_{\mathrm{cross}}^{(+)} = q,
  \qquad
  \mathfrak{E}_{\mathrm{cross}}^{(-)} = -q^{-1}.
$$

The net energy of a single positive crossing minus a single negative crossing is $q - q^{-1}$. This coefficient appears in the Skein relation $T - T^{-1} = q - q^{-1}$.

**Trefoil: three positive crossings.**
The standard diagram of the trefoil $\tau(2,3)$ has three positive crossings. Its total crossing energy is

$$
  \mathfrak{E}_{\mathrm{cross}}(\tau(2,3))
  =  3q.
$$

At the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q \approx 1.110$:

$$
  \mathfrak{E}_{\mathrm{cross}}(\tau(2,3))
   \approx  3 \times 1.110
  =  3.330.
$$

This is positive. The trefoil is a single knot, not a composite, so there is no linking to provide negative binding energy.

**Binding in composites.**
A :refterm[hadron]{#hadron} $\mathfrak{H} = [K_1, \ldots, K_n]_p \oplus \mathcal{L}$ is the closure of a pure braid word $\beta$ on $n \ge 2$ strands. Each strand closes onto itself, so each constituent $K_i$ is an unknot, the closure of a braid on one strand, and carries no crossings of its own. A trefoil is therefore not a constituent of a hadron. Every crossing of $\beta$ lies between two distinct constituents and belongs to the linking $\mathcal{L}$, so the crossing energy of the hadron is the crossing energy of its linking:

$$
  \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H})
  = 
  \mathfrak{E}_{\mathrm{cross}}(\mathcal{L}).
$$

Negative crossings in $\beta$ contribute negative energy. The hadron is *bound*, that is :refterm[crossing-stable]{#crossing-stable-hadron}, when the total is negative: $\mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}) < 0$. The separated constituents are unknots with no crossings, so a crossing-stable hadron has lower crossing energy than its separated constituents. The closure of $\sigma_0^{-2} \in B_2$, the negative Hopf link, is such a hadron, with $\mathfrak{E}_{\mathrm{cross}} = -2q^{-1} < 0$ ([existence of a crossing-stable hadron](#prop:hadron-exists)).

**:refterm[Proton]{#categorical-proton} binding.**
The proton ([proton as Borromean hadron](#ex:hadron-proton)) is not bound in this sense. Its Borromean braid word $(\sigma_0\sigma_1^{-1})^3$ has three positive and three negative crossings, so

$$
  \mathfrak{E}_{\mathrm{cross}}(\mathfrak{p}) = 3q - 3q^{-1} = 3(q - q^{-1}) > 0 \qquad (q > 1).
$$

The negative mutual crossings do not outweigh the positive ones, and crossing energy does not bind the proton. Its three constituents are held together by the Brunnian property of the Borromean link ([topological confinement](#rem:borromean-topological-confinement)), and its mass is read from the Jones–Markov trace of its braid class through the :refterm[mass identity]{#meqou-geometry-and-mass:mass-identity}.
