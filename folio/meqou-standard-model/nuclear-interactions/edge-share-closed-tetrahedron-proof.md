In a single tetrahedron every edge lies in exactly one cell, so a rule that only counts cells gives all six edges the same share, and one trace is enough to fix it.

(1) Each neighbouring bond has trace $d$: in the basis of the two planar pairings it multiplies one of them by $d$ and sends the other to a multiple of that one. A carried bond is conjugate to a neighbouring bond, so its trace is also $d$, and the six bonds together have trace $6d$. In full, in the basis of the two planar pairings the sum of the six bonds sends $(x, y)$ to
$$\bigl(3d\,x - (q-q^{-1})^2\,y,\;\; -(q-q^{-1})^2\,x + 3d\,y\bigr).$$
The braiding changes the entries of this map, but not its trace $3d + 3d = 6d$. Six full bonds act as the scalar $6d$ on a module of rank two, with trace $12d$. The condition on the share is therefore $6d = 12d\,s$. Since $q$ and $q^{-1}$ are positive, so is $d$, and the condition is $2s = 1$.

(2) Every edge lies in one tetrahedron, so the one-cell rule gives $s = z$. From $z(q^2+1) = q^3$,
$$(2z - 1)(q^2+1) = 2q^3 - q^2 - 1 = (q-1)(2q^2+q+1).$$
Both $q^2+1$ and $2q^2+q+1$ are positive, so $2z = 1$ exactly when $q = 1$.

(3) For $q \ge 1$ the same identity gives $2z \ge 1$. Suppose $2s = 1$. Then $1 = (2s)^3 = 8s^3 = 8z^2 = 2\,(2z)^2 \ge 2$, a contradiction. The power $z^{4/6}$ misses one half already at $q = 1$, where $z = \tfrac12$. $\square$
