*The ground-state :refterm[electron]{#electron-knot} configuration of atom $(Z, N)$ is the assignment of $Z$ electron trefoils to bonding sites that minimises the total $\Phi_1$ of the :refterm[atomic braid]{#atomic-braid}. The LP dual of the electron assignment problem is:*

$$
  \max_{y} \; Z \cdot y_0
  \quad\text{s.t.}\quad
  y_0 + \sum_{n} G_{n,s} \, y_{n,s} \leq \Phi_1^{(s)}
  \;\;\forall\, \text{sites } s
$$

*where $\Phi_1^{(s)}$ is the $\Phi_1$ contribution of placing an electron at site $s$, and $G_{n,s}$ encodes the Gram-matrix penalty for electron-electron repulsion at shell $n$. When the primal has an optimum $x^*$, there is a dual optimum $y^*$ with no duality gap, $\sum_s \Phi_1^{(s)} x^*_s = Z\, y_0^*$, and by complementary slackness the minimiser fills sites up to the level of the dual optimum: an occupied site has penalised cost $y_0^* + \sum_n G_{n,s}\, y^*_{n,s}$ exactly equal to $\Phi_1^{(s)}$, and a site whose $\Phi_1^{(s)}$ lies strictly above its penalised level is empty.*
