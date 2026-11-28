A particle in this framework is a braid: a word in the crossings $\sigma_0, \sigma_1, \ldots$ of a few strands, read in the Hecke algebra $H_n(q)$. Its closure is a knot or link, and a number such as a mass ratio is computed from a trace of that word, evaluated at one value $q_0$ of the aether parameter. The table lists the formulas a physicist meets first, each with a link to where it is defined or proved.

| Quantity | Formula | Where |
|---|---|---|
| Deformed derivative | $d_q = q^{-1} d + (1 - q^{-1})\,\pi_V \circ d$ | [aether parameter](#def:aether-parameter) |
| Distance from the classical limit | $\hbar_q = 1 - q^{-1}$ | [Heisenberg commutator](#prop:heisenberg-commutator) |
| Crossing rule (Hecke relation) | $\sigma_i^2 = h\,\sigma_i + 1,\quad h = q - q^{-1}$ | [Hecke algebra from braiding](#rem:hecke-algebra-from-braiding) |
| Trace of a closed braid | $J_K(q) = \mathrm{tr}_M(\beta_K),\quad z = q^3/(q^2+1)$ | [Markov trace](#thm:jones-markov-trace) |
| Trace split into blocks | $\mathrm{tr}_M = \sum_\lambda y_\lambda\,\chi_\lambda$ | [Wedderburn decomposition](#prop:wedderburn-as-noncomm-fourier) |
| Photon | $\gamma = \mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1}$ | [photon](#def:photon) |
| Electron | $e^- = \sigma_0\sigma_1\sigma_0$ | [electron knot](#def:electron-knot) |
| Borromean core of the nucleon | $V^3 = (\sigma_0\sigma_1^{-1})^3,\quad \mathrm{tr}_M(V^3) = \dfrac{4 + h^2 - 3h^4 - h^6}{h^2 + 4}$ | [Borromean baryon](#def:borromean-baryon) |
| Muon relation (a calibration, not a derivation) | $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$ | [which pin the numbers use](#rem:epistemic-status-of-calibrations) |

**Notation.**
- $d$ is the ordinary exterior derivative and $\pi_V$ its projection onto the internal time-flow; at $q = 1$, $d_q = d$.
- $\sigma_i$ is the crossing of strands $i$ and $i+1$, and $\sigma_i^{-1}$ the opposite crossing; $h = q - q^{-1}$.
- $\mathrm{tr}_M$ is the Markov trace, $z$ its value on one crossing, $\beta_K$ a braid whose closure is the knot $K$, and $J_K$ its Jones polynomial.
- $\lambda$ runs over partitions of the number of strands, $\chi_\lambda$ is the character of the matching block of $H_n(q)$, and $y_\lambda$ its weight.
- $\varphi_0, \varphi_1, \varphi_{01}$ are the photon's coefficients.
- $\mathrm{Vol}(4_1)$ is the hyperbolic volume of the figure-eight knot complement, and $m_\mu, m_e$ are the muon and electron masses.

The three inputs taken from measurement, and how every other quantity is scored against experiment, are set out in [Accuracy and derivation status](#sec:introduction-mathematics-measurement). What follows describes the knot dictionary and the hadron and Standard Model results.
