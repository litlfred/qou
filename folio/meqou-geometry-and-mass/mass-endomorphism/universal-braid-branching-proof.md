The formula is a restriction argument: an irreducible representation of a larger Hecke algebra, restricted to the copy of $H_3$ on the first three strands, splits into the three irreducibles of $H_3$ with multiplicities given by skew tableau counts, and characters add over direct sums. The base characters then need only three numbers for each irreducible of $H_3$, because the relations of $H_3$ and the cyclicity of the trace reduce every word to $1$, $T_1$ and $T_1 T_2$.

**Restriction.** The braid $K$ lives in $H_3(R, q)$ (generators $T_1, T_2$). The
representation $\rho_\lambda$ of $H_k(R, q)$ restricts to $H_3(R, q)$
via the standard inclusion $H_3(R, q) \hookrightarrow H_k(R, q)$
on the first two generators. Restricting one step at a time, from $H_j$ to $H_{j-1}$, removes one box of the diagram in every possible way. In [Hoefsmit's basis](#meqou-foundations:prop:hoefsmit-seminormal-form) this can be seen directly. The generators of $H_{j-1}$ exchange only entries smaller than $j$, so they never move the box that holds $j$. The tableaux with $j$ in a fixed corner therefore span a submodule; deleting that corner identifies them with the standard tableaux of the smaller shape, and the matrix entries do not change, because they depend only on the contents of the boxes being exchanged. So after $k-3$ steps the copies of $\rho_\mu$, $\mu \vdash 3$, are counted by the saturated chains from $\mu$ to $\lambda$ in Young's lattice:

$$
  \rho_\lambda \!\downarrow_{H_3}
  = \bigoplus_{\mu\,\vdash\,3} f^{\lambda/\mu} \cdot \rho_\mu .
$$

The trace of $K$ on a direct sum is the sum of its traces on the summands, which is the displayed formula.

**Base characters.** Let $\tau$ be a trace function on $H_3(R, q)$, that is, a linear form with $\tau(xy) = \tau(yx)$, and put $h = q - q^{-1}$. The relation $T_i^2 = h T_i + 1$ shortens any word with a repeated letter, the braid relation $T_1 T_2 T_1 = T_2 T_1 T_2$ creates such a repetition in every longer alternating word, and cyclicity lets a letter move from one end of a word to the other. Applying $\tau$ to the two sides of the braid relation gives $h\,\tau(T_1T_2) + \tau(T_2) = h\,\tau(T_1T_2) + \tau(T_1)$, so $\tau(T_1) = \tau(T_2)$. Hence $\tau$ is determined by

$$
  a = \tau(1), \qquad b = \tau(T_1), \qquad c = \tau(T_1 T_2).
$$

Put $M = T_1 T_2^{-1} = T_1 T_2 - h T_1$. Expanding $M^2$ gives four words, with

$$
  \tau(T_1^2) = hb + a, \qquad
  \tau(T_1 T_2 T_1) = \tau(T_1^2 T_2) = hc + b, \qquad
  \tau(T_1 T_2 T_1 T_2) = \tau(T_1^3 T_2) = h(hc + b) + c .
$$

The eight words of $M^3$ reduce in the same way; the longest one uses $(T_1T_2)^3 = (T_1T_2T_1)^2$. Collecting terms,

$$
  \tau(M^2) = (1 - h^2)\,c + (h^3 - h)\,b + h^2 a, \qquad
  \tau(M^3) = h^4 c - h^5 b + (1 - h^4)\,a .
$$

It remains to read $a$, $b$, $c$ off the seminormal form, where $T_1$ is diagonal, so that only the diagonal of $T_2$ enters $c$.

- *Shape $[3]$.* Both generators act by $q$, so $(a, b, c) = (1, q, q^2)$. Since $hq = q^2 - 1$, both formulas give $1$.
- *Shape $[1^3]$.* Both generators act by $-q^{-1}$, so $(a, b, c) = (1, -q^{-1}, q^{-2})$. Since $hq^{-1} = 1 - q^{-2}$, both formulas give $1$.
- *Shape $[2{,}1]$.* Here $T_1 = \mathrm{diag}(q, -q^{-1})$, and $T_2$ has diagonal entries $\alpha = -1/(q^3{+}q)$ and $\gamma = q^3/(q^2{+}1)$. So $a = 2$, $b = h$ and $c = q\alpha - q^{-1}\gamma = -\frac{1}{q^2+1} - \frac{q^2}{q^2+1} = -1$.

The first two shapes agree with a direct argument: there $T_1$ and $T_2$ act by the same scalar, so $M$ acts by $1$. For the third, put $t = 2 - [3]_q$, which equals $-1 - h^2$ because $[3]_q = q^2 + 1 + q^{-2} = h^2 + 3$.

*Figure-eight.* $4_1$ is the closure of $M^2$, so its standard character is

$$
  \tau(M^2) = -(1 - h^2) + (h^4 - h^2) + 2h^2 = h^4 + 2h^2 - 1 = t^2 - 2 = (2 - [3]_q)^2 - 2 .
$$

*Borromean rings.* $B_3$ is the closure of $M^3$, so its standard character is

$$
  \tau(M^3) = -h^4 - h^6 + 2(1 - h^4) = 2 - 3h^4 - h^6 = t\,(t^2 - 3)
  = (2 - [3])\,([3]^2 - 4[3] + 1),
$$

since $t^2 - 3 = [3]^2 - 4[3] + 1$. The two values are the Chebyshev traces $\mathrm{tr}(M^2)$ and $\mathrm{tr}(M^3)$ of a $2 \times 2$ matrix with $\det M = 1$ and $\mathrm{tr}(M) = t$. Finally, the identity braid has character $a = 1, 2, 1$ on the three shapes. These are the entries of the table.

*Components.* The closure of a braid has one component for each cycle of the permutation of its strands. The permutation of $\sigma_1\sigma_2^{-1}$ is a cycle of length $3$. Its square is again a cycle of length $3$, so the closure of $(\sigma_1\sigma_2^{-1})^2$ is a knot. Its cube is the identity, so the closure of $(\sigma_1\sigma_2^{-1})^3$ has three components, as has the closure of the identity braid. $\square$
