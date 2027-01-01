*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the Neumann exact vertex-order and sign-system constant proposition](#meqou-geometry-and-mass:prop:neumann-exact-constant); this annex entry preserves the original cross-reference target and annex context.

Item 3 of [the theorem on the complex volume](#thm:complex-volume-rogers) leaves a multiple of $\tfrac{\pi^2}{6}$ open. Two finite counts on the triangulation determine it. Let $N$, $M$, $z_i$ and $\lambda_j$ be as in the theorem, and let $0, 1, 2, 3$ be the vertices of each tetrahedron.

**The order.** Let the vertices of each tetrahedron have an order that agrees across the faces: if two tetrahedra meet in a face, then they give the same order to its three vertices. For three vertices $u, v, w$ of a tetrahedron, let $d(u, v, w)$ be $0$, $1$ or $2$ if the largest of them is $w$, $v$ or $u$. Let
$$
  c = \sum_{i=1}^{n} \bigl( d(0,1,2) - d(0,1,3) + d(0,2,3) - d(1,2,3) \bigr) \pmod 3 ,
$$
with the order of the $i$-th tetrahedron in the $i$-th term.

**The signs.** A *system of signs* gives numbers modulo $2$ of three kinds: $s_i(a,b)$ and $K_i(a,b)$ for each directed edge $ab$ of the $i$-th tetrahedron, and $\chi_{i,k}(a)$ for each vertex $a$ of the face opposite the vertex $k$. They satisfy $s_i(b,a) = s_i(a,b) + 1$. If the face opposite $k$ glues the vertices $a, b$ of the $i$-th tetrahedron to the vertices $a', b'$ of the $i'$-th, then
$$
  s_{i'}(a',b') = s_i(a,b) + \chi_{i,k}(a) + \chi_{i,k}(b), \qquad \chi_{i,k}(a) = K_{i'}(a',b') + K_i(a,b) .
$$
The number of the system is
$$
  e = \sum_{i=1}^{n} \bigl( s_i(1,2) + s_i(0,3) \bigr) + \sum_{(i,k)} \sum_{a \neq k} \chi_{i,k}(a) \pmod 2 ,
$$
where $(i,k)$ runs over the faces of $N$, and each face is counted from one of its two sides, the side of the smaller pair $(i,k)$. A solution $p, q \in \mathbb{Z}^n$ of Neumann's equation *has the parity of the system* if, modulo $2$,
$$
  p_i = s_i(1,3) + s_i(0,2) + s_i(1,2) + s_i(0,3), \qquad q_i = s_i(1,2) + s_i(0,3) + s_i(2,3) + s_i(0,1) + 1 .
$$

*Let the vertices have such an order, and let $p, q$ be a solution of Neumann's equation that has the parity of a system of signs. Then*
$$
  i\bigl(\mathrm{Vol}(M) + i\,\mathrm{CS}(M)\bigr) \equiv R\Bigl(\sum_{i=1}^{n} [z_i; -p_i, q_i]\Bigr) - \frac{\pi i}{2} \sum_j \lambda_j - \Bigl(\frac{c}{3} + \frac{e}{2}\Bigr)\pi^2 \pmod{\pi^2\mathbb{Z}} .
$$

For a manifold with ordered simplices, Neumann gives the exact value in another form, with signs for the orientations of the tetrahedra \cite{neumann2004}.
