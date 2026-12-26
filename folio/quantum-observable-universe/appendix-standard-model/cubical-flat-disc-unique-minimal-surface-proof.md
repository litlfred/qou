*Projection.* Send each parallel plaquette to its shadow in the plane and every other plaquette to $0$. This commutes with the boundary (`proj_bdry`): a mixed plaquette has its two plane edges over the same shadow edge with opposite orientations, so they cancel over any ring. Projection does not increase the number of plaquettes, and only parallel plaquettes contribute (`card_proj_le`).

*No planar cycles* (`par_eq_zero_of_bdry`). If a chain of parallel plaquettes has no boundary edge in the first plane direction at height $t$, it has no plaquette at height $t$: a plaquette at height $t$ furthest in that direction has an edge that meets no other plaquette of the chain, so that edge survives in the boundary.

*Part 1* (`flat_le_card`). If $S$ spans the rectangle, its projection has the boundary of the flat disc, so by the previous step the projection is the flat disc. Hence $R_t R_x$ is at most the number of parallel plaquettes of $S$, and so at most $|S|$.

*Part 2* (`eq_flat_of_card`). If $|S| = R_t R_x$, every plaquette of $S$ is parallel, since otherwise projection would lose one. Applying the no-cycle step at every height $t \ne 0$ shows that $S$ lies in the plane, so $S$ is the flat disc.

*Part 3* (`cubical_uadic_string_tension`). Parts 1 and 2 say that every surface in the family has area at least $R_t R_x$ and exactly one (the flat disc, `flatSurface_spans`, with $R_t R_x$ plaquettes since $0 \ne 1$) has area $R_t R_x$. So the coefficient of $u^{R_t R_x}$ in $W$ is $d \ne 0$ and no lower power occurs, giving $\operatorname{ord}_u W(R_t, R_x) = R_t R_x$. The identity is then $(n+1)^2 + n^2 = 1 + 2n(n+1)$. $\square$
