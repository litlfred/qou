Both identities are $2 \times 2$ multiplications in which the off-diagonal entries cancel and the diagonal collapses to a scalar; the only input beyond the ring axioms is $q \cdot q^{-1} = 1$, which turns $h = q - q^{-1}$ into the quantum integer $[2]_q$ through $h^2 + 4 = [2]_q^2$.

**(i)** Direct multiplication.  With $h = q - q^{-1}$:

$$
  \begin{pmatrix} h & 1 \\ 1 & 0 \end{pmatrix}
  \begin{pmatrix} 0 & 1 \\ 1 & -h \end{pmatrix}
  =
  \begin{pmatrix} h \cdot 0 + 1 \cdot 1 & h \cdot 1 + 1 \cdot (-h) \\
  1 \cdot 0 + 0 \cdot 1 & 1 \cdot 1 + 0 \cdot (-h) \end{pmatrix}
  =
  \begin{pmatrix} 1 & 0 \\ 0 & 1 \end{pmatrix}.
$$

The $(0,1)$ entry vanishes: $h + (-h) = 0$.
The reverse product $T_{nn} \cdot T_{pp}$ is identical by
the same computation.

This is the :refterm[transfer matrix]{#transfer-matrix-operator} expression of the Hecke
relation: $T_{pp}$ encodes $\sigma$ (crossing coefficient
$d = 0$) and $T_{nn}$ encodes $\sigma^{-1}$ (coefficient
$d = -h$), so $T_{pp} \cdot T_{nn} = \sigma \cdot \sigma^{-1} = \mathbf{1}$.

**(ii)** The matrix $T_{pn}$ has the half-integer entries $\pm h/2$, so the computation is cleanest on the integral matrix $2T_{pn}$, which lies in $\mathrm{M}_2(\mathbb{Z}[q^{\pm 1}])$:

$$
  \begin{pmatrix} h & 2 \\ 2 & -h \end{pmatrix}^2
  =
  \begin{pmatrix} h^2 + 4 & 2h - 2h \\ 2h - 2h & 4 + h^2 \end{pmatrix}
  =
  (h^2 + 4)\, I .
$$

The off-diagonal entries cancel for the same reason as in (i): the two diagonal entries of $2T_{pn}$ are negatives of each other, so the products through the off-diagonal $2$ meet with opposite signs. The diagonal is the single scalar $h^2 + 4$, and this is where $q$ being a unit enters:

$$
  h^2 + 4 = q^2 - 2qq^{-1} + q^{-2} + 4 = q^2 + 2 + q^{-2} = (q + q^{-1})^2 = [2]_q^2 ,
$$

using $qq^{-1} = 1$ twice. So $(2T_{pn})^2 = [2]_q^2\, I$ holds over $\mathbb{Z}[q^{\pm 1}]$ with no division. Dividing by $4$, which requires $2$ to be invertible (that is, working over $\mathbb{Z}[\tfrac12][q^{\pm 1}]$, where $T_{pn}$ itself lives), gives

$$
  T_{pn}^2 = \frac{[2]_q^2}{4}\, I . \qquad\square
$$
