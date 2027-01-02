Let the $\pi_\lambda$ be the orthogonal projections onto the blocks of $H_n(q)$, with sum $I$, and let the cost operator $T$ commute with them. The blocks that carry an optimum $\Phi^*$ of [the confinement semidefinite program](#prop:confinement-sdp) are read from $\Phi^*$ itself. The identity $\Phi^*(T - y_0^* I) = 0$ says that $\Phi^*$ lives on the eigenspace of $T$ for its least eigenvalue. So a block can carry a part of $\Phi^*$ only if this least eigenvalue occurs in it.

- If it occurs in one block, every optimum lies in that block.
- If it occurs in several blocks, some optima are spread over all of them.

Which case holds depends on $T$, and the program does not decide it.

The multipliers $y_\lambda$ do not show these blocks. There is a dual optimum in which all of them are zero. If one is positive, complementary slackness gives $\langle \pi_\lambda, \Phi^* \rangle = 0$, so the optimum avoids that block.
