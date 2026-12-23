An invariant vector must commute with every element of $\mathfrak{sl}_2(K)$, and it is enough to test it against the raising and lowering matrices $E = E_{01}$ and $F = E_{10}$: commuting with $E$ kills the lower-left entry and the diagonal, commuting with $F$ kills the upper-right entry. Write
$$
x = \begin{pmatrix} a & b \\ c & -a \end{pmatrix},
$$
using that $x$ is traceless.

*Testing against $E$.* A direct multiplication gives
$$
[E, x] = \begin{pmatrix} c & -2a \\ 0 & -c \end{pmatrix}.
$$
If this vanishes, then $c = 0$ and $2a = 0$. If $2$ is not a zero divisor, the second equation gives $a = 0$.

*Testing against $F$.* Likewise
$$
[F, x] = \begin{pmatrix} -b & 0 \\ 2a & b \end{pmatrix},
$$
and its vanishing gives $b = 0$. So all entries of $x$ are zero if $2$ is not a zero divisor.

*The converse.* Let $2a = 0$ with $a \neq 0$. The scalar matrix $a \cdot 1$ is not zero, it is traceless because its trace is $2a$, and it commutes with every matrix. So it is a non-zero invariant vector. For example, over a field of characteristic $2$ the identity matrix is one.

A module map $\mathbf{1} \to \mathfrak{sl}_2(K)$ is determined by the image of $1$, which must be an invariant vector; hence $\mathrm{Hom}(\mathbf{1}, \mathfrak{sl}_2(K)) = 0$ exactly when the only invariant vector is zero. $\square$
