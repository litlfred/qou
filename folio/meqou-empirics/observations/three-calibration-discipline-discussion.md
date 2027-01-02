These notes accompany [Three-calibration discipline ($m_e$, $m_p/m_e$, $m_\pi$) and the calibrated aether deformation parameter $q_0$](#meqou-standard-model:def:three-calibration-discipline): the cohomological alignment of the three inputs, how their proxies are read off, and what the discipline rules out.

**Cohomological alignment**

It is conjectured that these three degrees of freedom belong to the single first cohomology $H^1(\text{Bring}) = 2(W \otimes \mathrm{sgn})$ ([sign-twisted module](#meqou-standard-model:rem:equivariant-hodge-moduli-calibration-reading)), not to three distinct degrees $H^0/H^1/H^2$. On that reading the Hodge structure of shape $2(W \otimes \mathrm{sgn})$ has $2+1=3$ real degrees of freedom (the rank-2 $W$-plane's scale and modulus, plus one orthogonal class), matching the three calibrations ([Reading $\mathrm{Cal}_e$ and $\mathrm{Cal}_q$ as the scale and period of the Hodge data on $H^1(\mathrm{Bring})$](#meqou-standard-model:rem:calibration-cohomology-alignment)).

The three canonical inputs are weak-sector observables: a leptonic mass scale and two bar-parity channels $(m_e, P_{\mathrm{skew}}^{\beta}, P_{\mathrm{avg}}^{\pi})$. A reading pairs each input with the scale of one gauge force: $m_e$ with $\alpha_{\mathrm{EM}}$ sets the electromagnetic scale, $P_{\mathrm{skew}}^{\beta}$ carries the Fermi constant and so the weak scale, and the pion channel carries the strong scale through the pion decay constant $f_\pi$; lattice QCD fixes $\alpha_s$ through the light pseudoscalar decay constants $f_\pi$ and $f_K$ \cite{bruno2017-qcd-lambda3}; the pion mass alone cannot, since $m_\pi^2$ is proportional to the light-quark masses \cite{gellmannoakesrenner1968}. This pairing is a reading, not a derived result: the strong leg needs a derived $\Lambda_{\mathrm{QCD}}/f_\pi$, which the framework does not yet supply. They enter at successive orders $h^0, h^2, h^3$. They are read off their most precise proxies: the masses $m_e, m_\pi$ and the $Q$-value $\mathfrak{Q}_\beta = P_{\mathrm{skew}}^{\beta}$. The electron mass $m_e$ sets the unit. Since $q_0$ is dimensionless, it is pinned relative to that unit using the proton ratio $m_{\mathfrak{p}}/m_e$ through the [proton relation](#meqou-standard-model:def:three-calibration-discipline). Inverted for $q_0 \approx 1.10998$, this is the proxy for $\mathrm{Cal}_q$ ($P_{\mathrm{skew}}^{\beta}$). The figure-eight relation $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$ with $\hbar_q = 1 - q_0^{-1}$ is an alternative pin, which is on hold; the two pins differ by about $11.6$ ppb, and the proton ratio is measured far more precisely. The pion mass $m_\pi$ is the proxy for the orthogonal meson scale ($P_{\mathrm{avg}}^{\pi}$). The value $\mathfrak{Q}_\beta$ is a calibration cross-check ([calibration inputs](#meqou-standard-model:rem:calibration-inputs)).

**Discussion**

This proposition makes the calibration discipline precise.

1. **Three calibration inputs.** The QOU framework reads three experimental values ($m_e$, the proton ratio $m_{\mathfrak{p}}/m_e$, and $m_\pi$). It assigns them to three distinct (co)homological data of the aether. Every other physical prediction is the product of these three with a $\mathbb{Q}(q_0)$-valued algebraic expression.
2. **(Co)homological alignment.** The three calibrations correspond exactly to the three real degrees of freedom of the Bring Hodge structure $H^1 = 2(W \otimes \mathrm{sgn})$ ([calibration-cohomology-alignment](../../meqou-standard-model/mass-habiro-plancherel/calibration-cohomology-alignment.md)). The rank-2 $W$-Hodge plane carries a scale (pinned by $m_e$) and a modulus (pinned by $q_0$ via $m_{\mathfrak{p}}/m_e$). The meson sector contributes a third, orthogonal scale (pinned by $m_\pi$).
3. **Overdetermination.** The canonical $H^1$ modulus is pinned by the proton ratio $m_{\mathfrak{p}}/m_e$ through the [proton relation](#meqou-standard-model:def:three-calibration-discipline). The figure-eight volume relation gives an alternative pin, which is on hold:

   $$
     \frac{m_\mu}{m_e} \;=\; \frac{\mathrm{Vol}(4_1)}{\hbar_q^2},
     \qquad \hbar_q = 1 - q_0^{-1},
     \qquad \mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3) = 6\,\Lambda(\pi/3) \approx 2.0299.
   $$

   Inverted for $q_0$, $\mathrm{Cal}_e$ and $\mathrm{Cal}_q$ coordinatize the single modulus $q_0$ one-to-one. The modulus is overdetermined. It can also be fixed by $\alpha_{\mathrm{EM}}^{-1}$ or by tritium $t_{1/2}$, which agree on $q_0$ to within 0.3% ([aether-consistency window](#rem:aether-consistency-window)). All of these pins belong to the same overdetermined $H^1$ datum, so choosing the proton ratio does not introduce a new calibration.
4. **Consequence.** Any predicted mass, binding energy, or Q-value not of the form $m_e^a m_\pi^c \cdot \text{rational}(q_0)$ violates this discipline. It must either introduce a fourth calibration or report a $\tau$-image quantity from the Archimedean side.

**What the discipline rules out**

Every derivation in the paper is checked against this proposition, and every proof block against the $\mathbb{Q}(q_0)$-rationality clause, which forbids Archimedean-side derivation inputs on the algebraic side.

A fourth dimensional input is a hard failure. The three calibrations are categorical. They sit in distinct cohomological degrees and cannot be replaced without violating the (co)homological alignment.
