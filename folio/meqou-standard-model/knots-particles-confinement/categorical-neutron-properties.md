The [neutron definition](#def:categorical-neutron) establishes the $\mathcal{B}_3(\mathfrak{u},\mathfrak{d},\mathfrak{d})$ baryon, determining its normal form, mass, $\beta$-decay transition, and :refterm[Coulomb charge]{#meqou-foundations:writhe-character}.

**Step 1: Borromean braid NF.**
The Borromean element $\mathcal{B}_3$ is the same as in the [proton](#def:categorical-proton) construction, with the same class invariants: $\chi_{(3)} = \chi_{(1,1,1)} = 1$ and $\chi_{(2,1)} \approx 1.994$ at $q_0$.

**Step 2: Typed crossings and stabilisation.**
The two down quarks induce stronger $-h_{\mathrm{A}}$ shifts than the single down quark of the proton.

Under the Markov recursion $\mathrm{tr}_M(e^-) = h_{\mathrm{A}} z^2 + z$ at $z = q^3/(q^2+1)$, every channel of $Gx$ remains strictly positive throughout the typed build: the bare nine-crossing neutron and proton elements give $\mathrm{tr}_M \approx +0.4083$ ($\min(Gx) \approx +0.2175$) and $\mathrm{tr}_M \approx +0.5444$ ($\min(Gx) \approx +0.3391$). Because neither bare nucleon exhibits a Frobenius-positivity violation, the minimum-crossing feasible stabiliser has zero crossings for both nucleons, and among non-trivial words the single crossing $\sigma_0$ minimizes $|\mathrm{tr}_M|$ ($|\mathrm{tr}_M| \approx 0.2175$ for the neutron and $0.3391$ for the proton). In particular, no Frobenius-instability depth separates the neutron from the proton.

The eleven-crossing neutron word applies a single two-crossing factor $L_- = \sigma_1\sigma_0$ as an adopted construction input (6 crossings from $\mathcal{B}_3$, 3 from quarks, 2 from $L_-$), although $L_-$ ranks 18th of 41 feasible configurations under $|\mathrm{tr}_M|$. Every non-trivial braid word inside the crossing cap, including the :refterm[electron]{#electron-knot} word $e^- = \sigma_0\sigma_1\sigma_0$, is Frobenius-admissible and competes on the same objective; whether an independent variational constraint selects the two-crossing stabiliser is open.

**Step 3: Neutron invariants.**
For the bare nine-crossing typed elements the class invariants at $q_0$ are ([confinement remark](#rem:confinement-operator-selection-interpretation)):

| | $\chi_{(3)}$ | $\chi_{(2,1)}$ | $\chi_{(1,1,1)}$ | $\mathrm{tr}_M$ |
|---|---|---|---|---|
| proton | $1.122$ | $-0.092$ | $-0.911$ | $0.544$ |
| neutron | $0.911$ | $-0.182$ | $-1.122$ | $0.415$ |

The eleven-crossing neutron and proton words have no linked computation on record, so their invariants are not given here. The decay scale is read through the characters of the single-wrap nucleon elements, $Q_\beta = |\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})|\,E_0$ with $\mathrm{tr}_M = \sum_\lambda y_\lambda \chi_\lambda$, and $E_0$ is the one built from $\mathrm{Cal}_e$ and $\mathrm{Cal}_q$ in [the energy-scale remark](#rem:energy-scale-planck).

**Mass.**

$$
  \mathfrak{m}_{\mathfrak{n}} =
  2\mathcal{S}_{\mathfrak{u}\mathfrak{d}}(q) + \mathcal{S}_{\mathfrak{d}\mathfrak{d}}(q)
$$

At the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} value $q_0$, the base mass is $\mathfrak{m}_{\mathfrak{n}}(q_0) \approx {{ qou.computations.codata-masses.data.m_n_MeV | precision: 6 }}\;\text{MeV}$. The resulting proton--neutron mass splitting is:

$$
  \mathfrak{m}_{\mathfrak{n}} - \mathfrak{m}_{\mathfrak{p}} =
  \mathcal{S}_{\mathfrak{d}\mathfrak{d}}(q) - \mathcal{S}_{\mathfrak{u}\mathfrak{u}}(q)
  \approx 1.293 \text{ MeV}
$$

This splitting arises from the Skein resolution asymmetry between the $\mathfrak{u}\text{-}\mathfrak{u}$ and $\mathfrak{d}\text{-}\mathfrak{d}$ crossing pairs within the rigid $\mathcal{B}_3$ structure.

**Coulomb charge.**

$$
  Q(\mathfrak{n}) =
  1 \cdot (+\tfrac{2}{3}) + 2 \cdot (-\tfrac{1}{3}) = 0.
$$

The sum vanishes by the Standard Model quark-charge assignment, not by crossing orientation alone. A single positive-orientation unknot $\mathfrak{u}$ cannot cancel two negative-orientation unknots $\mathfrak{d}$ of equal magnitude: orientation reversal is a mirror symmetry and forces equal magnitudes ([down quark](#def:down-quark)). Writing $Q(\mathfrak{u}) = a$ and $Q(\mathfrak{d}) = -a$ gives $a - 2a = -a$ for the neutron and $2a - a = +a$ for the proton, so neutrality of the neutron under equal magnitudes would force $a = 0$. The fractional quark charges $(+\tfrac{2}{3}, -\tfrac{1}{3})$ are therefore an adopted input here rather than a consequence of orientation reversal. The inter-neutron Hopf crossings acquire the $q^{-1}$ coefficient associated with negative crossings.
