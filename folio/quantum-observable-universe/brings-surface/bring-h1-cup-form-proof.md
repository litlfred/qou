The proof first shows that the triangle sum sees only cohomology classes, and then evaluates it on the eight basis cocycles.

*The triangulation.* The computation uses a table of the $72$ triangles and the $108$ edges. A finite check shows that the table is the fan of the statement: the triangles of a pentagon with corners $v_0, \dots, v_4$, where $v_0$ is the least, are $v_0 v_{i+1} v_{i+2}$ for $i = 0, 1, 2$; every edge carries the arc of the boundary between its ends; and different edges have different pairs of ends.

*Three local facts.* First, for a vertex function $f$, the value of $\delta f$ on an edge of the triangulation is the sum of the values of $f$ at its two ends; signs do not matter since $2 = 0$. Second, a cocycle sums to $0$ round each triangle, because the arcs of a triangle's three edges add up to a full face boundary or cancel. Third, each of the $108$ edges lies on exactly two triangles. Each of these is a finite check on the triangulation.

*Coboundaries cup to zero.* On an ordered simplicial complex the cup product satisfies the Leibniz rule: for a vertex function $f$ and a cocycle $w$, the triangle sum of $\delta f \smile w$ equals the sum over triangles of the coboundary of the $1$-cochain $f \smile w$. By the third fact that sum counts each edge value twice, so it is $0$. The same argument works with $\delta f$ on the right. So $\langle z \smile w, [\mathrm{Bring}]\rangle$ is unchanged when $z$ or $w$ changes by a coboundary.

*Reduction to a basis.* By [the period isomorphism](#prop:bring-h1-mod-two), every cocycle $z$ differs by a coboundary from $\sum_{a,j} z_{a,j}\,\zeta_{a,j}$, where $\zeta_{a,j}$ are the eight cocycles whose period matrix is the identity. The triangle sum is bilinear, so the form equals $\sum z_{a,j}\,w_{b,k}\,\langle \zeta_{a,j} \smile \zeta_{b,k}, [\mathrm{Bring}]\rangle$.

*The table.* The $64$ values $\langle \zeta_{a,j} \smile \zeta_{b,k}, [\mathrm{Bring}]\rangle$ are computed from the edge values of the $\zeta$'s on the $72$ triangles, reduced mod $2$. The value is $1$ exactly when $a \ne b$ and $j \ne k$, and $0$ otherwise. Substituting gives the displayed formula. $\square$
