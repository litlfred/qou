**The regular-octahedron point maximises the volume on the Borromean-rings angle polytope**

Proposition \ref{prop:l6a4-angle-structure-symmetric-point} finds a unique symmetric point $P$ in the angle-structure system of the Borromean rings. This proposition shows that $P$ is also the unique maximiser of the volume functional on the open angle polytope, the point that the Casson–Rivin programme singles out \cite{rivin1994}, \cite[Theorem 1.2]{futer-gueritaud-angled}.

*Setting.* As in Proposition \ref{prop:l6a4-angle-structure-symmetric-point}, let $A \subset \mathbb{R}^{24}$ be the affine set cut out by the eight tetrahedron equations and the eight edge equations of the eight-tetrahedron triangulation of the complement of $L6a4$, with angles in units of $\pi$. Tetrahedron $k$ carries $x_{3k}, x_{3k+1}, x_{3k+2}$. Let $O_B = \{2, 4, 7, 10, 13, 17, 20, 23\}$ and $O_A = \{0, \ldots, 23\} \setminus O_B$, as in Proposition \ref{prop:l6a4-angle-structure-symmetric-point}, and let $P$ be the point with $P_i = 1/2$ on $O_B$ and $P_i = 1/4$ on $O_A$. Call $x$ *feasible* if $x \in A$ and $x_i > 0$ for all $i$. The *volume functional* is
$$
  \mathcal{V}(x) \;=\; \sum_{k=0}^{7} \Bigl(\Lambda(\pi x_{3k}) + \Lambda(\pi x_{3k+1}) + \Lambda(\pi x_{3k+2})\Bigr),
$$
with $\Lambda$ the Lobachevsky function.

*Let $x$ be feasible, and suppose that for some tetrahedron $k$ either $x_{3k} \ne P_{3k}$ or $x_{3k+1} \ne P_{3k+1}$. Then $\mathcal{V}(x) < \mathcal{V}(P)$.*

The third angle of a tetrahedron is fixed by the other two through its tetrahedron equation. So a feasible $x \ne P$ moves the first two angles of some tetrahedron, and the proposition gives $\mathcal{V}(x) < \mathcal{V}(P)$. Since $P$ is itself feasible, an immediate consequence is that $P$ is the unique maximiser of $\mathcal{V}$ on the open polytope. At $P$ every tetrahedron has angles $(\pi/4, \pi/4, \pi/2)$, not the one-tetrahedron maximum $(\pi/3, \pi/3, \pi/3)$. So the maximum is not reached tetrahedron by tetrahedron, and the gluing equations are needed. $\mathcal{V}$ is defined here as a sum of Lobachevsky values. Identifying it with the hyperbolic volume of the link complement, and evaluating the maximum value, are not part of this proposition.
