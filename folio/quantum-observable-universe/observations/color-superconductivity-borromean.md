*Let $(\mathbf{C}, \varTheta, G, \mathcal{S})$ be the Descartes universe at :refterm[aether deformation parameter]{#aether-parameter} $q = q_0$. At baryon densities $\rho > \rho_c$, the ground state of strange quark matter undergoes a topological phase transition:*

*1. The Borromean linking $\mathcal{B}_3$ of each baryon is disrupted.*
*2. Quarks recombine into [Hopf diquark](#def:hopf-diquark) Cooper pairs $D_{[ij]}^{[ab]}$ in the color-antitriplet channel.*
*3. The condensate of all nine flavor-color diquark species spontaneously breaks $\mathrm{SU}(3)_c \times \mathrm{SU}(3)_L \times \mathrm{SU}(3)_R$ to the diagonal $\mathrm{SU}(3)_{c+L+R}$, realizing color-flavor locking.*
*4. The Milnor invariant $\bar{\mu}(123)$ of the Borromean link transitions from $1$ in the confined phase to $0$ in the CFL phase. This serves as the topological order parameter of the transition.*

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
| Mass source | Borromean volume | :refterm[Crossing energy]{#crossing-energy} |

Continuous interpolation between $\bar{\mu} = 1$ and $\bar{\mu} = 0$ is impossible. The Milnor invariant is a concordance invariant and jumps discontinuously. This forces a first-order topological phase transition.

**Color-tube overlap.**
The three color tubes of :refterm[Bring's surface]{#brings-surface} ([color tube coordinates](#def:color-tube-coordinates)) possess a transverse scale set by the resolvent separation $|w_k - w_l| \sim |c_r|$. At low density, color tubes of adjacent baryons remain isolated. At density $\rho$, inter-baryon spacing scales as $\rho^{-1/3}$.

When $\rho^{-1/3} \lesssim |c_r|$, adjacent color tubes overlap. A quark in :refterm[color tube]{#color-tube-fibers} $a$ of baryon $1$ forms a Hopf link with a quark in color tube $b$ of baryon $2$, yielding a [Hopf diquark](#def:hopf-diquark). This inter-baryon Hopf linking disrupts the intra-baryon Borromean structure. Once a quark Hopf-links externally, its internal Borromean triple breaks.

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
The superconducting pairing gap $\Delta_{\mathrm{CFL}}$ is the energy threshold required to dissociate a diquark pair. It equals the crossing energy of the binding Hopf link:

$$
  \Delta_{\mathrm{CFL}}
  = 
  |\mathfrak{E}_{\mathrm{cross}}(\mathcal{L}_H)|
  = 
  q + q^{-1}
   \approx  2.011 \quad\text{Skein units}.
$$

This is the strong-channel energy of a single Hopf-link pair. Converting to physical units via the :refterm[proton]{#categorical-proton} mass scale $m_p \approx 938$ MeV and the Borromean volume ratio gives:

$$
  \Delta_{\mathrm{CFL}}^{\mathrm{phys}}
   \sim 
  \frac{q + q^{-1}}{V_B / \hbar_q^2}
   \cdot  m_pc^2
   \sim 
  \frac{2.011}{746.4}
   \times  938  \mathrm{MeV}
   \approx  2.5  \mathrm{MeV}.
$$

This estimate falls **below** perturbative QCD predictions of $\Delta_{\mathrm{CFL}} \sim 10\text{--}100$ MeV at high density, by a factor of roughly $4$ to $40$. It is a single-pair estimate; multi-diquark coherence effects would raise it, and whether they close a gap of this size is not established here.

**Phase sequence in :refterm[neutron]{#categorical-neutron} stars.**
The [strangelet crossing energy](#prop:strangelet-crossing-energy) and [energy crossover](#prop:borromean-hopf-energy-crossover) establish a layered structure in neutron stars:

| Layer | Density | Topology | Phase |
|-------|---------|----------|-------|
| Crust | $\rho < \rho_0$ | $\mathcal{B}_3$ baryons in lattice | Nuclear solid |
| Outer core | $\rho_0 < \rho < 2\rho_0$ | $\mathcal{B}_3$ with hyperons ($T_{2,5}^{\sigma}$) | Hyperonic fluid |
| Inner core | $2\rho_0 < \rho < \rho_c$ | Borromean dissolution | Quark matter |
| Deep core | $\rho > \rho_c$ | $D_{[ij]}^{[ab]}$ Hopf condensate | CFL superconductor |

The topological invariants $\bar{\mu}(123)$ and $\mathrm{lk}(i,j)$ cannot simultaneously take non-zero values. The transition between layers is first-order. It is indicated by the discontinuous jump in $\bar{\mu}$.

**Falsifiability.**
The conjecture provides three predictions.
1. **Neutron star mass-radius relation.** The CFL core possesses a stiffer equation of state than nuclear matter. The zero-volume contribution to mass results in lower density at a given pressure. This induces a kink in the $M(R)$ relation at $\rho_c$.
2. **Cooling rate.** The CFL gap $\Delta_{\mathrm{CFL}} \approx 2.5$ MeV suppresses :refterm[neutrino]{#neutrino-knot} emission below $T \sim \Delta_{\mathrm{CFL}} / k_B \sim 3 \times 10^{10}$ K. Stars with CFL cores cool more slowly at intermediate ages.
3. **Gravitational wave signature.** The first-order transition at $\rho_c$ introduces a density discontinuity. This shifts the $f$-mode oscillation spectrum of neutron stars. This signature is accessible to LIGO/Virgo.
