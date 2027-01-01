**Split clusters carry nothing.** Let $S = A \cup B$ with $A$ and $B$ nonempty, disjoint and apart. Every $T \subseteq S$ is $P \cup Q$ for exactly one pair $P \subseteq A$, $Q \subseteq B$, and $|S \setminus T| = |A \setminus P| + |B \setminus Q|$. Heredity makes $P$ and $Q$ apart, so separability gives $O(T) = O(P) + O(Q)$. The cell term therefore factors as

$$
\varphi_O(S) \;=\; \varphi_O(A) \sum_{Q \subseteq B} (-1)^{|B \setminus Q|} \;+\; \Bigl(\sum_{P \subseteq A} (-1)^{|A \setminus P|}\Bigr)\, \varphi_O(B),
$$

and both alternating sums vanish because $A$ and $B$ are nonempty. The empty cluster has $\varphi_O(\varnothing) = O(\varnothing) = 0$. So every non-connected cluster has cell term $0$, and the expansion of the exhaustiveness theorem keeps only connected clusters.

**Conversely**, suppose the cell terms vanish off connected clusters, and let $A$ and $B$ be disjoint and apart. A connected $S \subseteq A \cup B$ lies inside $A$ or inside $B$. Otherwise $S \cap A$ and $S \cap B$ would be nonempty, disjoint and, by heredity, apart, and $S$ would split. It cannot lie in both, being nonempty. So the connected sub-clusters of $A \cup B$ are those of $A$ together with those of $B$, and summing cell terms gives $O(A \cup B) = O(A) + O(B)$. Also $O(\varnothing) = \varphi_O(\varnothing) = 0$, because the empty cluster is not connected.

**Shape.** A relabelling $g$ of the sites induces a bijection $T \mapsto g(T)$ from the subsets of $S$ to those of $g(S)$ that preserves $|S \setminus T|$. If $O$ is invariant, the two defining sums agree term by term.
