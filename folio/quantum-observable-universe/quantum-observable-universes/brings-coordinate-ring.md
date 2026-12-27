Bring's curve $\mathcal{B} \subset \mathbb{P}^4$ is the complete intersection

$$
\mathcal{B}
=  V\!\bigl(
  \textstyle\sum x_i,
  \textstyle\sum x_i^2,
  \textstyle\sum x_i^3
\bigr)
\subset \mathbb{P}^4,
$$

where $[x_0 : x_1 : x_2 : x_3 : x_4]$ are homogeneous coordinates.

The :defterm[non-commutative coordinate ring]{#brings-coordinate-ring} of $\mathcal{B}$ is the quotient

$$
\mathcal{O}_q(\mathcal{B})
=  \mathcal{O}_q(\mathbb{P}^4) \big/
\bigl(
  \textstyle\sum x_i,
  \textstyle\sum x_i^2,
  \textstyle\sum x_i^3
\bigr),
$$

where $\mathcal{O}_q(\mathbb{P}^4)$ is the quantum polynomial ring with relations $x_i x_j = q x_j x_i$ for $i < j$.

At $q = 1$, when $6$ is invertible, this is the homogeneous coordinate ring of $\mathcal{B}$, the ring of the cone over the curve. (In characteristic $2$ or $3$ the power sums are dependent, and the elementary symmetric polynomials $e_1, e_2, e_3$ take their place.) For most other $q$ it is not the ring of any curve: by [the collapse proposition](#prop:brings-coordinate-ring-collapse) it is a finite module once $q$, $1 - q$ and $1 + q$ are invertible.
