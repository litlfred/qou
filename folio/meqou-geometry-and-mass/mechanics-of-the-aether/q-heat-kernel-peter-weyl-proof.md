The Hecke algebra is a product of matrix algebras, one for each partition, so an element is known when its action on every block is known. The proof computes the action of the Jucys--Murphy elements, which are diagonal in the seminormal basis.

*Item 1.* Since the quantum integers are units, $H_n(q)$ is the product of the algebras $\operatorname{End}(V_\lambda)$, $\lambda \vdash n$, where $V_\lambda$ is free with a basis indexed by the standard tableaux of shape $\lambda$. Let $e_\lambda$ be the element that is $1$ on the block of $\lambda$ and $0$ on the others. Then $\Delta_\xi^{(q)} = \sum_\lambda \mu_\lambda(q)\, e_\lambda$ is the only element with the stated action, and it is central because each $e_\lambda$ is.

*Item 2, the action of $L_k$.* Write $L_k = 1 + (q - q^{-1})\,\tilde L_k$ with $\tilde L_0 = 0$ and $\tilde L_{k+1} = \sigma_k + \sigma_k \tilde L_k \sigma_k$; the relation $\sigma_k^2 = 1 + (q - q^{-1})\,\sigma_k$ turns this into $L_{k+1} = \sigma_k L_k \sigma_k$. On the basis vector of a tableau with $k+1$ in a cell of content $c$ the element $\tilde L_k$ acts by $q\,(1 + q^2 + \cdots + q^{2(c-1)})$, with the usual meaning for $c < 0$, so $L_k$ acts by $q^{2c}$. The involution $\sigma_i \mapsto -\sigma_i^{-1}$ sends $L_k$ to its inverse: this holds for $L_0 = 1$, and $\sigma_k L_k \sigma_k$ goes to $\sigma_k^{-1} L_k^{-1} \sigma_k^{-1}$. So $L_k^{-1}$ acts by $q^{-2c}$.

*Item 2, the sum.* On such a vector each summand becomes
$$
  q\cdot q^{2c} + q^{-1} q^{-2c} - (q + q^{-1}) \;=\; (q^{c} - q^{-c})(q^{c+1} - q^{-c-1}) \;=\; (q - q^{-1})^2\,[c]_q\,[c+1]_q ,
$$
by expanding the product. As $k$ runs from $0$ to $n-1$ the cells containing $k+1$ run once over all cells of $\lambda$. So the sum acts by $(q - q^{-1})^2 \mu_\lambda(q)$, the same for every tableau of shape $\lambda$. Both sides of the formula therefore act in the same way on every block, so they are equal. $\square$
