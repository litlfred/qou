Both identities are the Hecke relation written in :refterm[transfer matrix]{#transfer-matrix-operator} form. $T_{pp}$ encodes the crossing $\sigma$ (crossing coefficient $d = 0$) and $T_{nn}$ encodes $\sigma^{-1} = \sigma - h$ (coefficient $d = -h$), so (i) is $\sigma \cdot \sigma^{-1} = \mathbf{1}$. $T_{pn}$ encodes the average $\tfrac12(\sigma + \sigma^{-1})$, which is traceless, so its square is a scalar; (ii) computes that scalar. Only the ring operations and $q \cdot q^{-1} = 1$ are used, so both identities hold over any commutative ring in which $q$ is a unit.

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

**(ii)** Multiply the cleared matrix $2T_{pn}$, whose entries lie in $\mathbb{Z}[q^{\pm1}]$:

$$
  \begin{pmatrix} h & 2 \\ 2 & -h \end{pmatrix}^2
  =
  \begin{pmatrix} h^2 + 4 & 0 \\ 0 & 4 + h^2 \end{pmatrix}.
$$

The off-diagonal entries cancel, $2h - 2h = 0$, and the diagonal entry is
$h^2 + 4 = q^2 - 2 + q^{-2} + 4 = (q + q^{-1})^2 = [2]_q^2$, where the middle
term $-2$ is $-2\,q\,q^{-1}$. This is $(2T_{pn})^2 = [2]_q^2\,I$. Where $2$ is
invertible, dividing by $4$ gives the same computation for $T_{pn}$ itself:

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

using $qq^{-1} = 1$ twice. So $(2T_{pn})^2 = [2]_q^2\, I$ holds over any commutative ring in which $q$ is a unit, with no division. When $2$ is also a unit, $T_{pn} = \tfrac12 (2T_{pn})$ has entries in the ring and $(2T_{pn})^2 = 4\,T_{pn}^2$; dividing by $4$ gives

$$
  T_{pn}^2 = \frac{[2]_q^2}{4}\, I . \qquad\square
$$
