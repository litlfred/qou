The volume of $M$ divided by $v_3 = \operatorname{Cl}_2(\pi/3)$ is an infimum of $\ell^1$ norms of singular chains, by [the closed case](#meqou-geometry-and-mass:thm:gromov-thurston-volume) and [the case with cusps](#thm:finite-volume-relative-simplicial-volume). Singular chains know nothing about a metric. Two choices still depend on the hyperbolic structure: the orientation, and the compact part of $M$ relative to which the chains are cycles. The proof shows that neither matters.

By composition with the homeomorphism we may take $M' = M$. So $M$ has two hyperbolic structures, given by coverings $p, p' \colon \mathbb{H}^3 \to M$ with the groups $\Gamma$ and $\Gamma'$. Write $\operatorname{Vol}$ and $\operatorname{Vol}'$ for the two volumes. They are the volumes of any two fundamental domains, since two fundamental domains of one group have the same volume. By symmetry it is enough to show $\operatorname{Vol} \le \operatorname{Vol}'$.

**Step 1: the orientations agree up to one sign.** Let $y \in M$. The first structure gives a class $o_y$ in the local homology $H_3(M, M \setminus y; \mathbb{Z})$: the class of a small positively oriented straight simplex around $y$. The second gives a class $o'_y$ in the same way. This group is isomorphic to $\mathbb{Z}$, and each of the two classes generates it. So $o_y = \pm o'_y$, first over $\mathbb{Z}$ and then over $\mathbb{R}$. Near each point both classes come from one class of a neighbourhood. So the sets of all $y$ with $o_y = o'_y$ and with $o_y = -o'_y$ are open and closed. As $M$ is connected, the sign $s = \pm 1$ with $o = s\,o'$ is the same everywhere.

**Step 2: $M$ is compact.** Let $z'$ be a real cycle in the fundamental class of the orientation $o'$. Then $s z'$ is in the fundamental class of $o$, because a class in $H_3(M; \mathbb{R})$ is determined by its restrictions to the points. If $c$ runs through the cycles homologous to $z'$, then $s c$ runs through those homologous to $s z'$, and $c$ and $s c$ have the same $\ell^1$ norm. So the two infima are equal, and $\operatorname{Vol} = \operatorname{Vol}'$.

**Step 3: $M$ is not compact.** Now each structure has [a system of cusps](#thm:finite-volume-relative-simplicial-volume): disjoint horoballs in $\mathbb{H}^3$, permuted by the group, such that the image of their complement is a compact set. Let $K$ be this compact set for the first structure. For the second one let $K'_r$ be the compact set that belongs to the horoballs shrunk by the distance $r \ge 0$. Shrunk horoballs are again a system of cusps: they are still disjoint and permuted by $\Gamma'$, and the complement stays compact modulo $\Gamma'$, because each of its points has distance at most $r$ from the old complement and closed balls in $\mathbb{H}^3$ are compact.

*The compact sets $K'_r$ exhaust $M$.* Each point lies in some $K'_r$. If $y$ is outside the horoballs shrunk by $r$, then the ball of radius $1$ around $y$ is outside those shrunk by $r + 1$. So $K'_r$ lies in the interior of $K'_{r+1}$. By compactness $K \subseteq K' := K'_r$ for some $r$.

*Comparison of the infima.* Let $u$ be a real chain with boundary in $M \setminus K'$ that restricts to the orientation $o'$ at each point of $K'$. Then
$$
  \frac{\operatorname{Vol}'}{v_3} = \inf \Bigl\{ \lVert v \rVert_1 : v - u \in B_3(M) + C_3(M \setminus K') \Bigr\} ,
$$
by the theorem for the second structure with its shrunk horoballs. Here $C_3$ stands for singular 3-chains and $B_3$ for boundaries. Since $M \setminus K' \subseteq M \setminus K$, the boundary of $u$ is also in $M \setminus K$, and $s u$ restricts to $s\,o' = o$ at each point of $K$. So the theorem for the first structure says
$$
  \frac{\operatorname{Vol}}{v_3} = \inf \Bigl\{ \lVert w \rVert_1 : w - s u \in B_3(M) + C_3(M \setminus K) \Bigr\} .
$$
If $v$ is as in the first set, then $w = s v$ is in the second set and has the same norm. So the second infimum is at most the first, that is, $\operatorname{Vol} \le \operatorname{Vol}'$. ∎
