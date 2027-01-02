*This is an argument about the method, not a proof.* The three-parameter count is read off from
[Three calibration parameters from Wedderburn-Artin decomposition of $H_3(q)$](#meqou-foundations:prop:hecke-three-strand-wedderburn):
on-shell + gauge-invariance restricts the categorical action to a
3-dimensional real parameter family. The choice of which three
external measurements pin the three parameters is conventional but
constrained by:

1. **Dimensional analysis.** The modulus $q_0$ is fixed canonically by
   the dimensionless ratio $m_{\mathfrak{p}}/m_e$ (the most precise proxy for $\mathrm{Cal}_q$,
   $P_{\mathrm{skew}}^{\beta}$); two dimensional proxies ($m_e$, $m_\pi$) pin the
   leptonic mass scale and the meson scale. The candidate hadronic energy scale
   $\mathfrak{E}_0$ (backup to the Convention U-1 class unit $m_e/f$; see [energy scale $E_0$ and the Planck time](../nuclear-interactions/energy-scale-planck.md))
   is formed from $m_e$ and $q_0$ with no fourth empirical input; $\mathfrak{Q}_\beta$
   is a calibration cross-check ([calibration inputs](#rem:calibration-inputs)); neither is an independent input.

2. **Precision.** $m_e$ has CODATA \cite{codata2022} precision $3.1 \times 10^{-10}$;
   $m_{\mathfrak{p}}/m_e$ has $1.7 \times 10^{-11}$; $m_\pi$
   has PDG \cite{pdg2024} precision $\sim 2 \times 10^{-6}$. Each is among the
   most precisely measured quantities in its sector. The muon ratio
   $m_\mu/m_e$, known to $2.2 \times 10^{-8}$, is an alternative pin
   for $q_0$, which is [on hold](#def:three-calibration-discipline).

3. **Naturality.** The electron is the simplest charged lepton; the
   relation between $m_{\mathfrak{p}}/m_e$ and $q_0$ has $\mathrm{Vol}(4_1)$, the
   smallest volume of a hyperbolic link complement in $S^3$ \cite{cao-meyerhoff2001,kegel2024}, as its volume; the free-neutron decay is the
   simplest hadronic decay (one crossing change, no nuclear
   environment).

The categorical mass identity
[Categorical mass as Markov trace](#meqou-geometry-and-mass:prop:categorical-mass-markov)
gives every mass as $\mathfrak{m}(\varrho) = \mathrm{tr}_M(\rho(\beta))$
with $\rho(\beta) \in H_n(R, q_0)$; multiplying its absolute value by
$m_e$ converts to MeV. For Q-values, the brane-tower correction in the hadronic
sector is captured by the dimensionless factor
$\hat{\mathcal{O}}(q_0)$, with $E_0 = \mathfrak{Q}_\beta(n)/|\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})|$
providing the symbolic-to-numeric bridge for the hadronic energy
scale.

The forbidden-substitution clauses are not mathematically
necessary; they are methodological conditions under
which the paper's "three-parameter" count holds without circularity.
