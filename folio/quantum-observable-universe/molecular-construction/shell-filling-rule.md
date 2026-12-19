*Model the :refterm[electron]{#electron-knot} assignment of atom $(Z, N)$ as the linear program over real occupations $x_s \ge 0$ of the bonding sites $s$ of the :refterm[atomic braid]{#atomic-braid}: minimise $\sum_s \Phi_1^{(s)} x_s$ subject to the count row $\sum_s x_s = Z$ and, for each shell $n$, the penalty row $\sum_s G_{n,s}\, x_s = 0$. This is the linear relaxation of placing $Z$ electron words $e^- = \sigma_0\sigma_1\sigma_0$ on sites; that the ground state is an optimum of this program is the modelling assumption, not part of the claim. Here $\Phi_1^{(s)}$ is the $\Phi_1$ contribution of placing an electron at site $s$, and $G_{n,s}$ encodes the Gram-matrix penalty for electron-electron repulsion at shell $n$. The LP dual is:*

$$
  \max_{y} \; Z \cdot y_0
  \quad\text{s.t.}\quad
  y_0 + \sum_{n} G_{n,s} \, y_{n} \leq \Phi_1^{(s)}
  \;\;\forall\, \text{sites } s ,
$$

*with one free multiplier $y_0$ for the count row and one free multiplier $y_n$ for each penalty row. When the primal has an optimum $x^*$, there is a dual optimum $y^*$ with no duality gap, $\sum_s \Phi_1^{(s)} x^*_s = Z\, y_0^*$, and by complementary slackness $x^*$ fills sites up to the level of $y^*$: an occupied site has penalised cost $y_0^* + \sum_n G_{n,s}\, y^*_{n}$ exactly equal to $\Phi_1^{(s)}$, and a site whose $\Phi_1^{(s)}$ lies strictly above its penalised level is empty.*
