**Idea.** Everything takes place in the field $K = \mathbb{Q}[x]/(P)$ with $P$ irreducible, where each shape is a fixed polynomial expression $z_j = Q_j(\theta)$ in the class $\theta$ of $x$. An identity in $K$ is a divisibility statement about polynomials over $\mathbb{Q}$, and that is both checkable exactly and blind to which complex root of $P$ is chosen. The number of tetrahedra enters only as the length of a product, and products of fractions compose one factor at a time.

**Step 1 — every root at once.** Let $F \in \mathbb{Q}[x]$ and suppose $F = C \cdot P$ for an explicit cofactor $C$ obtained by exact division. Then $F(t) = C(t) P(t) = 0$ for every $t \in \mathbb{C}$ with $P(t) = 0$. So an equation shown by exhibiting such a cofactor holds at the geometric root and at all its Galois conjugates alike, and no root of $P$ needs to be located. Which root is geometric — the one with all $\mathrm{Im}\, z_j > 0$ — is a separate question that this method does not touch.

**Step 2 — non-vanishing by Bézout.** Since $P$ is irreducible, $P$ and $Q_j$ are coprime as soon as $P \nmid Q_j$, and then there are $U, V \in \mathbb{Q}[x]$ with $U Q_j + V P = 1$. At a root $t$ of $P$ this gives $U(t) Q_j(t) = 1$, so $z_j \neq 0$. The same with $1 - Q_j$ gives $z_j \neq 1$. Thus each $z_j$ lies in $\mathbb{C} \setminus \{0, 1\}$, and the edge parameters $z_j$, $z_j' = 1/(1-z_j)$, $z_j'' = 1 - 1/z_j$ are defined and are units.

**Step 3 — cleared form equals product form, for any $n$.** For one tetrahedron and natural exponents $a, b, c$,
$$
z^a \Bigl(\frac{1}{1-z}\Bigr)^{b} \Bigl(\frac{z-1}{z}\Bigr)^{c} = \frac{z^a (z-1)^c}{(1-z)^b z^c},
$$
with denominator nonzero by Step 2. An edge equation multiplies such factors over the $n$ tetrahedra, and a product of quotients is the quotient of the products. So the edge equation $\prod_j z_j^{a_j} (z_j')^{b_j} (z_j'')^{c_j} = 1$ holds iff the numerator equals the denominator,
$$
\prod_j z_j^{a_j} (z_j - 1)^{c_j} = \prod_j (1 - z_j)^{b_j} z_j^{c_j},
$$
which is a polynomial identity in $\theta$, and Step 1 reduces it to a divisibility by $P$. Nothing in this argument depends on $n$: the product over $n$ factors is unfolded one factor at a time, so $14$ tetrahedra are handled exactly as $2$.

**Step 4 — cusp equations.** A cusp equation is $\prod_k w_k^{e_k} = 1$ with $e_k \in \mathbb{Z}$, each $w_k$ an edge parameter. All $w_k$ are units by Step 2, so multiplying both sides by $\prod_{e_k < 0} w_k^{-e_k}$ is reversible, and the equation is equivalent to $\prod_{e_k > 0} w_k^{e_k} = \prod_{e_k < 0} w_k^{-e_k}$, in which every exponent is a natural number. Clearing denominators as in Step 3 then gives a polynomial identity of exactly the edge type.

**Step 5 — the listed triangulations.** For each manifold in the list, the edge exponents are the integer gluing matrix of its ideal triangulation \cite{thurston1978,neumann-zagier1985}, and for each edge the difference of the two sides of the cleared identity was divided by $P$ exactly, giving the cofactor $C$ of Step 1; the non-vanishing of Step 2 was certified by explicit $U, V$. By Steps 1–3 the whole edge system then holds at every root of $P$. For $10_{100}$ this is fourteen cleared identities over a degree-$14$ field, each closed by its cofactor. Each check is a finite exact computation in $\mathbb{Q}[x]$ and can be repeated by polynomial division.

**What the argument leaves open.** Step 4 shows that each cusp equation reduces to an identity of the edge type, so it can be certified the same way; per-manifold cusp certificates are not part of the theorem. Because Step 1 holds at every root, flat or real shapes satisfy the same equations; hyperbolicity requires $\mathrm{Im}\, z_j > 0$ at a chosen root, which is exactly what the [trefoil's flat solution](#thm:gluing-equations-do-not-detect-hyperbolicity) shows the equations alone cannot supply. ∎
