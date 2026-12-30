Write $M$ for the character matrix whose rows are the torus knots $T_{r_i, s_i}$, written with coprime $2 \leq r_i < s_i$ so that $r_i$ is the number of strands, with $r_i \in \{2, 3\}$ and available at a given genus and whose columns are the five irreducibles of $H_2(q) \oplus H_3(q)$. Here $q$ is an element of a field with $q^4 \neq 1$ and $q^6 \neq 1$; an indeterminate $q$ and a real $q > 1$ satisfy this. The argument below is step (iii) of the proof of [the cohomological embedding](#prop:cohomological-embedding).

A torus knot $T_{r,s}$ is the closure of a braid word on $r$ strands, so its evaluation is supported in the $H_r(q)$ columns alone: a row with $r_i = 2$ vanishes on the three $H_3(q)$ columns, and a row with $r_i = 3$ vanishes on the two $H_2(q)$ columns. So $M$ is block-diagonal, and rank is additive over the blocks. Each block is bounded by the smaller of its two dimensions, giving

$$
\mathrm{rank}(M) \;\leq\; \min(\#\{i : r_i = 2\},\, 2) \;+\; \min(\#\{i : r_i = 3\},\, 3).
$$

At $g = 4$ there are four rows with $r_i = 2$ and two with $r_i = 3$, so the bound reads $2 + 2 = 4$. The rank is therefore at most $4$, and this holds for every $q$. It is a statement about the support pattern, not about the values of the characters, so no choice of $q$ and no appeal to $q$ avoiding a root of unity can raise it.

The bound is met with equality at $g = 4$, and the ranks by genus are $1, 2, 3, 4, 4, 5, 5$ at $g = 1, \dots, 7$. To see this for every $g \geq 1$, compute the entries. The $H_2(q)$ entries of $T_{2,s}$ are $q^s$ and $(-q^{-1})^s$. The rows $s = 3$ and $s = 5$ have determinant $q^2 - q^{-2}$, which is not zero because $q^4 \neq 1$. So this block has rank $\min(g, 2)$.

The $H_3(q)$ entries of $T_{3,s}$ are $q^{2s}$, $-1$ and $q^{-2s}$. The middle entry is the trace on the two-dimensional representation. There the braid $\sigma_0\sigma_1$ has trace $-1$ and cube $1$, so its powers prime to $3$ all have trace $-1$. With $x = q^2$, the rows $s = 4, 5, 7$ have determinant

$$
\frac{(x-1)^3 (x+1)(x^2+x+1)}{x^3},
$$

which is not zero. So this block has full rank at the number of its rows up to three. Reaching rank $5$ needs a third row with $r_i = 3$, i.e. a third torus knot $T_{3,s}$; the first three are $T_{3,4}$, $T_{3,5}$, $T_{3,7}$ of genus $3$, $4$, $6$, so the rank is $5$ exactly when $g \geq 6$.

**This does not fix the genus at $6$ or at $4$.** At $g = 6$ the restriction to $r \in \{2, 3\}$ lapses, because $T_{4,5}$ has genus $6$ and so $H_4(q)$ enters with five further irreducibles; the target dimension moves from $5$ to $10$ and the criterion is again unmet. Now apply the criterion self-consistently: at genus $g$ take every strand number that occurs, and ask that the knots of genus at most $g$ span the functions on the irreducibles of all these algebras. The strand number $r$ occurs exactly when $r(r-1) \leq 2g$. The criterion is met at $g = 2$, where only $H_2(q)$ occurs and $T_{2,3}$, $T_{2,5}$ span its two characters. It is met at no other $g \geq 1$, whatever the values of the characters are:

- At $g = 1$ there is one knot for two irreducibles.
- For $g \geq 3$ let $R$ be the largest strand number that occurs, so that $R(R-1) \leq 2g < R(R+1)$. For $R = 3$ only $s = 4, 5$ are possible, two knots for the three irreducibles of $H_3(q)$. For $R \geq 4$ the bound $(R-1)(s-1) \leq 2g < R(R+1)$ gives $s \leq R + 3$, so there are at most three knots. But $H_R(q)$ has at least four irreducibles, one for each of the partitions $(R)$, $(R-1,1)$, $(R-2,2)$, $(R-2,1,1)$.

So the self-consistent criterion singles out genus two, not four.

**Scope.** This is a structural exclusion of one *route*, with a named invariant: rank subadditivity over a block decomposition. It says nothing about whether the genus is $4$; two other routes to $g = 4$ are untouched by it. What it excludes is the use of *this* criterion as the step that derives the genus from the algebra.
