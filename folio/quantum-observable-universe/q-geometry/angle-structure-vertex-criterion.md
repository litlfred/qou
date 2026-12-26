Let $V$ and $E$ be finite sets, and assign to each vertex $v \in V$ a set $\mathrm{st}(v) \subseteq E$ of edges, its star. Let $R$ be a linearly ordered commutative ring and $\pi_R \in R$. Call $A \colon E \to R$ an *angle structure with straight angle $\pi_R$* if
$$
  \pi_R > 0, \qquad 0 < A_e < \pi_R \ \text{ for every } e \in E, \qquad \sum_{e \in \mathrm{st}(v)} A_e = 2\pi_R \ \text{ for every } v \in V .
$$
This is the vertex form of the conditions: one angle per edge and a full turn around each vertex. It is not the tetrahedral angle structure of Theorem \ref{thm:rivin-concavity-one-tetrahedron}. For an integer vertex weight $y \colon V \to \mathbb{Z}$ put $c_e(y) = \sum_{v \,:\, e \in \mathrm{st}(v)} y_v$. Say that the *vertex criterion holds at $y$* if
$$
  2 \sum_{v \in V} y_v \;\le\; \sum_{e \in E} \max\bigl(c_e(y), 0\bigr),
  \qquad \text{with equality only if } c_e(y) = 0 \text{ for every } e . \tag{$*$}
$$

1. There are integers $w_e$ ($e \in E$) and $N$ forming an angle structure with straight angle $N$, that is, $0 < w_e < N$ and $\sum_{e \in \mathrm{st}(v)} w_e = 2N$ at every vertex, if and only if $(*)$ holds at every $y \colon V \to \mathbb{Z}$. The forward direction holds over every $R$: an angle structure with values in any linearly ordered commutative ring forces $(*)$ at every $y$.
2. If $(*)$ holds at every $y$, take $w$ and $N$ from part 1. Then $N > 0$, and for every linearly ordered commutative ring $R$ and every $a \in R$ with $a > 0$, the angles $A_e = w_e\, a$ form an angle structure in $R$ with straight angle $N a$.
3. *(Graphs.)* Suppose each edge $e$ joins two distinct vertices $s(e) \ne t(e)$ and $\mathrm{st}(v) = \{e : s(e) = v \text{ or } t(e) = v\}$. Then $c_e(y) = y_{s(e)} + y_{t(e)}$, and $(*)$ holds at every $y$ as soon as it holds at every $y$ with values in $\{-1, 0, 1\}$. So an integer angle structure on a graph exists if and only if every $y \colon V \to \{-1, 0, 1\}$ satisfies
$$
  2 \sum_{v} y_v \;\le\; \sum_{e} \max\bigl(y_{s(e)} + y_{t(e)}, 0\bigr),
  \qquad \text{with equality only if } y_{s(e)} + y_{t(e)} = 0 \text{ for every } e ,
$$
a finite check. For example, the complete graph on four vertices has the integer angle structure $w_e = 2$, $N = 3$: every angle is two thirds of a straight angle.

Part 1 is Farkas' lemma \cite{farkas1902, schrijver1986theory} over $\mathbb{Z}$, in the strict form of Proposition \ref{prop:ordered-ring-farkas}, part 2, applied to the vertex equations. It settles the linear programme only. Angle assignments of this kind, with the further inequalities for the other edge cutsets, are the data of Rivin's characterisation of ideal hyperbolic polyhedra by their dihedral angles \cite{rivin2003}; that theorem is cited and not proved here. Counting edges alone is not enough. Take two vertices $u, v$ on five edges with $\mathrm{st}(u) = \{0, 1, 2\} \subset \mathrm{st}(v) = \{0, 1, 2, 3, 4\}$. Every nonempty set $W$ of vertices meets more than $2|W|$ edges, but subtracting the two vertex equations gives $A_3 + A_4 = 0$, so no angle structure exists over any $R$. By part 1, as an immediate consequence, $(*)$ fails at some $y$; a direct check shows it fails at $y_u = 1$, $y_v = -1$, where both sides of the inequality are $0$ but $c_3(y) = -1$.
