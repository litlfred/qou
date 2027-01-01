Since $q$ is not a root of unity, $H_n(q)$ is split semisimple over $K$, so it decomposes as a product of matrix algebras, one for each Wedderburn block $V_\lambda$, $\lambda \vdash n$. On each block the Jucys--Murphy elements act diagonally in the seminormal basis indexed by standard tableaux of shape $\lambda$: on the basis vector of a tableau $T$, $L_k$ acts by $q^{2c}$, where $c$ is the content of the cell containing $k+1$.

On such a vector each summand of $\Delta_\xi^{(q)}$ becomes
$$
  q\cdot q^{2c} + q^{-1} q^{-2c} - (q + q^{-1}) \;=\; (q^{c} - q^{-c})(q^{c+1} - q^{-c-1}) \;=\; (q - q^{-1})^2\,[c]_q\,[c+1]_q ,
$$
by expanding the product and dividing by $(q - q^{-1})^2$, which is nonzero because $q \neq q^{-1}$. As $k$ runs from $0$ to $n-1$ the cells containing $k+1$ run once over all cells of $\lambda$, so the sum is $(q - q^{-1})^2 \mu_\lambda(q)$, the same for every tableau of shape $\lambda$. Hence $\Delta_\xi^{(q)}$ acts on the whole block by $\mu_\lambda(q)$, and an element that is scalar on every block of a product of matrix algebras is central. $\square$
