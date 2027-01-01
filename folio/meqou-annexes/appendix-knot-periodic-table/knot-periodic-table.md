Every neutral atom is a composite knot configuration built from
protons, neutrons, and electrons via the three generation operations
([knot-particle generation](#meqou-standard-model:def:knot-particle-generation)).
The knot formula for an atom with $Z$ protons and $N$ neutrons is

$$
  Z\mathfrak{p}  \oplus  N\mathfrak{n}
   \oplus  Z \cdot e^-
$$

where $\mathfrak{p} = [\mathfrak{u}, \mathfrak{u}, \mathfrak{d}]_p \oplus \mathcal{L}_H$ is the
:refterm[proton]{#meqou-standard-model:categorical-proton} (color-linked quark triple), $\mathfrak{n} = [\mathfrak{u}, \mathfrak{d}, \mathfrak{d}]_p \oplus \mathcal{L}_H$ is the :refterm[neutron]{#meqou-standard-model:categorical-neutron}, $e^-$ is the :refterm[electron]{#meqou-standard-model:electron-knot}, the closure of the word $\sigma_0\sigma_1\sigma_0 \in B_3$ (the positive Hopf link $T(2,2)$; the trefoil $T_{2,3}$ is the single-component alternative model), and $\oplus$ denotes Hopf linking.
Here $Z$ is the atomic number (proton count) and $N$ is the
neutron count, with $A = Z + N$ the mass number.
Throughout, fraktur letters name particles ($\mathfrak{p}$ the
proton, $\mathfrak{n}$ the neutron, with $\mathfrak{u}, \mathfrak{d}$
their quark constituents).

**Mass formula.**

$$
  \mathfrak{m}(Z, N) = 
  Z \cdot m_{\mathfrak{p}}
  +  N \cdot m_{\mathfrak{n}}
  -  (Z + N) \cdot (B/A)
  +  Z \cdot m_e
$$

where $m_{\mathfrak{p}} = \mathcal{S}_{\mathfrak{u}\mathfrak{u}} + 2\mathcal{S}_{\mathfrak{u}\mathfrak{d}}$
and $m_{\mathfrak{n}} = 2\mathcal{S}_{\mathfrak{u}\mathfrak{d}} + \mathcal{S}_{\mathfrak{d}\mathfrak{d}}$ are
the nucleon masses from the pair Skein formula
([pair Skein mass formula](#meqou-standard-model:lem:pair-skein-mass-formula)), $B/A$ is the
binding energy per nucleon from the Skein polynomial of the
multi-nucleon Hopf link (AME2020 \cite{ame2020} values used here), and
$m_e \approx 0.511$ MeV is the electron mass.

All individual knot types satisfy the embeddability closure
([embeddability closure](#meqou-geometry-and-mass:thm:embeddability-closure)): every
constituent has Seifert genus $\leq 4$, and it descends to the
base manifold if the genus-$4$ spectral filter holds
([spectral filter](#meqou-geometry-and-mass:rem:embeddability-closure-spectral-filter)).  The generation completeness theorem
([generation completeness](#meqou-geometry-and-mass:thm:generation-completeness)) guarantees
that every knot with genus $\leq 4$ is reachable from the seven
torus generators via Skein crossing changes, so the particle
spectrum tabulated below is complete over embeddable knots.

**Transfer matrix computation.**

The binding energy $B/A$ and the nuclear Skein polynomial
$P_{\mathcal{N}}(q)$ are computed via transfer matrices
([transfer matrix operator](#meqou-standard-model:def:transfer-matrix-operator)).
Each nucleon pair $(i, j)$ contributes a $2 \times 2$ transfer
matrix $T_{ij}(q)$ with :refterm[crossing coefficients]{#meqou-standard-model:chebyshev-torus-coefficients} determined by the
pair type ($\mathfrak{p}$-$\mathfrak{p}$,
$\mathfrak{n}$-$\mathfrak{n}$, or mixed).  The nuclear Skein
polynomial in factored form
([Skein polynomial](#meqou-standard-model:prop:skein-polynomial-transfer-matrix)) is:

$$
  P_{\mathcal{N}}(q)
  = 
  \prod_{i=0}^{A-2} \hat{V}_i(q)
$$

computed by exactly $\binom{A}{2}$ transfer matrix multiplications
(one per nucleon pair), with Laurent numerator of span $\leq (A-1)(A+3)$ over the denominator $(q^2+1)^{A-1}$.
The factored form is never expanded — each factor $\hat{V}_i(q)$ is
a rational function of $q$ obtained from a chain of
$2 \times 2$ matrix products.  The step count ranges from trivial
(${}^{1}\mathrm{H}$: $0$ steps) to cheap at the heavy end:
${}^{56}\mathrm{Fe}$ takes $1540$ steps (numerator span $\leq 3245$) and
${}^{238}\mathrm{U}$ takes $28203$ steps (numerator span $\leq 57117$) —
all evaluated in milliseconds.

**Electron shell structure.**

The orbital shells in the table arise from the eigenvalues of the
photon-electron transfer matrix $T_{\gamma e}(q)$
([shell structure eigenvalues](#meqou-empirics:prop:shell-structure-eigenvalues)).
At the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$, the dominant eigenvalue
$\lambda_+ = 1.1073$ governs shell energy scaling via the
Chebyshev recurrence
$\hat{V}(n+1, q) = (q - q^{-1}) \hat{V}(n, q) + \hat{V}(n-1, q)$,
giving the geometric ladder $\mathfrak{E}_{\mathrm{bind}} \propto \lambda_+^{-n}$, which is not the Rydberg ladder $1/n^2$.  Sub-shell
structure ($s, p, d, f$ with capacities $2, 6, 10, 14$) is formulated on the single-component $T_{2,3}$ normal-bundle model; on the primary two-component $T(2,2)$ closure of the stabilised electron braids $e_n \in B_{n+2}$
([shell--writhe correspondence](#meqou-empirics:prop:hydrogen-shell-writhe)), the orbital multiplicity $n^2$ follows from [the two-component Seifert surfaces](#meqou-standard-model:thm:two-component-seifert-orbital-and-spin-stats), and the $1/n^2$ energies are not derived.

**:refterm[Beta decay]{#meqou-standard-model:beta-decay-skein} universality.**

Beta transitions between table entries are governed by a single
universal matrix $\Delta_\beta(q)$
([beta decay matrix](#meqou-standard-model:prop:beta-decay-transfer-matrix)):
the same $2 \times 2$ perturbation for every :refterm[nucleus]{#meqou-standard-model:stable-nucleus}, regardless
of partner nucleon type.  The $Q$-value of any decay
is the difference of parent and daughter Skein polynomials,
concentrated at the converting nucleon's generators.

**Neutron excess $N > Z$ for heavy elements.**
In the QOU framework, proton--proton Hopf crossings carry a
repulsive Skein phase (electromagnetic charge), while
proton--neutron and neutron--neutron crossings are purely attractive
(strong force only), so heavy nuclei must acquire extra neutrons to
stay bound.  The neutron count $N$ therefore exceeds $Z$ for all
elements beyond calcium: the repulsive crossing penalty grows as
$\sim Z^2$, requiring additional neutrons to stabilize the
multi-nucleon link.  Elements marked $\diamond$ have a proton
stability pair; those marked $\star$ have a neutron stability pair.
At these values the Skein polynomial has closed-shell structure
with anomalously high $B/A$.

**Stability pairs**: $2, 8, 20, 28, 50, 82$ (protons);
$2, 8, 20, 28, 50, 82, 126$ (neutrons).

**Input parameters** (legacy atlas evaluation):
The monograph's primary :refterm[aether]{#aether} anchor is the proton-pinned $q_0 = 1.109978582751381\ldots$ (from $m_{\mathfrak{p}}/m_e$); the legacy element rows below were evaluated at the muon-pinned $q_0^{(\mu)} = 1.109978595642739\ldots$ (16 dps) and inject empirical CODATA \cite{codata2022} nucleon masses and AME2020 $B/A$ values into the constituent-sum mass formula above:
$\hbar_q = 1 - q_0^{-1} \approx 0.09908$,
$\mathfrak{E}_{\times} = \tfrac{1}{2}(q_0 - q_0^{-1}) \approx 0.10453$,
$m_{\mathfrak{p}} \approx {{ folio-assistant-sci.library.codata-2022.proton-mass-energy-equivalent-in-mev | precision: 6 }}\;\text{MeV}$,
$m_{\mathfrak{n}} \approx {{ qou.computations.codata-masses.data.m_n_MeV | precision: 6 }}\;\text{MeV}$,
$m_e \approx 0.51100$ MeV.

**Fundamental constants from $q_0$ (approximate).**

| Symbol | Formula | Value |
|--------|---------|:-----:|
| $\hbar_q$ | $1 - q_0^{-1}$ | $\approx 0.09908$ |
| $\mathfrak{E}_{\times}$ | $\tfrac{1}{2}(q_0 - q_0^{-1})$ | $\approx 0.10453$ |
| $s$ | $\check{q}_0 - \check{q}_0^{-1}$ ($\check{q}_0^2 = q_0$) | $\approx 0.10439$ |
| $[2]_{q_0}$ | $q_0 + q_0^{-1}$ | $\approx 2.01090$ |

**Knot-particle identification.** The torus-family constituents are
classified by the :refterm[fermion--boson decomposition]{#meqou-foundations:fermion-boson-decomposition}
([fermions are knots, bosons are antiparallel links](#meqou-standard-model:rem:fermion-boson-weight); component count: [knot or two-component link](#meqou-standard-model:prop:fermion-boson-knot-link)).
Proton and neutron quarks are Borromean-linked unknot strands
([Borromean baryon](#meqou-standard-model:def:borromean-baryon)), and nuclear binding comes from Hopf link
crossings. The electron is the three-strand word $\sigma_0\sigma_1\sigma_0 \in B_3$, whose closure is the positive Hopf
link $T(2,2)$; that decomposition covers the two-strand $T(2,n)$ family only, so it does not decide the
electron's statistics, which remain open. The trefoil $T_{2,3}$ is the single-component alternative model of the electron.  The full building-block catalogue with Jones polynomials
and volumes is in
([building-block knots](#meqou-empirics:rem:building-block-knots)).

**Column key.** $N_{\mathrm{pred}}$ = predicted $N$ from beta-stability formula
([beta-stability](#meqou-standard-model:prop:beta-stability)),
$\Delta$ = $|N - N_{\mathrm{pred}}|$,
$k_\alpha$ = closed $\alpha$ sub-links ($= \min(\lfloor Z/2 \rfloor, \lfloor N/2 \rfloor)$),
$M_q$ = QOU predicted mass, $M_o$ = observed mass.
$\diamond$ = proton stability pair, $\star$ = neutron stability pair.
All masses in MeV/$c^2$.  $M_q$ computed at
$q = q_0$; $M_o$ from AME2020 nuclear
masses plus $Z \cdot m_e$.  $B/A$ (MeV) from AME2020.
The most stable (longest-lived) isotope is listed for each element.

**Knot exhaustiveness.**
Detection is complete: every irreducible summand is labeled by a
knot via Alexander surjectivity and Markov non-degeneracy
([knot exhaustiveness](#meqou-foundations:rem:knot-exhaustiveness)).  Generation is
complete: every knot with genus $\leq 4$ is reachable
([generation completeness](#meqou-geometry-and-mass:thm:generation-completeness)).
Faithfulness (whether distinct knots always give distinct Jones
polynomials) remains an open question, but QOU uses Jones only
for detection, not classification.
