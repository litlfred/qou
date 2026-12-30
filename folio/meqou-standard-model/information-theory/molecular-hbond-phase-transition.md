One anchors the critical temperatures using the $S^3$-boundary action $\mathfrak{S}_q^{(\partial)}$. For a molecular liquid, this boundary action has a braid realization: it represents the hydrogen-bond network cohesion. This cohesion is gated by the discrete $\mathrm{sp}^3 \leftrightarrow \mathrm{pure}\text{-}p$ flip dictating the bond angle.

**The hydrogen bond as an $h^2$-suppressed crossing.** 
A covalent $X$–$H$ bond constitutes a $\sigma$-crossing (the shared trefoil). A hydrogen bond $X\!-\!H\cdots Y$ acts as the weak inter-molecular crossing between the donor $\sigma$ and the acceptor lone pair. It sits suppressed by the square of the :refterm[aether]{#meqou-annexes:aether} $q$-deformation parameter $h = q_0 - q_0^{-1}$:
$$
  E_{\mathrm{HB}} = h^2 E_{\mathrm{cov}}, \qquad h^2 \approx {{ qou.computations.hbond-categorical-action.data.h_squared_hbond_ratio | precision: 4 }}.
$$
The aether $q_0$ governs this $h^2$ suppression. It matches the measured hydrogen-bond to covalent energy ratio ($\approx 0.044$). The boundary action equals the sum over the molecule's net hydrogen bonds:
$$
  \mathfrak{S}_q^{(\partial)} = n_{\mathrm{HB}} h^2 E_{\mathrm{cov}},
$$
where $n_{\mathrm{HB}}$ denotes the net hydrogen-bond count derived from the braid lone-pair structure.

**The $\mathrm{sp}^3$ gate.** 
A directional hydrogen bond requires a directional ($\mathrm{sp}^3$) acceptor lone pair. Consequently, $\mathfrak{S}_q^{(\partial)}$ is gated by the same discrete $\mathrm{sp}^3 \leftrightarrow \mathrm{pure}\text{-}p$ flip that establishes the bond-angle base (penetration gap $\Delta(n)\propto(n-1)$, flipping at $n=2\to 3$). Period-2 atoms remain $\mathrm{sp}^3$ and form hydrogen bonds. Period-3+ atoms are pure $p$ and do not. The mechanism that opens the H–O–H angle also raises the boiling point of water.

**Boiling and freezing.** 
The boiling temperature is $T_q^{(g\to l)} = \mathfrak{S}_q^{(\partial)}/[2]_q$. The entropy of vaporisation is the pure $q$-number $[2]_q = q+q^{-1}$. The latent heat $L = \mathfrak{S}_q^{(\partial)}$ follows with zero free parameters:

| | $n_{\mathrm{HB}}$ | $\mathrm{sp}^3$? | $L^{\mathrm{pred}}$ (kJ/mol) | $L^{\mathrm{obs}}$ | tier |
|---|---|---|---|---|---|
| $\mathrm{H_2O}$ | $2$ | yes | ${{ qou.computations.hbond-categorical-action.data.H2O_L_pred_kJmol | precision: 1 }}\;\text{kJ/mol}$ | $40.7$ | near-match (${{ qou.computations.hbond-categorical-action.data.H2O_err_pct | precision: 1 }}\;\text{\%}$) |
| $\mathrm{HF}$ | $1$ | yes | $24.7$ | $25.2$ | near-match ($1.9\%$) |
| $\mathrm{H_2S}$ | $-$ | no ($\mathrm{pure}\text{-}p$) | $0$ (H-bond off) | $18.7$ | dispersion |

The predicted water latent heat falls within $\approx 1\%$ of the measured value. Deploying the bridge relation $k_B T_{\mathrm{phys}} = \hbar_q$, one recovers $T_{\mathrm{boil}}(\mathrm{H_2O}) \approx 369\ \mathrm{K}$ (observed $373\ \mathrm{K}$). The freezing point follows from $T_q^{(l\to s)} = \mathfrak{S}_q^{(\partial)}/([2]_q[n_K]_q)$, giving the ratio $T_{\mathrm{melt}}/T_{\mathrm{boil}} = 1/[n_K]_q$.

*Observation structure.* One derives the $h^2$ suppression and the $\mathrm{sp}^3$ gate from the aether and the bond-angle flip. One takes $E_{\mathrm{cov}}$ and $L^{\mathrm{obs}}$ from experiment. The dispersion latent heat of the non-hydrogen-bonding hydrides belongs to the Hopf channel, the symmetric $e_+$ carrier. Van der Waals interactions correspond to the discarded bar-odd residual $\sinh(2\lambda)(e_+-e_-)$ of that channel, which requires a separate mechanism.
