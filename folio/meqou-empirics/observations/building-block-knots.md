Every particle is built from knots and links embeddable on :refterm[Bring's surface]{#meqou-foundations:brings-surface}. The building blocks are catalogued here.

**Visual convention**

- **Solid** (filled ●) = particle
- **Outlined** (hollow ○) = antiparticle
- **Dashed** (⊙) = neutral antiparticle

The mirror operation $\sigma$ reverses all crossings. For chiral knots, it produces a distinct knot. For amphichiral knots, it returns the same knot.

**Table 1: Fundamental knots**

Throughout Tables 1, 3, and 5, $J(q)$ denotes the unknot-normalized Jones polynomial determined by $J(\unknot) = 1$ and the skein relation $q^{-1} J(L_+) - q J(L_-) = (q^{1/2} - q^{-1/2}) J(L_0)$ (specializing the two-variable HOMFLY-PT polynomial at $v = q$, $z = q^{1/2} - q^{-1/2}$).

See [Table 1](#tbl:building-block-knots-table1-data).

Torus knots have $\mathrm{Vol} = 0$, so their mass has no volume term. It is still not zero at $q = 1$ ([the mass is not a multiple of $q - 1$](#meqou-geometry-and-mass:prop:mass-not-multiple-of-q-minus-one)).

**Table 2: Derived knots**

See [Table 2](#tbl:building-block-knots-table2-data).

The figure-eight knot $4_1$ is amphichiral. Its volume $\mathrm{Vol}(4_1) = 2.0299$ drives the mass mechanism ([cohomological embedding](#meqou-geometry-and-mass:prop:cohomological-embedding)).

**Table 3: Links**

See [Table 3](#tbl:building-block-knots-table3-data).

**Table 4: Mirror completion**

Table 4 lists each word's mirror, which is the knot of its [antiparticle](#meqou-standard-model:def:antiparticle): the antiparticle is the mirror word with the dual strand weights.

See [Table 4](#tbl:building-block-knots-table4-data).

**Mass from knot energy**

The tables assign a knot $K$ the model energy

$$
  \mathfrak{E}_{\mathrm{model}}(K) =  \frac{\mathrm{Vol}(K)}{\hbar_q^2}
  +  \sum_{\text{crossings}} \mathfrak{E}_{\times}(q) ,
$$

the [vacuum volume scale](#meqou-standard-model:def:vacuum-volume-scale) plus the crossing energies. It is an assignment, not the [mass identity](#meqou-geometry-and-mass:def:mass-identity).

- **Torus knots** ($\mathrm{Vol} = 0$): The energy comes from crossing energy; in the two-strand torus-knot model the trefoil carries crossing energy $3 \cdot \mathfrak{E}_{\times}(q) \cdot \mu_0$. This is not the electron mass: with $\mu_0 = E_0$ the electron's mass-tower action is $q(q-1)$, so $m_e = q(q-1)\,\mu_0$.
- **Hyperbolic knots** ($\mathrm{Vol} > 0$): The energy combines volume and crossing terms. At the active proton-pinned aether deformation parameter $q_0$, the figure-eight period coupling of the Higgs mass mechanism gives $m_\mu / m_e = \mathrm{Vol}(4_1) / \hbar_{q_0}^2$ as a forward prediction :refterm[conditional]{#meqou-annexes:estimate-status-conditional} on the [lepton relation](#conj:muon-lepton-relation), $+211.21\;\mathrm{ppb}$ high.
- **Links**: Linking numbers and hyperbolic link complements govern multi-component closures, including the primary three-strand charged-lepton ladder ($e^-: \sigma_0\sigma_1\sigma_0 \to 2^2_1$, $\mu^-: \sigma_0^4\sigma_1^{-1} \to 4^2_1$, and $\tau^-: \sigma_0^6\sigma_1^{-1} \to 6^2_1 = T(2,6)$, a torus link with $\mathrm{Vol} = 0$ and linking number $3$).

**Jones polynomial at $q = q_0$**

See [Table 5](#tbl:building-block-knots-table5-data).

Evaluating the exact polynomials $J(q)$ of Tables 1--3 at the proton-anchored aether deformation parameter $q_0 \approx 1.10997858$ yields the numerical values in Table 5, encoding the $q$-deformation of each knot's categorical action.

**Categorical action at $q = q_0$**

The column $\mathfrak{S}_q(K)$ of Table 7 records the model energy above, a hyperbolic volume term plus a crossing energy term. It is an assignment and not the trace $\mathrm{tr}_\tau(\rho(\mathcal{B}_K))$.

**Fundamental constants from $q$:**

See [Table 6](#tbl:building-block-knots-table6-data).

**Categorical action per building block:**

See [Table 7](#tbl:building-block-knots-table7-data).

The neutron--proton mass difference $\delta_{\mathrm{Skein}} = \mathcal{S}_{\mathfrak{d}\mathfrak{d}}(q) - \mathcal{S}_{\mathfrak{u}\mathfrak{u}}(q) \approx 1.293$ MeV arises from the pair Skein asymmetry between $\mathfrak{d}\mathfrak{d}$ and $\mathfrak{u}\mathfrak{u}$ crossings.

**Key consequence for beta decay.** The electron's categorical action $\mathfrak{S}_q(e)$, the neutrino's $\mathfrak{S}_q(\nu) = 0$, and the nuclear actions $\mathfrak{S}_q(\mathcal{N})$ depend solely on $q$. The $Q$-value $Q = \mathfrak{S}_q(\mathrm{par}) - \mathfrak{S}_q(\mathrm{dau}) - \mathfrak{S}_q(e)$ requires no external constants.
