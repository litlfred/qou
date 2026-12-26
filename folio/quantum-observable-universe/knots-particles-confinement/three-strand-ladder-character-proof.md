The matrix of $\sigma_0$ is upper triangular, so its powers are easy to write down, and the whole computation reduces to the one off-diagonal entry of $\sigma_0^n$.

*The relations.* The matrix $q - E_0$ is $\begin{pmatrix} q - (q + q^{-1}) & -1 \\ 0 & q \end{pmatrix}$, which is the displayed matrix of $\sigma_0$, and likewise for $\sigma_1$. Each has trace $q - q^{-1}$ and determinant $-1$, so Cayley--Hamilton gives $\sigma^2 = (q - q^{-1})\sigma + 1$, the Hecke relation. The braid relation is a direct multiplication of $2 \times 2$ matrices, using $q q^{-1} = 1$. So the matrices define a representation of $H_3(q)$.

*Powers of $\sigma_0$.* Because $\sigma_0$ is upper triangular with diagonal $(-q^{-1}, q)$,
$$
  \sigma_0^n = \begin{pmatrix} (-q^{-1})^n & o_n \\ 0 & q^n \end{pmatrix},
  \qquad o_0 = 0, \quad o_{n+1} = -(-q^{-1})^n + q\, o_n ,
$$
the recursion coming from the top-right entry of $\sigma_0^n \cdot \sigma_0$. Part 2 is the trace of this matrix: $\chi_{(2,1)}(\sigma_0^n) = (-q^{-1})^n + q^n$, and for $n = 2k$ the sign disappears.

*The off-diagonal entry.* Multiplying by $[2]_q = q + q^{-1}$ removes the recursion: $[2]_q\, o_n = (-q^{-1})^n - q^n$. This holds at $n = 0$, and if it holds at $n$ then
$$
  [2]_q\, o_{n+1} = -[2]_q(-q^{-1})^n + q\bigl((-q^{-1})^n - q^n\bigr) = -q^{-1}(-q^{-1})^n - q^{n+1} = (-q^{-1})^{n+1} - q^{n+1} .
$$
This is the familiar fact that the off-diagonal entry of the $n$-th power of a triangular matrix is its off-diagonal entry, here $-1$, times the divided difference $\bigl((-q^{-1})^n - q^n\bigr) / \bigl((-q^{-1}) - q\bigr)$ of the diagonal entries, written without division. Comparing with the closed form of $\operatorname{NF}(\sigma^n) = b_n + a_n\sigma$ in Proposition \ref{prop:h2-writhe-index-character}, part 1, gives $o_n = -a_n$: both sides are images of Laurent polynomials in $\mathbb{Z}[q^{\pm 1}]$ whose products with $[2]_q$ agree there, and $[2]_q$ is not a zero divisor in $\mathbb{Z}[q^{\pm 1}]$.

*Part 1.* Multiplying $\sigma_0^n$ by the matrix of $\sigma_1$ and taking the trace,
$$
  \chi_{(2,1)}(\sigma_0^n \sigma_1) = (-q^{-1})^n q - o_n - q^n q^{-1} .
$$
Now take $n = 2k$, so that $(-q^{-1})^{2k} = q^{-2k}$, and multiply by $[2]_q$, using the formula for $[2]_q\, o_{2k}$:
$$
  [2]_q\, \chi_{(2,1)}(\sigma_0^{2k}\sigma_1) = (q + q^{-1})\, q^{1 - 2k} - \bigl(q^{-2k} - q^{2k}\bigr) - (q + q^{-1})\, q^{2k - 1} .
$$
Expanding, $(q + q^{-1}) q^{1-2k} = q^{2-2k} + q^{-2k}$ and $(q + q^{-1}) q^{2k-1} = q^{2k} + q^{2k-2}$. The terms $q^{-2k}$ and $q^{2k}$ cancel, leaving $q^{2-2k} - q^{2k-2}$. $\square$

Only the relation $q q^{-1} = 1$ is used, never a division by $[2]_q$ or by $q - q^{-1}$. This is why the identity holds over any commutative ring in which $q$ is a unit, including those in which $[2]_q$ is zero.
