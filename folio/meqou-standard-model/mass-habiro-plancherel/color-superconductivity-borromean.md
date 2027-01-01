*This is a reading, not a theorem.* The critical density $\rho_c$, the overlap of colour tubes and the breaking of colour-flavour symmetry below are not defined objects of the paper, so what follows is a physical picture, not a mathematical statement. The link invariants it quotes are known facts and are kept as context.

Consider the [Descartes universe](#meqou-foundations:ex:c-quantum-universe) at :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q = q_0$. One reads the ground state of strange quark matter at baryon densities $\rho > \rho_c$ as having undergone a topological phase transition:

1. The Borromean linking $\mathcal{B}_3$ of each baryon is disrupted.
2. Quarks recombine into [Hopf diquark](#def:hopf-diquark) Cooper pairs $D_{[ij]}^{[ab]}$ in the color-antitriplet channel.
3. The condensate of all nine flavor-color diquark species spontaneously breaks $\mathrm{SU}(3)_c \times \mathrm{SU}(3)_L \times \mathrm{SU}(3)_R$ to the diagonal $\mathrm{SU}(3)_{c+L+R}$, realizing color-flavor locking.
4. The Milnor invariant $\bar{\mu}(123)$ goes from $1$ (Borromean link, confined phase) to $0$ (pairwise Hopf-linked, CFL phase); the reading takes it as the topological order parameter of the transition.

**Milnor order parameter.**
The Borromean link exhibits pairwise linking numbers $\mathrm{lk}(i,j) = 0$ but Milnor triple linking $\bar{\mu}(123) = 1$ ([Borromean baryon](#def:borromean-baryon)). This triple invariant defines confinement via inseparability without pairwise linking.

In the CFL phase, pairs of quarks are Hopf-linked: $\mathrm{lk}(i,j) = \pm 1$ for all $i \neq j$. The Milnor triple linking becomes $\bar{\mu}(123) = 0$. Triple inseparability yields to pairwise binding.

The transition features:

| Invariant | Borromean (confined) | CFL (superconducting) |
|-----------|---------------------|----------------------|
| $\mathrm{lk}(i,j)$ | $0$ for all $i \neq j$ | $\pm 1$ for all $i \neq j$ |
| $\bar{\mu}(123)$ | $1$ | $0$ |
| Vol(complement) | $7.32772$ | $0$ (torus link) |
| Stable diquarks | No | Yes (condensate) |

The Milnor invariant is an integer-valued concordance invariant, so it takes no values between $\bar{\mu} = 1$ and $\bar{\mu} = 0$. The reading takes this jump as the mark of a first-order transition. No free energy or order parameter is defined here from which the order of a transition would follow, so this is part of the reading, not a consequence of the topology.

**Color-tube overlap.**
The three color tubes of :refterm[Bring's surface]{#meqou-foundations:brings-surface} ([color tube coordinates](#meqou-geometry-and-mass:def:color-tube-coordinates)) possess a transverse scale set by the resolvent separation $|w_k - w_l| \sim |c_r|$. At low density, color tubes of adjacent baryons remain isolated. At density $\rho$, inter-baryon spacing scales as $\rho^{-1/3}$.

When $\rho^{-1/3} \lesssim |c_r|$, adjacent color tubes overlap. A quark in :refterm[color tube]{#meqou-geometry-and-mass:color-tube-fibers} $a$ of baryon $1$ forms a Hopf link with a quark in color tube $b$ of baryon $2$, yielding a [Hopf diquark](#def:hopf-diquark). This inter-baryon Hopf linking disrupts the intra-baryon Borromean structure. Once a quark Hopf-links externally, its internal Borromean triple breaks.

The cascade proceeds as follows:
1. Color tubes overlap at $\rho \sim \rho_c$.
2. Inter-baryon Hopf diquarks form spontaneously.
3. Each diquark breaks a Borromean triple, freeing two quarks.
4. Freed quarks form new diquarks with neighbors.
5. The system rearranges into a Hopf-diquark condensate.

**$\epsilon^{abc}$ from linking orientation.**
In the CFL phase, the pairing pattern locks color and flavor: $\langle \mathfrak{q}_i^a \mathfrak{q}_j^b \rangle \propto \epsilon^{abc}\epsilon_{ijk}$ \cite{alford1999}. This antisymmetric tensor arises from the Hopf linking number.

The Hopf link $\mathcal{L}_H$ gives linking number $\mathrm{lk} = +1$ for a chosen orientation. Exchanging components reverses the linking number: $\mathrm{lk}(a, b) = -\mathrm{lk}(b, a)$. For three color tubes $(r, g, b)$, the three independent diquark orientations produce the antisymmetric tensor:
$$
  \mathrm{lk}(a, b)
  = 
  \epsilon^{abc}\delta_{c, \text{spectator}},
$$
where the "spectator" color $c$ denotes the tube excluded from the diquark. This generates the CFL pairing pattern.

**CFL gap.**
The superconducting pairing gap $\Delta_{\mathrm{CFL}}$ is the energy threshold required to dissociate a diquark pair. The reading identifies it with the crossing energy of the binding Hopf link:

$$
  \Delta_{\mathrm{CFL}}
  = 
  |\mathfrak{E}_{\mathrm{cross}}(\mathcal{L}_H)|
  = 
  q + q^{-1}
   \approx  2.011 \quad\text{Skein units}.
$$

This is the strong-channel energy of a single Hopf-link pair, in Skein units. The size of a Skein unit in MeV is not fixed here, so there is no comparison yet with the perturbative QCD value of $\Delta_{\mathrm{CFL}}$.

**Phase sequence in :refterm[neutron]{#categorical-neutron} stars.**
Together with the [strangelet crossing energy](#prop:strangelet-crossing-energy), the reading suggests a layered structure in neutron stars. The critical density $\rho_c$ is not computed.


| Layer | Density | Topology | Phase |
|-------|---------|----------|-------|
| Crust | $\rho < \rho_0$ | $\mathcal{B}_3$ baryons in lattice | Nuclear solid |
| Outer core | $\rho_0 < \rho < 2\rho_0$ | $\mathcal{B}_3$ with hyperons ($T_{2,5}^{\sigma}$) | Hyperonic fluid |
| Inner core | $2\rho_0 < \rho < \rho_c$ | Borromean dissolution | Quark matter |
| Deep core | $\rho > \rho_c$ | $D_{[ij]}^{[ab]}$ Hopf condensate | CFL superconductor |

The triple invariant $\bar{\mu}(123)$ is defined only modulo the greatest common divisor of the pairwise linking numbers, so when these are $\pm 1$ it is $0$. In the reading the transition between layers is first order, marked by the jump in $\bar{\mu}$.

**Falsifiability.**
The reading suggests two qualitative signatures.
1. **Cooling rate.** The CFL gap suppresses :refterm[neutrino]{#neutrino-knot} emission below $T \sim \Delta_{\mathrm{CFL}} / k_B$. Stars with CFL cores cool more slowly at intermediate ages.
2. **Gravitational wave signature.** The first-order transition at $\rho_c$ introduces a density discontinuity. This shifts the $f$-mode oscillation spectrum of neutron stars. This signature is accessible to LIGO/Virgo.
