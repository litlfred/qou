*The ground-state :refterm[electron]{#electron-knot} configuration of atom $(Z, N)$ is the assignment of $Z$ electron trefoils to bonding sites that minimises the total $\Phi_1$ of the :refterm[atomic braid]{#atomic-braid}. The LP dual of the electron assignment problem is:*

$$
  \max_{y} \; Z \cdot y_0
  \quad\text{s.t.}\quad
  y_0 + \sum_{n} G_{n,s} \, y_{n,s} \leq \Phi_1^{(s)}
  \;\;\forall\, \text{sites } s
$$

*where $\Phi_1^{(s)}$ is the $\Phi_1$ contribution of placing an electron at site $s$, and $G_{n,s}$ encodes the Gram-matrix penalty for electron-electron repulsion at shell $n$. By complementary slackness the minimiser fills sites in order of penalised cost up to the level of the dual optimum $y_0^*$. Under two hypotheses on the ground state, that every inner shell $n < n_{\mathrm{val}}$ is full and that the ground state maximises the number of singly occupied valence sites, the minimiser has the aufbau and Hund form; both properties enter as hypotheses.*
