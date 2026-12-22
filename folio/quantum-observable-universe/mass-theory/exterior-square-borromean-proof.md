Write a 2-tensor on $\mathbb{C}^{n}$ as an array $f(i,j)$. Then $\Lambda^2 \mathbb{C}^n$ is the space of skew arrays, $f(i,j) = -f(j,i)$: it is spanned by the wedges $(v\wedge w)(i,j) = v_i w_j - v_j w_i$, and a permutation $\sigma$ acts by $(\sigma f)(i,j) = f(\sigma^{-1} i, \sigma^{-1} j)$, which sends $v \wedge w$ to $\sigma v \wedge \sigma w$. Think of a skew array as a flow on the complete graph on $n$ vertices: $f(i,j)$ is the flow along the edge from $i$ to $j$.

**Step 1: the splitting.** There are two natural kinds of flow. A *gradient* flow $(\operatorname{grad} h)(i,j) = h_i - h_j$ comes from a potential $h$; a *divergence-free* flow has $\sum_j f(i,j) = 0$ at every vertex $i$. The divergence-free flows are exactly $\Lambda^2 V_{\mathrm{std}}$: a skew array whose rows sum to zero has rows (and so columns) in $V_{\mathrm{std}}$, and such arrays are spanned by the wedges of standard vectors (each triangle flow below is $(\delta_a - \delta_c)\wedge(\delta_b - \delta_c)$, and triangles span). For a potential $h \in V_{\mathrm{std}}$ the divergence of $\operatorname{grad} h$ at $i$ is $n h_i - \sum_j h_j = n h_i$. Two consequences follow.

- A flow that is both a gradient of $h \in V_{\mathrm{std}}$ and divergence-free has $n h_i = 0$ for all $i$, so $h = 0$. Hence $\operatorname{grad}$ is injective on $V_{\mathrm{std}}$ and the two subspaces meet only in $0$.
- Any skew $f$ splits as $f = \operatorname{grad} h + (f - \operatorname{grad} h)$ with $h_i = \tfrac1n \sum_j f(i,j)$. Here $h \in V_{\mathrm{std}}$ because the total $\sum_{i,j} f(i,j)$ of a skew array is zero, and the remainder is divergence-free by the formula above.

Since $\operatorname{grad}(\sigma h) = \sigma \operatorname{grad}(h)$, both subspaces are $S_n$-stable and $\operatorname{grad} : V_{\mathrm{std}} \to \Lambda^2 \mathbb{C}^n$ is an equivariant isomorphism onto the first. This gives $\Lambda^2 V_{\mathrm{nat}} \cong V_{\mathrm{std}} \oplus \Lambda^2 V_{\mathrm{std}}$ as representations; this is the discrete Hodge decomposition of flows on the complete graph.

**Step 2: $\Lambda^2 V_{\mathrm{std}}$ is irreducible.** The key objects are the triangle flows $t_{abc}$, one unit around the oriented triangle $a \to b \to c \to a$, and the circulation $\operatorname{circ}_{abc}(f) = f(a,b) + f(b,c) + f(c,a)$ of a flow around that triangle. Let $W$ be a nonzero $S_n$-stable subspace of divergence-free flows.

1. *Some circulation is nonzero.* If every circulation of a divergence-free $f$ vanished, summing $f(a,i) + f(i,j) + f(j,a) = 0$ over $a$ would give $n\,f(i,j) = 0$, because the row and column sums vanish. So a nonzero $w \in W$ has $\operatorname{circ}_{abc}(w) \neq 0$ for some $a,b,c$, which are then distinct.
2. *Extracting a triangle.* Sum the six relabellings of $w$ by permutations of $\{a,b,c\}$, each with its sign. On an edge disjoint from $\{a,b,c\}$ the six terms cancel because the signs add to zero. On an edge from one of $a,b,c$ to an outside vertex each value appears twice with opposite signs. On the triangle's own edges they add up to $2\operatorname{circ}_{abc}(w)$. The signed sum lies in $W$ and equals $2\operatorname{circ}_{abc}(w)\, t_{abc}$, so $t_{abc} \in W$.
3. *All triangles.* Permutations send $t_{abc}$ to $t_{\sigma a, \sigma b, \sigma c}$, and three transpositions carry any ordered triple of distinct points to any other. So every triangle flow lies in $W$.
4. *Triangles span.* For any divergence-free $f$ and any base vertex $a$, $\sum_{b,c} f(b,c)\, t_{abc} = 2f$. The edges not at $a$ contribute $f(i,j) - f(j,i) = 2f(i,j)$, and the edges at $a$ contribute only row and column sums, which vanish. Hence $W$ contains every divergence-free flow.

**Step 3: $V_{\mathrm{std}}$ is irreducible.** The same idea in one degree lower: for a nonzero $v$ with $\sum_i v_i = 0$, some $v_a \neq v_b$, and $v - (a\,b)\,v = (v_a - v_b)(\delta_a - \delta_b)$. So a stable subspace containing $v$ contains $\delta_a - \delta_b$, hence every $\delta_x - \delta_y$, and these span $V_{\mathrm{std}}$ because $v = \sum_x v_x (\delta_x - \delta_a)$.

**Step 4: dimensions.** A skew array on $\{1,\dots,10\}$ is determined by its values on the $\binom{10}{2} = 45$ pairs $i<j$, and these values can be chosen freely. A vector of $V_{\mathrm{std}}$ is determined by its first 9 coordinates, since the last is minus their sum. A divergence-free flow on 10 vertices is determined by its restriction to the first 9 vertices. That restriction is an arbitrary skew array on 9 vertices, because the zero row sums force the last row and column. So the dimensions are $45$, $9$ and $\binom{9}{2} = 36$, and since $9 \neq 36$ the two irreducible summands are not isomorphic.

Steps 1–4 hold over any commutative domain of characteristic 0, with the one division step needing nonzero scalars to be invertible, and specialise to $n = 10$ over $\mathbb{C}$.

**Step 5: the labels.** Write $M^{\mu}$ for the space spanned by the tabloids of shape $\mu$ and $S^{\mu} \subseteq M^{\mu}$ for the Specht module, spanned by the polytabloids $e_t = \sum_{\pi} \operatorname{sgn}(\pi)\,\{\pi t\}$, the sum running over the permutations that preserve the columns of $t$. For the hook $(9,1)$ a tabloid is fixed by the one label $x$ in its second row, so $\{t\} \mapsto \delta_x$ identifies $M^{(9,1)}$ with $\mathbb{C}^{10}$, equivariantly. If $a$ and $b$ fill the first column of $t$, then $e_t \mapsto \delta_b - \delta_a$. So $S^{(9,1)}$ lands in $V_{\mathrm{std}}$, injectively, and its image is a nonzero stable subspace of an irreducible, hence all of $V_{\mathrm{std}}$.

For $(8,1,1)$ a tabloid is fixed by the labels $b$ and $c$ of its second and third rows; send it to $\delta_b \wedge \delta_c$. This map is equivariant, and a polytabloid with first column $a, b, c$ goes to the triangle flow $t_{abc}$. Two facts give this without listing the column permutations. First, the transposition $(a\,c)$ preserves the columns and fixes $b$, so the terms of the signed sum cancel in pairs at every vertex, and the image is divergence-free. Second, a column-preserving permutation that fixes $b$ and $c$ is the identity, so the $(b,c)$ entry of the image is $1 - (-1) = 2 \neq 0$. The image of $S^{(8,1,1)}$ is then a nonzero stable subspace of $\Lambda^2 V_{\mathrm{std}}$, hence all of it. The kernel on $S^{(8,1,1)}$ is a stable subspace that misses $e_t$; because a Specht module is irreducible in characteristic 0 \cite{james1984representation}, the kernel is $0$. Both arguments hold for every hook $(n-1,1)$ and $(n-2,1,1)$ over a field of characteristic 0, the case $k = 1, 2$ of \cite[Ex. 4.6]{fulton-harris1991}. $\square$

**Remarks (not part of the proof).**

**Corollary (Borromean interpretation).**
*The integer $45$ in the $\alpha_{EM}$ formula
([alpha-em-categorical-trace](#rem:alpha-em-categorical-trace))
counts unordered pairs of the $10$ strands in $V_{\mathrm{nat}}$.
This is the **dimension of the strand-pair coupling representation**
— precisely the algebraic shadow of the Borromean linking
([borromean-baryon-interpretation](#rem:borromean-baryon-interpretation))
where each pair of three strands forms a Borromean cycle.*

**Origin of $V_{\mathrm{nat}}^{10}$.**

The :refterm[atomic braid]{#atomic-braid} for a 4-nucleon system (e.g. $^4$He) lives on $3 \cdot 4 = 12$
strands; for a 3-nucleon system on $9$.  The "10" comes from the
**combined leptonic + baryonic strand structure**: 9 quark strands
(3 nucleons $\times$ 3 quarks) + 1 lepton strand $\to$ 10 total.
The pair-count $\binom{10}{2} = 45$ then enumerates all
strand-strand couplings, including **lepton-quark crossings** which
mediate the EM coupling.
