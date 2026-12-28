Let $B_{n+1}$ be the braid group on $n+1$ strands, with generators $\sigma_0, \dots, \sigma_{n-1}$. A *cell* is a braid $u\,\sigma_i^{\pm 2}\,u^{-1}$ with $u \in B_{n+1}$: two neighbours go once round each other, and $u$ carries this to the start.

1. **Stokes.** A braid brings every strand back to its place if and only if it is an ordered product of cells.
2. **The two-dimensional data.** Let $P_{n+1}$ be the group of pure braids, those that bring every strand back. The groups $B_{n+1}$ and $P_{n+1}$, with the inclusion $P_{n+1} \to B_{n+1}$ as feedback and conjugation as twisting, are a crossed module. The feedback is injective.
3. **Flatness.** Let $\rho \colon B_{n+1} \to U$ be a homomorphism to a group. Then $\rho(\beta)$ depends only on the permutation of $\beta$ if and only if $\rho(\sigma_i)^2 = 1$ for all $i$.
4. **Closing up.** Let $g_0, \dots, g_{m-1}$ be elements of a group. Their ordered product $g_{m-1} \cdots g_0$ is $1$ if and only if there are elements $h_0, \dots, h_m$ with $h_m = h_0$ and $h_{i+1}\, g_i\, h_i^{-1} = 1$ for all $i < m$.
5. **The least surface.** A braid that is not trivial, brings every strand back and has exponent sum $0$ is not a product of fewer than two cells. In $B_3$,

$$
  (\sigma_0\sigma_1^{-1})^3 = \sigma_0^2 \cdot \bigl(\sigma_1^2\,\sigma_0^{-2}\,\sigma_1^{-2}\bigr)
$$

is a product of two cells.
