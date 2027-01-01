The formula is first proved over small open sets of $Y$, where the preimage is a union of discs that can be counted, and then carried to all of $Y$ by gluing. No triangulation is needed.

*Multiplicities are finite.* Suppose $\pi - \pi(p)$ vanished to infinite order at some point $p$. Then $\pi$ would be constant near $p$. The set of points near which $\pi$ is constant is open. It is also closed: near a limit point, $\pi$ is given in coordinates by an analytic function on a disc which is constant on a smaller open set, hence constant on the disc. Since $S$ is connected, $\pi$ would be constant, which is excluded.

*Local form.* So near $p$, in a coordinate of $Y$ centred at $\pi(p)$, the map is $z^{e} u(z)$ with $e = e_p$ and $u(0) \neq 0$. A holomorphic $e$-th root of $u$ exists near $0$, and $\alpha = z\, u^{1/e}$ is a new coordinate on $S$ at $p$ in which
$$
  \pi = \alpha^{e} .
$$
The derivative of $\alpha^e$ is non-zero for $\alpha \neq 0$, so every other point near $p$ has multiplicity $1$. As $S$ is compact, finitely many such neighbourhoods cover it, so only finitely many points have $e_p > 1$.

*Around a fibre.* Fix $y \in Y$. Each point of $\pi^{-1}(y)$ is alone in its fibre near itself, by the local form, so by compactness the fibre is finite. Choose disjoint neighbourhoods of its points with coordinates $\alpha_p$ as above. The part of $S$ outside them is compact, and its image is a closed set that misses $y$. Hence there is a neighbourhood $U$ of $y$ whose preimage lies entirely in the chosen neighbourhoods.

*The degree is constant.* Let $y' \in U$ have coordinate $c$, with $y$ at $c = 0$. If $c \neq 0$, the points of the fibre over $y'$ near $p$ are the solutions of $\alpha_p^{e_p} = c$. There are $e_p$ of them, each of multiplicity $1$. If $c = 0$ there is only $p$, with multiplicity $e_p$. Either way the fibre has $\sum_{p \in \pi^{-1}(y)} e_p$ points counted with multiplicity. This number is therefore locally constant in $y$, and so constant, because $Y$ is connected. Its value $d$ is at least $1$, since some fibre is not empty. Then no fibre is empty, $\pi$ is onto, and $Y$ is compact.

*The formula over a small convex set.* Let $W \subseteq U$ be a non-empty open set whose image $C$ in the coordinate at $y$ is convex. Near $p$, the preimage of $W$ is $\{\alpha : \alpha^{e_p} \in C\}$.

- If $0 \in C$, this set is star-shaped around $0$, because $(t\alpha)^{e} = t^{e}\alpha^{e}$ lies on the segment from $0$ to $\alpha^{e}$. It is one contractible piece.
- If $0 \notin C$, a continuous $e_p$-th root exists on the convex set $C$. Its $e_p$ rotations by roots of unity have disjoint images, so the set is $e_p$ disjoint copies of $C$.

In the second case $W$ misses $y$, all multiplicities over $W$ are $1$, and there are $\sum e_p = d$ pieces. In the first case there is one piece for each $p$ in the fibre, and $\sum (e_p - 1)$ is exactly what is missing from $d$. So in both cases
$$
  \chi(\pi^{-1}(W)) + \sum_{p \in \pi^{-1}(W)} (e_p - 1) = d = d \cdot \chi(W),
$$
as $W$ is contractible. Over the ring $k$, every contractible piece contributes $\ell(k)$ instead of $1$, and the sum is multiplied by $\ell(k)$.

*Gluing.* Call an open set $V \subseteq Y$ balanced if $V$ and $\pi^{-1}(V)$ have finite homology and the displayed formula holds with $V$ for $W$. If $A$, $B$ and $A \cap B$ are balanced, then so is $A \cup B$. Indeed, by the Mayer--Vietoris sequence the Euler characteristic satisfies $\chi(A \cup B) = \chi(A) + \chi(B) - \chi(A \cap B)$, in $Y$ and likewise for the preimages in $S$, and the sum of $e_p - 1$ obeys the same rule.

It remains to cover $Y$ by finitely many small sets as above whose intersections are again of this kind. Embed $Y$, a compact smooth real surface, smoothly in a Euclidean space. If a ball of the Euclidean space with centre at a point of $Y$ is small enough, the squared distance to any nearby point is a convex function in the coordinates of $Y$. So the trace of a small ball on $Y$ is convex in every nearby chart, and hence so is every intersection of such traces. Finitely many of them cover $Y$. By induction on the number of sets, using $(\bigcup_i V_i) \cap V = \bigcup_i (V_i \cap V)$, every finite union of them is balanced. For the union $Y$ this is the formula. $\square$
