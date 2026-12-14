*Item 1.* Since $s/y + s/z + s/x = s(xy + yz + zx)/(xyz) = s^2/(xyz)$, the left side is $(s^2/(yz)) \cdot (xyz/s^2) = x$. The vertex $u$ has positive degree, so the star–mesh formula of [the reduction proposition](#prop:kron-reduction), item 5, adds $c(a,u)\,c(u,b)/d_u = x$ to $c(a,b)$.

*Item 2.* The new vertices $u_t$ are pairwise non-adjacent, so by item 5 of the reduction proposition each adds its own star–mesh term. A star with three legs $3w_t$ contributes $3w_t \cdot 3w_t/(9w_t) = w_t$ to each side of $t$ and nothing to any other pair. Summed over the triangles containing a side, these terms return exactly $\mathrm{share}(a,b)$. Each $u_t$ is joined to a corner of its triangle, which gives connectedness. Resistances are unchanged by item 3 of the reduction proposition.

*Item 3.* A midpoint of degree $2c(x,y)$ contributes $c(x,y)^2/(2c(x,y)) = c(x,y)/2$ between $x$ and $y$, and the two midpoints of the pair restore $c(x,y)$.

*Item 4.* The Schur complement at the centroid of the $5 \times 5$ Laplacian is checked entry by entry over any commutative ring in which $w$ and $4$ are invertible: each old edge gets back $w \cdot w/(4w) = w/4$. Positivity of $g - w/4$ is $w < 4g$. For the star with $n$ equal legs, the centre has degree $nw > 0$, so the star–mesh formula of [the reduction proposition](#prop:kron-reduction), item 5, adds $w \cdot w/(nw) = w/n$ between any two corners; the tetrahedron is the case $n = 4$ of this count, and the triangle of item 2 the case $n = 3$.

*Item 5.* The eliminated entry is $0 + c(a,p)\,c(p,b)/d_p > 0$.

*Item 6.* Two distinct new vertices in a clique would be adjacent, which contradicts the hypothesis. The count is a fibre count of the face map, with fibres of size at most two.
