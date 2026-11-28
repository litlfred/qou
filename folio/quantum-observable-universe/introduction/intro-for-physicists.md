Each particle in this framework is a braid word: a word in the crossings $\sigma_0, \sigma_1, \ldots$ of a few strands, read in the Hecke algebra $H_n(q)$. Its closure is a knot or link, and a number such as a mass ratio is computed from a trace of that word, evaluated at one value $q_0$ of the aether parameter. The table lists the formulas a physicist meets first, each with a link to where it is defined or proved.

| Quantity | Formula | Where |
|---|---|---|
| Deformed derivative | $d_q = q^{-1} d + (1 - q^{-1})\,\pi_V \circ d$ | [aether parameter](#def:aether-parameter) |
| Distance from the classical limit | $\hbar_q = 1 - q^{-1} \in \mathrm{End}(\mathbf{1})$ | [Heisenberg commutator](#prop:heisenberg-commutator) |
| Crossing rule (Hecke relation) | $\sigma_i^2 = h\,\sigma_i + 1,\quad h = q - q^{-1}$ | [Hecke algebra from braiding](#rem:hecke-algebra-from-braiding) |
| Trace of a braid word | $\mathrm{tr}_M(\beta),\quad z = q^3/(q^2+1)$; up to a writhe normalisation it is the Jones polynomial of the closure | [Markov trace](#thm:jones-markov-trace) |
| Trace split into blocks | $\mathrm{tr}_M = \sum_\lambda y_\lambda\,\chi_\lambda$ | [Wedderburn decomposition](#prop:wedderburn-as-noncomm-fourier) |
| Photon | $\gamma = \mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1} \in H_3(R, q)$ | [photon](#def:photon) |
| Electron | $e^- = \sigma_0\sigma_1\sigma_0 \in B_3$ | [electron knot](#def:electron-knot) |
| Borromean core of the nucleon | $V^3 = (\sigma_0\sigma_1^{-1})^3,\quad \mathrm{tr}_M(V^3) = \dfrac{4 + h^2 - 3h^4 - h^6}{h^2 + 4}$ | [Borromean baryon](#def:borromean-baryon) |
| Proton pin (the calibration that fixes $q_0$) | $m_{\mathfrak{p}}/m_e = 2\,\mathrm{Vol}(4_1)\,F_{\mathrm{Bor}}(q)/\hbar_q^2 - 12$ | [the proton pin](#sec:introduction-aether-parameter); [Borromean observable](#def:f-bor-borromean-observable) |
| Former muon relation (kept as a calibration, not derived; comparison only) | $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$ | [which pin the numbers use](#rem:epistemic-status-of-calibrations) |

**Notation.**
- $d$ is the ordinary exterior derivative and $\pi_V$ its projection onto the internal time-flow; $d_q$ is a first-order operator on the non-commutative de Rham complex, and at $q = 1$, $d_q = d$. The aether parameter is a scalar $q \in \mathrm{End}(\mathbf{1})$ ([aether parameter](#def:aether-parameter)), and so is $\hbar_q$ ([quantum Planck constant](#def:quantum-planck-constant)).
- $\sigma_i$ is the crossing of strands $i$ and $i+1$, and $\sigma_i^{-1}$ the opposite crossing. They generate the braid group $B_n$ ([braid group](#def:braid-group)), and their images generate the Hecke algebra $H_n(R, q)$ over a commutative ring $R$, written $H_n(q)$ for short ([Hecke algebra from braiding](#rem:hecke-algebra-from-braiding)); $h = q - q^{-1}$.
- $\mathrm{tr}_M$ is the Markov trace, a linear functional on $H_n(q)$ with $\mathrm{tr}_M(\mathbf{1}) = 1$; $z$ is its value on one crossing, and $\beta$ is a braid word. The trace is not itself a link invariant: after a normalisation by the writhe of $\beta$ it gives the Jones polynomial of the closure of $\beta$ ([Markov trace](#thm:jones-markov-trace)).
- $\lambda$ runs over partitions of the number of strands, $\chi_\lambda$ is the character of the irreducible $H_n(q)$-module $S_\lambda$, and $y_\lambda$ is the scalar weight of that block in $\mathrm{tr}_M$ ([Markov trace](#thm:jones-markov-trace)).
- $\varphi_0, \varphi_1, \varphi_{01}$ are the photon's colour weights, $(\varphi_0, \varphi_1, \varphi_{01}) \in R^3$ ([photon](#def:photon)). The electron word lies in the braid group $B_3$, and its image in $H_3(q)$ is the longest basis element ([electron knot](#def:electron-knot)). The Borromean core $V^3$ is an element of $H_3(q)$ and $\mathrm{tr}_M(V^3)$ is a scalar.
- $\mathrm{Vol}(4_1)$ is the volume of the complete hyperbolic metric on the figure-eight knot complement $S^3 \setminus 4_1$, a real number ([hyperbolic volumes](#sec:hyperbolic-volumes-prose)); $m_\mu, m_e$ are the muon and electron masses, and $m_\mu/m_e$ is a dimensionless real number.
- $F_{\mathrm{Bor}}(q) = \lvert\mathrm{tr}_M(V^3)\rvert\,[3]_q!/q^3$ is the Borromean observable of the proton's braid word; the normaliser $[3]_q!/q^3$ is asserted, not derived ([Borromean observable](#def:f-bor-borromean-observable)).

The three inputs taken from measurement, and how every other quantity is scored against experiment, are set out in [Accuracy and derivation status](#sec:introduction-mathematics-measurement). What follows describes the knot dictionary and the hadron and Standard Model results.
