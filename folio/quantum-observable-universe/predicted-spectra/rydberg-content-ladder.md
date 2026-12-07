*Let $q$ be generic (nonzero and not a root of unity), let $a \ge b \ge 0$ with $a + b = k$, and let $\rho_{(a,b)}$ be the seminormal representation of the Hecke algebra $H_k(q)$ on the two-row Young diagram $(a,b)$. The ordered product of Murphy elements*

$$
  \Theta_{\times} \;=\; L_0 L_1 \cdots L_{k-1},
  \qquad L_0 = 1,\quad L_{i+1} = \sigma_i L_i \sigma_i ,
$$

*equals the full twist $\Delta^2$, and acts on $\rho_{(a,b)}$ by the scalar $q^{2c}$, where $c = \sum_{\square} \mathrm{content}(\square)$ is the content sum of the diagram, and*

$$
  4c - k^2 + 4k + 1 \;=\; (a - b + 1)^2 .
$$

*Writing $n = a - b + 1$ and $C = c - k^2/4 + k$, this is $4C + 1 = n^2$. Every $n \ge 1$ occurs, even $n$ included: the one-row diagram $(n-1)$ gives $4C + 1 = n^2$.*

**Proof.** Each Murphy element $L_i$ acts diagonally on the seminormal basis, with entry $q^{2\,\mathrm{content}}$ at the cell that holds the value $i+1$ (the Jucys–Murphy eigenvalue theorem, proved in this library). Multiplying over $i$ visits every cell of the diagram once. The order of the visit depends on the tableau, but the total does not, so $\Theta_{\times}$ is the scalar $q^{2c}$ on the whole module.

The product is the full twist. Write $\Delta_{m+1} = \Delta_m\,(\sigma_m \cdots \sigma_0)$ for the positive half twist. Far commutation alone gives the second factorisation $\Delta_{m+1} = (\sigma_0 \cdots \sigma_m)\,\Delta_m$. Hence

$$
  \Delta_{m+1}^2 \;=\; \Delta_m\,(\sigma_m \cdots \sigma_0)(\sigma_0 \cdots \sigma_m)\,\Delta_m \;=\; \Delta_m\, L_{m+1}\, \Delta_m \;=\; \Delta_m^2\, L_{m+1},
$$

since $L_{m+1}$ commutes with every $\sigma_i$ for $i < m$. By induction $\Delta_k^2 = L_0 L_1 \cdots L_k$.

The full twist is central. The braid relation gives $\sigma_{i+1}(\sigma_0 \cdots \sigma_{m-1}) = (\sigma_0 \cdots \sigma_{m-1})\,\sigma_i$, and from it $\sigma_i \Delta_m = \Delta_m \sigma_{m-1-i}$ for $i < m$. Applying this twice, $\Delta_m^2$ commutes with $\sigma_i$. Since the $\sigma_i$ generate $H_n(q)$, $\Delta_n^2$ lies in the centre, so it acts by a scalar on every irreducible module. The content sum $c$ is that scalar's exponent.

For the two-row diagram the first row has contents $0, 1, \ldots, a-1$ and the second row has contents $-1, 0, \ldots, b-2$. Hence

$$
  2c \;=\; a(a-1) + b(b-3),
$$

and the identity follows by expanding both sides. For the one-row diagram $(n-1)$, $a = n - 1$ and $b = 0$, so $(a - b + 1)^2 = n^2$, and every $n \geq 1$ occurs. $\square$

The exponent $2c$ is an integer, so the square $n^2$ carries no $q$-deformation. Here $n$ is the dimension of the $\mathfrak{sl}_2$ irreducible of highest weight $(a-b)/2$, and $C$ is its Casimir $j(j+1)$ with $j = (a-b)/2$. No identification between $n$ and the diagram is chosen. The two copies that the $\mathrm{SO}(4)$ reading of hydrogen needs are the self-square of one irreducible, as in [the shell-capacity self-square](#prop:shell-capacity-self-square).

**What this gives, and what it does not.** If a level energy satisfies the Pauli relation $E\,(4C+1) = -\kappa$, then $E_n = -\kappa/n^2$ and $E_n/E_1 = 1/n^2$ for every $n \ge 1$. That implication is proved. The Pauli relation itself is not derived here, so the Rydberg ladder is conditional on it.
