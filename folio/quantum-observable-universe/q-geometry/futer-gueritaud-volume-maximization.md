**Volume maximisation on the space of angle structures**

Casson and Rivin find the complete hyperbolic structure of an ideally triangulated manifold by maximising volume over angles instead of solving for shapes \cite{rivin1994}. Futer and Guéritaud's proof of their Theorem 1.2 \cite[§5, Proposition 5.4]{futer-gueritaud-angled} gives the form used here: the critical points of the volume are exactly the angle structures whose shapes solve Thurston's gluing equations. Together with the completeness criterion \cite[Proposition 2.5]{futer-gueritaud-angled} this is \cite[Theorem 1.2]{futer-gueritaud-angled}.

*Setting.* Let $G$ be a gluing of $n$ ideal tetrahedra along their faces. Every face is paired with a different face, the pairing is an involution, and every gluing map is an odd permutation of the vertices, so it reverses orientation. Suppose that no edge of the glued space is glued to itself with its direction reversed. In each tetrahedron $i$ the three pairs of opposite edges carry the labels $c \in \{0, 1, 2\}$ (the pairs $\{01, 23\}$, $\{02, 13\}$ and $\{03, 12\}$ of vertex labels, in this order), read modulo $3$.

- An *angle structure* is a function $p$ with $p(i, c) > 0$, with $\sum_c p(i, c) = \pi$ for every tetrahedron, and with the angles round every edge of the glued space summing to $2\pi$. A *tangent direction* is a real function $w$ with $\sum_c w(i, c) = 0$ for every tetrahedron and with sum $0$ round every edge.
- The *volume* is $\mathcal{V}(p) = \sum_{i, c} \Lambda(p(i, c))$, with $\Lambda$ the Lobachevsky function. The point $p$ is *critical* if $\frac{d}{dt}\mathcal{V}(p + t w)\big|_{t = 0} = 0$ for every tangent direction $w$.
- The *shape* at the edge pair $(i, c)$ is
$$
  z(i, c) \;=\; \frac{\sin p(i, c+1)}{\sin p(i, c+2)}\; e^{\, i\, p(i, c)} .
$$
- The *edge equations* say that $\sum \operatorname{Log} z = 2\pi i$ round every edge, with $\operatorname{Log}$ the principal logarithm.
- A *closed normal curve* is a cyclic sequence of segments in the triangles that truncate the vertices of the tetrahedra. Each segment enters through one side of its triangle, leaves through another and cuts off the corner between them, and consecutive segments meet across glued faces. Its *holonomy* $H(\sigma)$ is the sum of $\operatorname{Log} z$ over the corners cut off, with sign $+$ for a corner to the left of the curve and $-$ for one to the right, seen from the vertex. The *completeness equations* say that $\exp H(\sigma) = 1$ for every closed normal curve $\sigma$.

*Let $p$ be an angle structure on $G$. Then $p$ is a critical point of the volume if and only if the shapes $z$ satisfy the edge equations and the completeness equations.*

The proof does not use the assumption on reversed edges; it is part of the setting so that the glued space is a manifold.

The source asks $H(\sigma) = 0$ only for curves that span the homology of each cusp torus. Here $\exp H(\sigma) = 1$ is asked for every closed normal curve, and no cusp is assumed to be a torus. The proof shows that the converse direction uses only the moduli $\lvert \exp H(\sigma) \rvert = 1$.

What is not claimed here: that solutions of the gluing equations are complete hyperbolic metrics. That is the completeness criterion \cite[Proposition 2.5]{futer-gueritaud-angled}, a separate step. This proposition is the part of the Casson–Rivin programme that links the volume to the equations. The strict concavity of one term of $\mathcal{V}$ is Theorem \ref{thm:rivin-concavity-one-tetrahedron}.
