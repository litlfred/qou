*In the setting of [Neumann's complex-volume theorem](#thm:hyperbolic-complex-volume-rogers), suppose the vertices $0, 1, 2, 3$ of each tetrahedron carry a face-consistent total ordering, and define $c \pmod 3$ by*
$$
  c \;=\; \sum_{i=1}^n \bigl(d(0, 1, 2) - d(0, 1, 3) + d(0, 2, 3) - d(1, 2, 3)\bigr) \pmod 3,
$$
*where $d(u, v, w) \in \{0, 1, 2\}$ is $0, 1, 2$ according as the largest vertex among $u, v, w$ is $w, v, u$. Suppose further that a compatible mod-$2$ sign system $(s_i(a, b), K_i(a, b), \chi_{i,k}(a))$ (satisfying $s_i(b, a) = s_i(a, b) + 1$, $s_{i'}(a', b') = s_i(a, b) + \chi_{i,k}(a) + \chi_{i,k}(b)$, and $\chi_{i,k}(a) = K_{i'}(a', b') + K_i(a, b)$ across glued faces) has invariant*
$$
  e \;=\; \sum_{i=1}^n \bigl(s_i(1, 2) + s_i(0, 3)\bigr) + \sum_{(i, k)}\sum_{a \neq k} \chi_{i,k}(a) \pmod 2.
$$
*Then for every integral solution $(p, q) \in \mathbb{Z}^n$ of Neumann's equation matching the parity of the sign system ($p_i \equiv s_i(1,3)+s_i(0,2)+s_i(1,2)+s_i(0,3)$ and $q_i \equiv s_i(1,2)+s_i(0,3)+s_i(2,3)+s_i(0,1)+1 \pmod 2$) \cite{neumann2004},*
$$
  i\bigl(\mathrm{Vol}(M) + i\,\mathrm{CS}(M)\bigr) \;\equiv\; R\!\Bigl(\sum_{i=1}^n [z_i; -p_i, q_i]\Bigr) - \frac{\pi i}{2}\sum_j \lambda_j - \Bigl(\frac{c}{3} + \frac{e}{2}\Bigr)\pi^2 \pmod{\pi^2\mathbb{Z}}.
$$
