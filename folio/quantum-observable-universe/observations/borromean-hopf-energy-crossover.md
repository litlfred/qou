*Let $q > 1$ be the :refterm[aether parameter]{#aether-parameter} and $\hbar_q = (q-1)/q$. Consider six quarks (two baryon-number units) with flavor content $(\mathfrak{u}, \mathfrak{d}, \mathfrak{s})^{\otimes 2}$. These six quarks can assemble in two topologically distinct configurations:*

*1. Borromean phase ($\mathcal{P}_B$): Two Borromean baryons $\mathcal{B}_3 \cdot \mathcal{B}_3$. Each baryon carries a Borromean volume $V_B > 0$, kept as a free positive parameter here, and features inter-baryon Hopf binding.*
*2. Diquark phase ($\mathcal{P}_D$): Three Hopf diquark pairs ([Hopf diquark](#def:hopf-diquark)) $D_{[\mathfrak{u}\mathfrak{d}]} \cdot D_{[\mathfrak{d}\mathfrak{s}]} \cdot D_{[\mathfrak{s}\mathfrak{u}]}$. Each pair is bound by $\mathcal{L}_H$.*

*Explicitly:*

*1. Mass comparison.*
*The Borromean phase yields mass*
$$
  M_B
  = 
  2 \cdot \frac{V_B}{\hbar_q^2}
  = 
  \frac{2 V_B\, q^2}{(q-1)^2}.
$$
*The diquark phase acquires mass from :refterm[crossing energy]{#crossing-energy} alone, because the Hopf link volume is zero:*
$$
  M_D
  = 
  3 \cdot \tfrac{1}{3}(q + q^{-1})
  = 
  q + q^{-1}
  \quad \text{Skein units}.
$$
*Since $\mathrm{Vol}(\mathcal{L}_H) = 0$, the diquark mass derives purely from crossing energy rather than hyperbolic volume. Clearing the positive denominators $q(q-1)^2$, one has*
$$
  M_D < M_B
  \iff
  (q^2+1)(q-1)^2 < 2 V_B\, q^3 .
$$

*2. Binding energy comparison.*
*The binding energy per baryon number is:*
- *Borromean: $\mathfrak{E}_B = -V_B / \hbar_q^2$ (from Borromean volume).*
- *Diquark: $\mathfrak{E}_D = -\tfrac{3}{2}(q + q^{-1})$ (from three Hopf links shared between two baryon-number units; this uses the strong channel only, as the CFL condensate remains color-neutral).*

*The crossover occurs when $|\mathfrak{E}_D| > |\mathfrak{E}_B|$. At this point, the Hopf-link binding per baryon number exceeds the Borromean binding:*
$$
  \frac{3}{2}(q + q^{-1})
   > 
  \frac{V_B}{\hbar_q^2}
  = 
  \frac{V_B\, q^2}{(q-1)^2},
  \qquad\text{equivalently}\qquad
  2 V_B\, q^3 < 3(q^2+1)(q-1)^2 .
$$

*3. Compression energy.*
*At baryon density $\rho$, the compression energy (kinetic plus Pauli exclusion) per baryon scales as*
$$
  \mathfrak{E}_{\mathrm{comp}}(\rho)
   \sim 
  \frac{\hbar_q^2}{2\mathfrak{m}} \cdot (3\pi^2 \rho)^{2/3}.
$$
*This energy grows as $\rho^{2/3}$. The compression energy destabilizes the Borromean phase, as the volume-based mass rises under compression. The zero-volume, crossing-energy-based diquark phase remains unaffected.*

*The critical density $\rho_c$ satisfies*
$$
  \mathfrak{E}_{\mathrm{comp}}(\rho_c)
  = 
  \frac{V_B}{\hbar_q^2}
  - 
  \frac{3}{2}(q + q^{-1}).
$$
*At this density, the compression energy exactly closes the gap between the Borromean and Hopf binding energies.*

**Derivation within the model.** The three parts follow from formulas that the model takes as given rather than derives: the topological mass formula $\mathfrak{m} = V/\hbar_q^2$, the crossing-energy assignment $\tfrac{1}{3}(q + q^{-1})$ per Hopf pair, and the Fermi-gas form of the compression energy. 

Part (1): with $\mathfrak{m} = V/\hbar_q^2$, two Borromean baryons give $M_B = 2V_B/\hbar_q^2 = 2V_B\,q^2/(q-1)^2$. Each of the three Hopf pairs has $\mathrm{Vol}(\mathcal{L}_H) = 0$ and contributes only its crossing energy $\tfrac{1}{3}(q + q^{-1})$, so $M_D = q + q^{-1}$. Multiplying $M_D < M_B$ by $q(q-1)^2$, which is positive for $q > 1$, turns it into $(q^2+1)(q-1)^2 < 2V_B\,q^3$; multiplying by a positive quantity preserves the inequality in both directions, so the two are equivalent. The left side is a quartic and the right a cubic in $q$, so the diquark phase is lighter near $q = 1$ (where the left side vanishes) and heavier for large $q$.

Part (2): per baryon number, the Borromean binding is the volume term $V_B/\hbar_q^2$ of one baryon, and the diquark binding is that of three Hopf links shared between two baryon-number units, $\tfrac{3}{2}(q + q^{-1})$. Both binding energies are negative, since $V_B > 0$ and $q + q^{-1} > 0$, so $|\mathfrak{E}_D| > |\mathfrak{E}_B|$ means $\tfrac{3}{2}(q + q^{-1}) > V_B q^2/(q-1)^2$, and multiplying by $2q(q-1)^2 > 0$ gives the equivalent $2V_B\,q^3 < 3(q^2+1)(q-1)^2$. As $q \to 1^{+}$ the right side tends to $0$ and the inequality fails; as $q \to \infty$ the quartic dominates the cubic and it holds. So the crossover set is non-empty for every $V_B > 0$.

Part (3): the compression energy is the Fermi-gas kinetic energy with $\hbar_q$ in place of $\hbar$. The Borromean volume $V_B$ enters the mass in its denominator, while the diquark phase carries zero volume, so its kinetic energy is independent of $V_B$. The critical density is defined by the displayed equality.

**Illustration at the Borromean value.** For the hyperbolic volume of the Borromean rings, $V_B = 7.32772\ldots$, the mass inequality of part (1) holds exactly for $1 < q < q_1$ with $q_1 \approx 16.54$, and the binding crossover of part (2) begins near $q \approx 6.63$. These numbers illustrate the symbolic conditions and are not used above.
