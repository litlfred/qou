*Let $q > 1$ be the :refterm[aether deformation parameter]{#aether-parameter} and $\hbar_q = (q-1)/q$. Consider six quarks (two baryon-number units) with flavor content $(\mathfrak{u}, \mathfrak{d}, \mathfrak{s})^{\otimes 2}$. These six quarks can assemble in two topologically distinct configurations:*

*1. Borromean phase ($\mathcal{P}_B$): Two Borromean baryons $\mathcal{B}_3 \cdot \mathcal{B}_3$. Each baryon possesses Borromean volume $V_B = 7.32772$ and features inter-baryon Hopf binding.*
*2. Diquark phase ($\mathcal{P}_D$): Three Hopf diquark pairs ([Hopf diquark](#def:hopf-diquark)) $D_{[\mathfrak{u}\mathfrak{d}]} \cdot D_{[\mathfrak{d}\mathfrak{s}]} \cdot D_{[\mathfrak{s}\mathfrak{u}]}$. Each pair is bound by $\mathcal{L}_H$.*

*Explicitly:*

*1. Mass comparison.*
*The Borromean phase yields mass*
$$
  M_B
  = 
  2 \cdot \frac{V_B}{\hbar_q^2}
  = 
  \frac{2 \times 7.32772}{((q-1)/q)^2}
  = 
  \frac{14.6554 q^2}{(q-1)^2}.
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
*Since $\mathrm{Vol}(\mathcal{L}_H) = 0$, the diquark mass derives purely from crossing energy rather than hyperbolic volume. For $1 < q < q_1$, where $q_1 \approx 16.54$ is the unique root in $(1, \infty)$ of $(q^2+1)(q-1)^2 = 14.6554\,q^3$, one has $M_D < M_B$; the inequality reverses for $q > q_1$.*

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
  \frac{7.32772 q^2}{(q-1)^2}.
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

**Derivation within the model.** The three parts follow from formulas that the model takes as given rather than derives: the assignment of the [vacuum volume scale](#def:vacuum-volume-scale) $V/\hbar_q^2$ as the energy of a Borromean baryon, the crossing-energy assignment $\tfrac{1}{3}(q + q^{-1})$ per Hopf pair, and the Fermi-gas form of the compression energy. 

Part (1): with energy $V/\hbar_q^2$ per baryon and $V_B = 7.32772$, two Borromean baryons give $M_B = 2V_B/\hbar_q^2 = 14.6554\,q^2/(q-1)^2$. Each of the three Hopf pairs has $\mathrm{Vol}(\mathcal{L}_H) = 0$ and contributes only its crossing energy $\tfrac{1}{3}(q + q^{-1})$, so $M_D = q + q^{-1}$. The inequality $M_D < M_B$ is equivalent to $(q^2+1)(q-1)^2 < 14.6554\,q^3$. The difference $g(q) = (q^2+1)(q-1)^2 - 14.6554\,q^3$ is negative at $q = 1$ and as $q \to 1^{+}$, positive for large $q$, and $g(q)/q^2 = (q + q^{-1})(q - 2 + q^{-1}) - 14.6554\,q$ has a single sign change on $(1, \infty)$, at $q_1 \approx 16.54$.

Part (2): per baryon number, the Borromean binding is the volume term $V_B/\hbar_q^2$ of one baryon, and the diquark binding is that of three Hopf links shared between two baryon-number units, $\tfrac{3}{2}(q + q^{-1})$. Both sides of the crossover inequality are continuous on $q > 1$; as $q \to 1^{+}$ the right side diverges while the left tends to $3$, and as $q \to \infty$ the left side diverges while the right tends to $V_B$. Hence the crossover set is non-empty, and it begins at the root of $\tfrac{3}{2}(q + q^{-1}) = V_B\,q^2/(q-1)^2$, approximately $q = 6.63$.

Part (3): the compression energy is the Fermi-gas kinetic energy with $\hbar_q$ in place of $\hbar$. The Borromean volume $V_B$ enters the mass in its denominator, while the diquark phase carries zero volume, so its kinetic energy is independent of $V_B$. The critical density is defined by the displayed equality.
