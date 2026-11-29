The [neutron definition](#def:categorical-neutron) establishes the $\mathcal{B}_3(\mathfrak{u},\mathfrak{d},\mathfrak{d})$ baryon, determining its normal form, mass, $\beta$-decay transition, and :refterm[Coulomb charge]{#coulomb-charge}.

**Step 1: Borromean braid NF.**
As in the [proton](#def:categorical-proton) construction, $\mathrm{net}(\mathcal{B}_3) = +1.000$, establishing intrinsic Hopf link content without an independent $\mathcal{L}_H$ factor.

**Step 2: Typed crossings and gluon stabilisation.**
The two down quarks induce stronger $-h_{\mathrm{A}}$ shifts than the single down quark of the proton.

Under the Markov recursion $\mathrm{tr}_M(e^-) = h_{\mathrm{A}} z^2 + z$ at $z = q^3/(q^2+1)$, every channel of $Gx$ remains strictly positive throughout the typed build: the bare nine-crossing neutron and proton elements give $\mathrm{tr}_M \approx +0.4083$ ($\min(Gx) \approx +0.2175$) and $\mathrm{tr}_M \approx +0.5444$ ($\min(Gx) \approx +0.3391$). Because neither bare nucleon exhibits a Frobenius-positivity violation, the minimum-crossing feasible stabiliser has zero gluon crossings for both nucleons, and among non-trivial words the single crossing $\sigma_0$ minimizes $|\mathrm{tr}_M|$ ($|\mathrm{tr}_M| \approx 0.2175$ for the neutron and $0.3391$ for the proton). In particular, no Frobenius-instability depth separates the neutron from the proton.

The eleven-crossing neutron word applies a single two-crossing factor $L_- = \sigma_1\sigma_0$ as an adopted construction input (6 crossings from $\mathcal{B}_3$, 3 from quarks, 2 from $L_-$), yielding $\mathrm{net}(\mathfrak{n}) = +0.7976$ (whereas $L_-$ ranks 18th of 41 feasible configurations under $|\mathrm{tr}_M|$). Every non-trivial braid word inside the crossing cap, including the :refterm[electron]{#electron-knot} word $e^- = \sigma_0\sigma_1\sigma_0$, is Frobenius-admissible and competes on the same objective; whether an independent variational constraint selects the two-crossing stabiliser is open.

**Step 3: Neutron NF (eleven-crossing word).**
At $q_0 \approx 1.1100$:

$$
  \mathrm{net}(\mathfrak{n}) = +0.7976
$$

Relative to the eleven-crossing proton ($\mathrm{net} = +1.0065$), the additional down quark carries a larger negative $L_+$ component ($-0.2206$ versus $-0.1114$), while the $e^-$ channel ($e^- \approx +1.0$) dominates both nucleons.

**Transition: proton $\to$ neutron.**
The normal-form difference between the two eleven-crossing words yields the dimensionless $\beta$-decay transition:

$$
  \Delta\mathrm{net}(\mathfrak{n} - \mathfrak{p})
  = 0.7976 - 1.0065 = -0.2089
$$

Dividing $\mathfrak{Q}_\beta$ by $|\Delta\mathrm{net}|$ defines the conversion ratio $\mathfrak{E}_0 = \mathfrak{Q}_\beta / |\Delta\mathrm{net}| \approx 4.155\;\text{MeV}$.

**Mass.**

$$
  \mathfrak{m}_{\mathfrak{n}} =
  2\mathcal{S}_{\mathfrak{u}\mathfrak{d}}(q) + \mathcal{S}_{\mathfrak{d}\mathfrak{d}}(q)
$$

At the :refterm[aether deformation parameter]{#aether-parameter} value $q_0$, the base mass is $\mathfrak{m}_{\mathfrak{n}}(q_0) \approx {{ qou.computations.codata-masses.data.m_n_MeV | precision: 6 }}\;\text{MeV}$. The resulting proton--neutron mass splitting is:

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
