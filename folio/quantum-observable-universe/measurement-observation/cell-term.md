Let $O$ assign a value in an abelian group to every finite cluster $S$ of sites, with $O(\varnothing)$ allowed to be anything. The **:defterm[cell term]{#cell-term}** of $O$ on $S$ is the Möbius cumulant

$$
\varphi_O(S) \;=\; \sum_{T \subseteq S} (-1)^{|S \setminus T|}\, O(T).
$$

Fix a relation *apart* between disjoint clusters that is **hereditary**: if $A$ and $B$ are apart, so are any $A' \subseteq A$ and $B' \subseteq B$. For nucleons on a lattice, $A$ and $B$ are apart when no site of $A$ is adjacent to a site of $B$. For the components of a link, they are apart when a sphere separates the sublinks they span. A cluster is **:defterm[connected]{#connected-cluster}** when it is nonempty and does not split as the union of two nonempty apart parts. An observable is **:defterm[separable]{#separable-observable}** when $O(\varnothing) = 0$ and $O(A \cup B) = O(A) + O(B)$ for disjoint apart clusters $A$ and $B$.

A multiplicative observable, such as a link invariant under split union, is read in its group of units. Its cell term is then the cell factor $\psi_O(S) = \prod_{T \subseteq S} O(T)^{(-1)^{|S \setminus T|}}$, and no logarithm is taken.
