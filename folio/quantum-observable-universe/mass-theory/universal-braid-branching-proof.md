The formula is a restriction argument: an irreducible representation of a larger Hecke algebra, restricted to the copy of $H_3$ on the first three strands, splits into the three irreducibles of $H_3$ with multiplicities given by skew tableau counts, and characters add over direct sums. The base characters are then explicit $2 \times 2$ computations in the seminormal form.

The braid $K$ lives in $H_3(R, q)$ (generators $T_1, T_2$).  The
representation $\rho_\lambda$ of $H_k(R, q)$ restricts to $H_3(R, q)$
via the standard inclusion $H_3(R, q) \hookrightarrow H_k(R, q)$
(using the first two generators).  The branching rule gives:

$$
  \rho_\lambda \!\downarrow_{H_3}
  = \bigoplus_{\mu\,\vdash\,3} f^{\lambda/\mu} \cdot \rho_\mu
$$

Taking characters and using additivity yields the formula.

**Base characters (symbolic proofs).**

*The commutator word.*
Consider $T_1 T_2^{-1} T_1^{-1} T_2$, the commutator $[T_1, T_2^{-1}]$.
In the symmetric and alternating channels ($\dim = 1$), the eigenvalue
products are $q \cdot q^{-1} \cdot q^{-1} \cdot q = 1$ and
$(-q^{-1})(-q)(-q)(-q^{-1}) = 1$ respectively.

In the standard channel $[2{,}1]$ ($\dim = 2$), the Hoefsmit matrices
give $T_1 = \mathrm{diag}(q, -q^{-1})$ and $T_2$ with entries
$\alpha = -1/(q^3{+}q)$, $\gamma = q^3/(q^2{+}1)$.  Direct computation:

$$
  \mathrm{tr}(T_1 T_2^{-1} T_1^{-1} T_2)
  = \alpha^2 - h\alpha + \gamma^2 - h\gamma
    - (q^2 + q^{-2})(\alpha\gamma + 1)
$$

From the Hoefsmit entries,
$\alpha + \gamma = \dfrac{q^4 - 1}{q(q^2+1)} = q - q^{-1} = h$ and
$\alpha\gamma = -\dfrac{q^2}{(q^2+1)^2} = -\dfrac{1}{[3]+1}$, since
$[3] + 1 = q^2 + 2 + q^{-2} = (q^2+1)^2/q^2$. With these, the trace simplifies to:

$$
  = -\alpha\gamma(1 + [3]) - ([3] - 1)
  = \frac{1+[3]}{[3]+1} - [3] + 1
  = 2 - [3]_q
  \qquad\square
$$

*The factor $T_1 T_2^{-1}$.* Both the figure-eight and the Borromean words are built from $M = T_1 T_2^{-1}$, so its standard character is computed first. The quadratic relation gives $T_2^{-1} = T_2 - h$, hence $\mathrm{tr}(M) = \mathrm{tr}(T_1 T_2) - h\,\mathrm{tr}(T_1)$. With $T_1$ diagonal, $\mathrm{tr}(T_1 T_2) = q\alpha - q^{-1}\gamma = -\frac{1}{q^2+1} - \frac{q^2}{q^2+1} = -1$, and $\mathrm{tr}(T_1) = h$, so $\mathrm{tr}(M) = -1 - h^2 = 2 - [3]_q$. Since $\det T_1 = \det T_2 = -1$, $M$ has determinant $1$, so the powers of $M$ obey the Chebyshev recurrence $\mathrm{tr}(M^{k+1}) = t\,\mathrm{tr}(M^k) - \mathrm{tr}(M^{k-1})$ with $t = \mathrm{tr}(M)$.

The figure-eight is the closure of $M^2 = (T_1 T_2^{-1})^2$, whose standard character is $t^2 - 2 = (2 - [3]_q)^2 - 2$. The value $2 - [3]_q$ computed above for the commutator word $T_1 T_2^{-1} T_1^{-1} T_2$ equals $\mathrm{tr}(M)$, not $\mathrm{tr}(M^2)$. The two standard characters differ, so the commutator word is not conjugate to $M^2$, and the value $2 - [3]_q$ is the standard character of the commutator word rather than of the figure-eight braid.

*Borromean.*
$B_3 = (T_1 T_2^{-1})^3 = M^3$, and the Chebyshev recurrence gives:

$$
  \mathrm{tr}(M^3) = t^3 - 3t
  = (2 - [3])^3 - 3(2 - [3])
  = -([ 3] - 2)([3]^2 - 4[3] + 1)
$$

*Formal asymptotic content. The per-level q-deformed Wedderburn
weight has $\ordw(\text{per-level weight}) = -2\,\ordw([2]_q)$ in the surreal
valuation.* $\square$
