*Let $R$ be a commutative ring, and let a face have boundary a cycle of $k$ edges through vertices $v_0, v_1, \ldots, v_{k-1}, v_k = v_0$, the edge from $v_i$ to $v_{i+1}$ carrying a phase $u_i \in R$. Put $T_i = u_0 u_1 \cdots u_{i-1}$ for the transport along the first $i$ edges and $H = T_k$ for the holonomy around the face. For a cochain $\varphi$ on the vertices, let the twisted coboundary be $(d_0^u\varphi)(v_i v_{i+1}) = u_i\,\varphi(v_{i+1}) - \varphi(v_i)$ and let the face map sum the edge values transported back to $v_0$. Then*

$$
  \sum_{i=0}^{k-1} T_i\,\bigl(u_i\,\varphi(v_{i+1}) - \varphi(v_i)\bigr) \;=\; (H - 1)\,\varphi(v_0),
$$

*and this vanishes for every $\varphi$ exactly when $H = 1$.*

So with a phase on every edge, $d_1 \circ d_0$ is no longer zero: it is multiplication by $H - 1$ on each face, the curvature $F$ of [the curved Hodge Dirac square](#prop:curved-hodge-dirac-square). With all phases $1$ it vanishes and the square is the Hodge Laplacian of [the cellular Dirac bridge](#meqou-foundations:prop:cellular-dirac-bridge). This is the cellular form of a U(1) connection (the Peierls phases of a lattice in a magnetic field); the phases sit on the edges of the complex on which the whole particle moves.

**Proof.** The $i$-th term is $T_i u_i \varphi(v_{i+1}) - T_i \varphi(v_i)$, and $T_i u_i = T_{i+1}$, so the term is $T_{i+1}\varphi(v_{i+1}) - T_i\varphi(v_i)$. The sum telescopes to $T_k \varphi(v_k) - T_0\varphi(v_0)$. Here $T_0 = 1$ (the empty product), $T_k = H$, and $v_k = v_0$, so the sum is $(H-1)\varphi(v_0)$. If $H = 1$ it vanishes for every $\varphi$; conversely, taking $\varphi = 1$ gives $H - 1 = 0$. $\square$
