The icosahedral group $A_5$ acts on the sphere. This page asks for the next surface on which it can act. The answer is genus $4$, the genus of Bring's surface, and the full group $S_5$ is not needed for it. (Genus $1$ is excluded by a classical remark: the automorphism group of an elliptic curve, translations included, is solvable, so every finite group that acts on it is solvable, and $A_5$ is not.)

*Notation.* A *map* is a connected orientable combinatorial surface as on [the page of the Hurwitz bound](#prop:hurwitz-bound-combinatorial-surface): a finite set of darts with a permutation $\sigma$ and a fixed-point-free involution $\alpha$. Its Euler characteristic is $\chi = V - E + F = 2 - 2g$. We say that a group acts on the map *with branching at vertices only* if it acts on the darts, commutes with $\sigma$ and $\alpha$, the stabiliser of each vertex is cyclic, and no element other than $1$ maps an edge or a face to itself. Every faithful action of a finite group on a compact Riemann surface by biholomorphic maps has this form for a suitable triangulation. That is a classical fact which we do not prove.

1. *Let $A_5$ act on a map with branching at vertices only, and let $\chi < 0$. Then $\chi \le -6$, that is $g \ge 4$.*

2. *Let $g, h \ge 0$ and $m_1, \dots, m_k \in \{2, 3, 5\}$ with*
$$
  2g - 2 = 60\,(2h - 2) + \sum_{i=1}^{k} \Bigl(60 - \frac{60}{m_i}\Bigr) , \qquad 2 \le g \le 8 .
$$
*Then $g$ is $4$, $5$ or $6$. All three occur: $A_5$ acts faithfully on a compact Riemann surface of genus $4$, $5$ and $6$ with $h = 0$ and the branching orders*
$$
  (2, 5, 5) , \qquad (3, 3, 5) , \qquad (2, 2, 2, 3) .
$$

3. *Let $A_5$ act faithfully by biholomorphic maps on a compact Riemann surface $X$ of genus $g \ge 2$, and let $g$ be the dimension of an irreducible complex representation of $A_5$. This is so if $H^1(X, \mathbb{C}) \cong W \oplus W$ with $W$ irreducible. Then $g$ is $4$ or $5$. If $S_5$ acts faithfully by biholomorphic maps on $X$ as well, then $g = 4$.*

4. *For the surfaces of genus $4$ and $5$ in item 2, $H^1(X, \mathbb{C}) \cong W \oplus W$, where $W$ is the irreducible representation of dimension $4$ and $5$. So the condition on $H^1$ alone does not decide between the two.* The case of genus $4$ is also on [the page of the Chevalley–Weil count](#thm:hurwitz-dart-walk-and-chevalley-weil-a5), which gets it from the formula of Chevalley and Weil \cite{chevalley-weil1934}.

Item 1 is sharp, by item 2. It says less than [the bound for $S_5$](#prop:s5-free-hypermap-least-genus-four) about small surfaces, because $A_5$ acts on the sphere and $S_5$ does not. It says more about surfaces of negative Euler characteristic, because the smaller group is enough, but it needs the stronger assumption that the branching is at vertices only.

**Earlier work.** The tool is the Riemann–Hurwitz formula \cite{farkas-kra1992}, and the facts are classical. The finite groups that act in genus $2$ and $3$ are listed by Broughton \cite{broughton1991}, and $A_5$ is not in the list. For genus $4$ see Kimura \cite{kimura2003}.
