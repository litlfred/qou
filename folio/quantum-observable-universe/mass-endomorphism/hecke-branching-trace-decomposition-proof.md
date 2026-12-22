The identity is cyclicity of the trace combined with one observation: in the branched basis the two outer factors commute past each other into a single block-diagonal operator, and a block-diagonal operator only sees the diagonal blocks of whatever it is multiplied with. Nothing about the interface element $I$ is used; it is an arbitrary matrix.

Write $M_1, M_I, M_2$ for the matrices of $\rho_\lambda(\beta_1), \rho_\lambda(I), \rho_\lambda(\beta_2)$ in the branched basis, so that $\mathrm{tr}\,\rho_\lambda(\beta_1 I \beta_2) = \mathrm{tr}(M_1 M_I M_2)$.

*Step 1 (cyclicity).* The trace is invariant under cyclic permutation, so $\mathrm{tr}(M_1 M_I M_2) = \mathrm{tr}(M_I\,M_2 M_1)$. This moves both outer factors to the same side of $M_I$.

*Step 2 (the outer factors combine block by block).* By hypothesis $M_1$ and $M_2$ are block diagonal with blocks $\rho_\mu(\beta_1) \otimes 1$ and $1 \otimes \rho_\nu(\beta_2)$. Block-diagonal matrices multiply block by block, and on each block the mixed-product rule for Kronecker products gives
$$
\bigl(1 \otimes \rho_\nu(\beta_2)\bigr)\bigl(\rho_\mu(\beta_1) \otimes 1\bigr) = \rho_\mu(\beta_1) \otimes \rho_\nu(\beta_2).
$$
So $D := M_2 M_1$ is block diagonal with block $\rho_\mu(\beta_1) \otimes \rho_\nu(\beta_2)$ at $p$. This is the algebraic form of the fact that $H_n(q)$ and $H_m(q)$ act on disjoint strands.

*Step 3 (only diagonal blocks contribute).* For any matrix $X$ and any block-diagonal $D = \mathrm{diag}(C_p)$, the diagonal entry of $XD$ at a position in block $p$ is a sum over the columns of block $p$ only, because $D$ vanishes off the diagonal blocks. Hence $\mathrm{tr}(XD) = \sum_p \mathrm{tr}(X_{pp} C_p)$, where $X_{pp}$ is the diagonal block of $X$ at $p$. Applied to $X = M_I$, whose diagonal block at $p$ is $A_p(I)$ by definition, and $C_p = \rho_\mu(\beta_1)\otimes\rho_\nu(\beta_2)$, this is the first identity.

*Step 4 (the character).* For $\beta_1 = \beta_2 = 1$ every block of $D$ is $1 \otimes 1 = 1$, so $D$ is the identity and Step 3 gives $\mathrm{tr}\,M_I = \sum_p \mathrm{tr}\,A_p(I)$, which is $\chi^\lambda(I)$.

The argument holds over any commutative ring and for any $I$, so the only input beyond linear algebra is the branched basis itself, which the statement assumes.

*Step 5 (the branched basis for one strand).* Let $m = 1$. A standard tableau $T$ of shape $\lambda$ puts its largest entry in a removable corner $c$, and deleting it leaves a standard tableau of shape $\lambda \setminus c$; re-inserting the entry at $c$ undoes this. So the seminormal basis of $V_\lambda$ splits into blocks, one for each corner $c$, and the block of $c$ is a copy of the seminormal basis of $V_{\lambda\setminus c}$. The generators $T_1, \dots, T_{n-1}$ of $H_n(q)$ never move the largest entry. So the matrix of every $\beta_1 \in H_n(q)$ has no entries between different blocks, and on the block of $c$ the seminormal formulas are those of $\lambda \setminus c$, because they read only the positions of the entries they move. Thus $\rho_\lambda(\beta_1)$ is block diagonal with blocks $\rho_{\lambda\setminus c}(\beta_1) \otimes 1$. The one-strand algebra $H_1(q)$ consists of the scalars, which act as $1 \otimes r$ on each block. Both hypotheses hold, with blocks indexed by the corners of $\lambda$. $\blacksquare$
