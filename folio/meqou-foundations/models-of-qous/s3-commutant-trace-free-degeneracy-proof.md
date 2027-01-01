Commuting with the coordinate permutations forces the entries of $M$ to be constant on the orbits of $S_3$ acting on pairs of indices, and there are exactly two such orbits: diagonal pairs and off-diagonal pairs.

*Item 1.* If $M$ commutes with the permutation matrix of $\pi \in S_3$, then $M_{\pi(i)\pi(j)} = M_{ij}$. Since $S_3$ acts transitively on the diagonal pairs and transitively on the off-diagonal pairs, all diagonal entries equal one scalar $d \in R$ and all off-diagonal entries equal one scalar $b \in R$, giving $M = (d - b) \cdot 1 + b\,J$. Conversely, both $1$ and $J$ are invariant under coordinate relabelling, so every $a \cdot 1 + b\,J$ commutes with $S_3$.

*Item 2.* Every coordinate of $Ju$ equals $u_1 + u_2 + u_3$, so $Ju = 0$ on the trace-free plane and hence $Mu = a\,u$. In particular $M(1, -1, 0) = a(1, -1, 0)$ is orthogonal to $(1, 1, 1)$, and $M(0, -1, 1) = a(0, -1, 1)$ is orthogonal to $(2, -1, -1)$.

*Item 3.* Matrices of the form $a \cdot 1 + b\,J$ are polynomials in the single symmetric matrix $J$, so they commute pairwise and satisfy $M^\top = M$. $\square$
