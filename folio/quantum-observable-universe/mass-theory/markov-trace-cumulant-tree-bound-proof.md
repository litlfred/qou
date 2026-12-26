The bound on $\kappa_r(S_n)$ comes from a bound on each joint cumulant, summed over words. Bounding each joint cumulant through the first-letter recursion and the triangle inequality loses a factor $(r - 1)!$, which no constant $D$ absorbs. The tree-graph bound avoids this by grouping the terms of the cumulant according to connected clusters of positions, as in the cluster expansion of statistical mechanics. It charges each word only for the spanning trees of its dependency graph, and words and trees are then counted together.

*Item 1.* Write $m = \max(1, |\delta|, |\varepsilon|)$. A product of generators $e_{i_1} \cdots e_{i_k}$ can be reduced by the Temperley–Lieb relations alone, $e_N\, y\, e_N = \delta\, y\, e_N$ or $= p\, e_N\, q$ for the top generator $e_N$, to $\delta^a$ times a word of length at most $k - a$ in which the top generator occurs at most once. Taking traces level by level, with the Markov axiom and cyclicity, gives $\tau(e_{i_1} \cdots e_{i_k}) = \delta^a \varepsilon^b$ with $a + b \le k$, so its absolute value is at most $m^k$. Now expand the $X$'s one letter at a time. For a generator word $e_u$ and a word $l$,
$$
  \tau(e_u\, X_a X_l) = \tau(e_{u a} X_l) - \varepsilon\, \tau(e_u X_l),
$$
so by induction on the length of $l$, if $|\tau(e_{u'} X_{l'})| \le m^{|u'|} A^{|l'|}$ for all generator words $u'$, then
$$
  |\tau(e_u\, X_a X_{l'})| \le m^{|u|+1} A^{|l'|} + |\varepsilon|\, m^{|u|} A^{|l'|} = m^{|u|} A^{|l'| + 1},
$$
because $m + |\varepsilon| = A$. The case $l$ empty is the bound on generator words. With $u$ empty this is item 1.

*Moments and cumulants on sets of positions.* Fix a word $v$ of length $s + 1$. For a set $S$ of positions let $m(S)$ be the moment and $\kappa(S)$ the joint cumulant of the sub-word of $v$ on $S$, read in increasing order. Taking the smallest position of $S$ as the first letter, the first-letter recursion of Proposition \ref{prop:markov-trace-cumulants-eventually-affine} becomes the least-element recursion of the set-partition exponential:
$$
  m(S) = \sum_{\pi} \prod_{B \in \pi} \kappa(B),
$$
the sum over the set partitions $\pi$ of $S$. This exponential does not depend on which element is used as pivot. It turns sums of weights into convolutions of exponentials, so the exponentials of $\kappa$ and of $-\kappa$ are inverse under convolution of set functions.

*Factorisation.* If no position of $S$ is joined in $G(v)$ to a position of $U$, then $m(S \cup U) = m(S)\, m(U)$. Indeed, suppose $S$ and $U$ are non-empty, and pick $p \in S$ and $q \in U$ with $v_p < v_q$ (the other case is symmetric). Let $c$ be one more than the largest letter of $S$ below $v_q$. No letter of $S \cup U$ equals $c$: a letter of $S$ equal to $c$ would either contradict the choice of $c$ or equal $v_q$, which would join it to $q$; and a letter of $U$ equal to $c$ would be joined to a letter $c - 1$ of $S$. Letters of $S \cup U$ occur on both sides of $c$, namely $c - 1$ and $v_q$. By the factorisation across an unused index, Proposition \ref{prop:markov-trace-cumulants-eventually-affine}, item 7, the moment of $S \cup U$ splits into the parts below and above $c$. Each part is again a union of a piece of $S$ and a piece of $U$ with no edge between them, and smaller than $S \cup U$. So induction on $|S \cup U|$ factorises each part, and recombining the pieces of $S$, and those of $U$, across $c$ gives $m(S)\, m(U)$.

*Cluster expansion.* Let $V$ be the set of all positions, or any subset of it, and fix a position $\rho \in V$. From $m = \exp \kappa$ and the inverse of the exponential,
$$
  \kappa(V) = \sum_{C \ni \rho} m(C)\, \exp(-\kappa)(V \setminus C) .
$$
To see this, expand $m(C)$ by the recursion with pivot $\rho$. The inner sum becomes a convolution of $\exp\kappa$ with $\exp(-\kappa)$, which is $0$ unless the remaining set is empty. Now group the sets $C \ni \rho$ by the connected component $C_0$ of $\rho$ in $C$. The rest $C \setminus C_0$ has no edge to $C_0$, so $m(C) = m(C_0)\, m(C \setminus C_0)$. Resumming the same convolution identity over $C \setminus C_0$ gives
$$
  \kappa(V) = \sum_{C_0 \ni \rho\ \text{connected}} m(C_0)\, \exp(\varphi_{C_0})(V \setminus C_0),
$$
where $\varphi_{C_0}(Q) = -\kappa(Q)$ if some position of $Q$ is joined to $C_0$, and $\varphi_{C_0}(Q) = 0$ otherwise.

*Item 2.* Let $\mathrm{PP}(V, \rho)$ be the set of pairs consisting of a spanning tree of $V$ in $G(v)$ rooted at $\rho$ and a subset of $V \setminus \{\rho\}$; its size is $t \cdot 2^{|V| - 1}$, where $t$ is the number of spanning trees. We show $|\kappa(V)| \le A^{|V|}\, |\mathrm{PP}(V, \rho)|$ by induction on $|V|$. In the cluster expansion, $|m(C_0)| \le A^{|C_0|}$ by item 1. The exponential $\exp(\varphi_{C_0})(V \setminus C_0)$ is a sum over partitions of $V \setminus C_0$ into blocks $Q$, each joined to $C_0$ at some position $z$. By the induction hypothesis each block satisfies $|\kappa(Q)| \le A^{|Q|}\, |\mathrm{PP}(Q, z)|$. Hanging the trees of the blocks from their attachment points in $C_0$ gives forests on $V \setminus C_0$ hanging from $C_0$, each with a marked subset. This bounds the exponential by $A^{|V \setminus C_0|}$ times the number of such marked forests. Finally, gluing a fixed spanning tree of $C_0$ under each forest gives a spanning tree of $V$ rooted at $\rho$. Marking also $C_0 \setminus \{\rho\}$ makes the map injective, since the marked set and the tree recover $C_0$. So the sum over $C_0$ of the forest counts is at most $|\mathrm{PP}(V, \rho)|$. For $V$ the whole word this is $|\kappa(v)| \le A^{s+1} \cdot 2^s\, t(v)$.

*Item 3.* A word together with a spanning tree of $G(v)$, written as a parent function towards position $0$, is determined by three things: the letter at position $0$, the parent of each of the other $s$ positions, and for each such position whether its letter is one less than, equal to or one more than its parent's letter. This gives an injection into a set of size $N\, (s + 1)^s\, 3^s$.

*Item 4.* By Proposition \ref{prop:markov-trace-cumulants-eventually-affine}, item 8, and $\kappa_r(S_0) = 0$, $\kappa_r(S_n) = \sum_{k < n} D_r(k)$. Here $D_r(k)$ is the sum of the joint cumulants of the words of length $r$ on $k + 1$ indices that use the top index $k$, and $D_r(k) = D_r(r - 1)$ for $k \ge r - 1$, by the same item. For $k \le r - 1$, items 2 and 3 with $s = r - 1$ and $N = k + 1 \le r$ give
$$
  |D_r(k)| \le 2^{r-1} A^r \sum_v t(v) \le 2^{r-1} A^r \cdot r \cdot r^{r-1}\, 3^{r-1} = r^r\, 6^{r-1} A^r ,
$$
and the same bound holds for larger $k$. Summing over $k < n$ gives $|\kappa_r(S_n)| \le n\, r^r\, 6^{r-1} A^r$. For $r \ge 2$, $r^2 \le 4^{r-1}$, so $r^r\, 6^{r-1} \le r^{r-2}\, 4^{r-1}\, 6^{r-1} = r^{r-2}\, 24^{r-1}$, which is item 4.
