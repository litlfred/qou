*Part 1.* The bound is the minimum of two separate bounds, so it suffices to prove each.

The colour bound rests on one counting fact: a *matching*, a set $M$ of pairwise disjoint two-element subsets of an $A$-element set, has $2|M| \le A$. Indeed the edges of $M$ are disjoint, so their union has exactly $2|M|$ elements, and that union sits inside the vertex set, which has $A$ elements. Since $|M|$ is an integer, $2|M| \le A$ is the same as $|M| \le \lfloor A/2 \rfloor$.

Properness says exactly that each colour class $E_k = \{ e \in E : c(e) = k \}$ is a matching: two distinct edges with the same colour are disjoint. The three classes partition $E$, so
$$
  |E| = |E_0| + |E_1| + |E_2| \le 3\lfloor A/2 \rfloor .
$$

The pair bound uses only that every edge is a two-element subset of the vertex set: $E$ is contained in the set of all such subsets, which has $\binom{A}{2}$ elements. Combining the two bounds gives $|E| \le \min\bigl(\binom{A}{2}, 3\lfloor A/2 \rfloor\bigr) = n_{\mathrm{Tait}}(A)$.

*Part 2* is an induction in steps of four, because the bound itself grows by a fixed amount: for $A \ge 4$ one has $n_{\mathrm{Tait}}(A) = 3\lfloor A/2 \rfloor$, since $\binom{A}{2} = A(A-1)/2 \ge 3A/2$, and so $n_{\mathrm{Tait}}(A+4) = n_{\mathrm{Tait}}(A) + 6$. Six is the number of edges of $K_4$. On the vertices $\{0,1,2,3\}$ its edges are the three perfect matchings $\{01, 23\}$, $\{02, 13\}$, $\{03, 12\}$, and colouring each edge by its matching is proper.

*Step.* Let $G$ be a properly coloured graph on $A \ge 4$ vertices with $n_{\mathrm{Tait}}(A)$ edges, and put a copy of $K_4$ on four new vertices beside it. Two edges of the same colour in $G$, or in $K_4$, share no vertex, and an edge of $G$ shares no vertex with an edge of $K_4$. So the colouring stays proper, and the number of edges is $n_{\mathrm{Tait}}(A) + 6 = n_{\mathrm{Tait}}(A+4)$.

*Start.* It remains to give graphs for $A \le 7$. For $A \le 1$ there is no edge and the bound is $0$; for $A = 2$ take one edge. For $A = 3$ take the triangle with one colour per edge, and $n_{\mathrm{Tait}}(3) = \min(3, 3) = 3$. For $A = 4$ take $K_4$, and for $A = 5$ add an isolated vertex, since $n_{\mathrm{Tait}}(5) = \min(10, 6) = 6$. For $A = 6$ take vertices $a_0, a_1, a_2, b_0, b_1, b_2$ and all nine edges $a_i b_{i+k \bmod 3}$, coloured by $k$: for fixed $k$ both $i$ and $i + k$ run once through $\mathbb{Z}/3$, so each colour class is a perfect matching. For $A = 7$ take $K_4$ beside a triangle, with $6 + 3 = 9 = \min(21, 9)$ edges. $\square$
