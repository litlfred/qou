*(a)* The column sums and the determinant are read off. By Cayley–Hamilton $T^2 = (1 - q^{-2})\,T + q^{-2}$; multiply by $q^2$. On the states with $0$ or $2$ particles $\sigma = q$, and $q^2 = (q - q^{-1})q + 1$.

*(b)* The number of particles is preserved. With $0$ or $3$ particles both sides are $q^3$. With one particle, in the basis given by its site,
$$
  \sigma_1 = \begin{pmatrix} 0 & q^{-1} & 0 \\ q & q - q^{-1} & 0 \\ 0 & 0 & q \end{pmatrix}, \qquad
  \sigma_2 = \begin{pmatrix} q & 0 & 0 \\ 0 & 0 & q^{-1} \\ 0 & q & q - q^{-1} \end{pmatrix},
$$
and both triple products are computed directly. With two particles use the site of the hole as basis; the matrices have the same shape with the two directions exchanged.

*(c)* $T_3$ fixes the states $(a,a)$, and on each pair $\{(a,b),(b,a)\}$ with $a > b$ it is the matrix $T$, so (a) applies. On such a pair $PT_3P$ is $T$ with the two states exchanged, and $T + PTP$ has diagonal entries $1 - q^{-2}$ and off-diagonal entries $1 + q^{-2}$. On $(a,a)$ both sides are $2$. For the threshold maps: if both states lie on the same side of $s$, exchanging them does nothing after the map, and the weights of moving and staying add to $1$. If they lie on different sides, the larger one is the particle.

*(d)* $\dfrac{q^2-1}{2(q^2+1)} - \dfrac{q-1}{2q} = \dfrac{(q-1)\bigl(q(q+1) - (q^2+1)\bigr)}{2q(q^2+1)} = \dfrac{(q-1)^2}{2q(q^2+1)}$. A unit times $(q-1)^2$ is $0$ only if $(q-1)^2$ is, and in an ordered field $2$ and $q^2+1$ are positive, hence units. $\square$
