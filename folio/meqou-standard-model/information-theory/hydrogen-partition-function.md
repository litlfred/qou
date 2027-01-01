**Setup.** Consider a monatomic hydrogen gas comprising $N$ atoms of $\mathcal{A}(1,0)$ at :refterm[quantum temperature]{#meqou-geometry-and-mass:quantum-temperature} $T_q = \hbar_q$ in a region $U$ with :refterm[quantum volume]{#meqou-geometry-and-mass:quantum-volume} $V_q$. Each hydrogen atom combines a :refterm[proton]{#categorical-proton} (Borromean link $\mathcal{B}_3$) and an :refterm[electron]{#electron-knot} (the word $\sigma_0\sigma_1\sigma_0 \in B_3$, whose closure is the Hopf link $T(2,2)$; in the backup reading, the trefoil $T_{2,3}$). We treat the atom as a single composite link $K_H = \mathcal{A}(1,0)$. This gives the simplest non-trivial gas.

**Single-atom partition function.** The atom $K_H$ sits in an $S^3$ fibre. Its internal degrees of freedom dictate the partition function:

1. **Translational**: the :refterm[brane]{#meqou-annexes:brane} point $p \in U$ where the atom sits, yielding a factor of $|U|$.
2. **Rotational**: the $\mathrm{SU}_q(2)$ orientation of the Borromean link within the fibre. The $q$-angular momentum eigenvalues are $J_q^2 = [j]_q [j+1]_q$. The rotational partition function is
$$
  z_q^{(\mathrm{rot})} = \sum_{j=0}^{j_{\max}} [2j+1]_q e^{-\beta_q \, [j]_q [j+1]_q \, \hbar_q}.
$$
3. **Vibrational**: the writhe of the braid closure governing $q$-momentum $p_q(\beta)$. The amphichiral Borromean link has writhe $w(\mathcal{B}_3) = 0$. The electron word has writhe $3$, so the two together have writhe $0 + 3 = 3$. The Hopf link that joins electron and proton in the atom adds $\pm 2$, so the total writhe of $K_H$ is odd and hence not zero.
4. **Internal (action)**: the :refterm[categorical action]{#meqou-foundations:categorical-action} $\mathfrak{S}_q(K_H) = \mathrm{tr}_\tau(\rho(\beta_H))$. Its role here is the Boltzmann weight of the internal state; its relation to the framing-corrected mass of [mass identity](#meqou-geometry-and-mass:def:mass-identity) is not used.

The single-atom partition function evaluates to:
$$
  z_q = |U| \cdot e^{-\beta_q \, \mathfrak{S}_q(K_H)} \cdot z_q^{(\mathrm{rot})} \cdot z_q^{(\mathrm{vib})},
$$
where the vibrational factor $z_q^{(\mathrm{vib})}$ is not computed here.

**$N$-atom gas.** The [quantum ideal gas law](#prop:quantum-ideal-gas-law) is stated for $N$ non-interacting nontrivial knots; applied to the composite link $K_H$, beyond that hypothesis, it gives $P_q V_q = N \hbar_q$, with $T_q = \hbar_q$. The conjectured anomaly-corrected form would read
$$
  P_q \, V_q = N \, \hbar_q \left( 1 + \frac{\hbar_q^2}{[2]_q} \,\mathfrak{S}^{\mathrm{ex}}_q(K_H) \right),
$$
where $\mathfrak{S}^{\mathrm{ex}}_q(K_H) = \mathfrak{S}_q(K_H) - \mathfrak{S}_q(\unknot) = \mathrm{tr}_\tau(\rho(\beta_H)) - 1$ is the excess action over the vacuum loop. A single species has one fixed action, so its thermal expectation is this value. This form is not derived, and by [the site-count power law](#prop:site-count-power-law) no count of sites gives a constant correction that is not an integer. The partition function above is volume-independent apart from the site factor $|U|$, so if the law is extended to $K_H$ the correction for this gas is zero and $P_q V_q = N \hbar_q$; this extension is not proved. The excess action fixes only the zero point of the proposed correction: it vanishes on the vacuum loop $\unknot$, which carries no pressure because it is not counted in $N$.

**Simplicity of hydrogen.** Among all atoms $\mathcal{A}(Z, N)$:
- Hydrogen has the simplest link: one Borromean link $\mathcal{B}_3$ ($6$ crossings) and one electron word of $3$ crossings (in either reading).
- The amphichiral Borromean link has $w = 0$.
- The proton mass dominates the atomic mass. This dominance is not read off the volume term: $\mathrm{Vol}(\mathcal{B}_3)/\hbar_q^2$ alone does not give the proton-to-electron mass ratio. The electron's closure is a torus link (the Hopf link $T(2,2)$, or the trefoil $T_{2,3}$ in the backup reading), so its volume is $0$ and the volume term $\mathrm{Vol}/\hbar_q^2$ assigns it zero mass. Its mass is not produced by the volume term.

**Heat capacity.** Treat $\beta_q$ as a free parameter here; the setup's $T_q = \hbar_q$ is one value of it. Since $z_{\mathrm{vib}}$ is not computed, take the rotational part only: $C_V^{\mathrm{rot}} = N \beta_q^2 \, \partial^2 \ln z_{\mathrm{rot}} / \partial \beta_q^2$, which is $\beta_q^2$ times the variance of the energy and so is non-negative. At low temperature only the $j = 0$ level is populated and $C_V^{\mathrm{rot}} \to 0$. For $j_{\max} \geq 1$, as $\beta_q \to 0$ the energy variance tends to a positive constant, because the sum stops at $j_{\max}$, so the factor $\beta_q^2$ sends $C_V^{\mathrm{rot}} \to 0$ there too. Between the two limits $C_V^{\mathrm{rot}}$ is positive; the natural temperature scale is the gap to the first excited level, $[1]_q [2]_q \, \hbar_q$, but the location of the maximum is not computed here. A classical equipartition plateau would need the limit $j_{\max} \to \infty$, which is not taken here.
