The formula is a restriction argument: an irreducible representation of a larger Hecke algebra, restricted to the copy of $H_3$ on the first three strands, splits into the three irreducibles of $H_3$ with multiplicities given by skew tableau counts, and characters add over direct sums. The base characters are then explicit $2 \times 2$ computations in the seminormal form, all reduced to the trace of the single matrix $T_1 T_2^{-1}$.

**Restriction.** The braid $K$ lives in $H_3(R, q)$ (generators $T_1, T_2$). The
representation $\rho_\lambda$ of $H_k(R, q)$ restricts to $H_3(R, q)$
via the standard inclusion $H_3(R, q) \hookrightarrow H_k(R, q)$
on the first two generators. Restricting one step at a time, from $H_j$ to $H_{j-1}$, removes one box of the diagram in every possible way (the Hoefsmit branching rule), so after $k-3$ steps the copies of $\rho_\mu$, $\mu \vdash 3$, are counted by the saturated chains from $\mu$ to $\lambda$ in Young's lattice:

$$
  \rho_\lambda \!\downarrow_{H_3}
  = \bigoplus_{\mu\,\vdash\,3} f^{\lambda/\mu} \cdot \rho_\mu .
$$

The trace of $K$ on a direct sum is the sum of its traces on the summands, which is the displayed formula.

**Base characters.** In the two one-dimensional channels $T_1$ and $T_2$ act by the same scalar, $q$ in $[3]$ and $-q^{-1}$ in $[1^3]$, so $T_1 T_2^{-1}$ acts by $1$, and so does any word of total exponent sum zero, in particular every power of $T_1 T_2^{-1}$. This gives $\chi^{\mathrm{sym}} = \chi^{\mathrm{alt}} = 1$ for all three rows, and the identity braid has standard character $\dim \rho_{[2,1]} = 2$.

In the standard channel $[2{,}1]$ the Hoefsmit matrices are $T_1 = \mathrm{diag}(q, -q^{-1})$ and $T_2$ with diagonal entries $\alpha = -1/(q^3{+}q)$ and $\gamma = q^3/(q^2{+}1)$. Its off-diagonal entries can be taken to be $1$ and $1 + \alpha\gamma$, so that $\det T_2 = -1$. The two diagonal entries are forced: $\alpha + \gamma = q - q^{-1}$ makes the eigenvalues of $T_2$ equal to $q$ and $-q^{-1}$, and the particular split between $\alpha$ and $\gamma$ is what makes $T_1T_2T_1 = T_2T_1T_2$ hold. Only $q$, $q^{-1}$ and $(1+q^2)^{-1}$ appear, so the computation works in any commutative ring where $q$ and $1 + q^2$ are units. Put $M = T_1 T_2^{-1}$ and $h = q - q^{-1}$. The quadratic relation $T_2^2 = h T_2 + 1$ gives $T_2^{-1} = T_2 - h$, hence

$$
  \mathrm{tr}(M) = \mathrm{tr}(T_1 T_2) - h\,\mathrm{tr}(T_1).
$$

With $T_1$ diagonal only the diagonal of $T_2$ enters: $\mathrm{tr}(T_1 T_2) = q\alpha - q^{-1}\gamma = -\frac{1}{q^2+1} - \frac{q^2}{q^2+1} = -1$, and $\mathrm{tr}(T_1) = q - q^{-1} = h$. So $t := \mathrm{tr}(M) = -1 - h^2 = 2 - [3]_q$, using $[3]_q = q^2 + 1 + q^{-2} = h^2 + 3$.

Both $T_1$ and $T_2$ have eigenvalues $q$ and $-q^{-1}$, so each has determinant $-1$ and $\det M = 1$. The Cayley–Hamilton relation $M^2 = tM - 1$ then gives the Chebyshev recurrence $\mathrm{tr}(M^{j+1}) = t\,\mathrm{tr}(M^j) - \mathrm{tr}(M^{j-1})$, starting from $\mathrm{tr}(M^0) = 2$ and $\mathrm{tr}(M) = t$.

*Figure-eight.* $4_1$ is the closure of $M^2 = (T_1 T_2^{-1})^2$, so its standard character is

$$
  \mathrm{tr}(M^2) = t^2 - 2 = (2 - [3]_q)^2 - 2 .
$$

*Borromean rings.* $B_3$ is the closure of $M^3 = (T_1 T_2^{-1})^3$, and one more step of the recurrence gives

$$
  \mathrm{tr}(M^3) = t\,(t^2 - 2) - t = t\,(t^2 - 3)
  = (2 - [3])\,([3]^2 - 4[3] + 1),
$$

since $t^2 - 3 = [3]^2 - 4[3] + 1$. These are the entries of the table. $\square$
