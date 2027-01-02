The matrices $S^{+}$ and $S^{-}$ are built from the same product of $q$-series, once as it stands and once transposed, with different constant matrices on the two sides. The constant matrices of $S^{-}$ are, up to the exchange $P$ and the factor $E(-4)$, the transposes of those of $S^{+}$. This gives (1), and the rest is read off from it.

**Step 1: the two matrices from one product.** Put $Z = \tfrac12 W_{-1}(q^{-1})\, J\, W_{-1}(q)^{\mathsf T}$ in the notation of [the definition](#prop:fivetwo-stokes-unimodular). Since $J$ is symmetric,
$$
S^{+} = L_{+} Z R_{+}, \qquad S^{-} = L_{-} Z^{\mathsf T} R_{-},
$$
where
$$
L_{+} = \begin{pmatrix} 0 & 1 & 0 \\ 0 & 1 & 1 \\ -1 & 0 & 0 \end{pmatrix}, \quad
R_{+} = \begin{pmatrix} 0 & 0 & -1 \\ 1 & 1 & 0 \\ 0 & 1 & 0 \end{pmatrix}, \quad
L_{-} = \begin{pmatrix} 0 & 3 & -1 \\ 0 & -1 & 0 \\ 1 & 0 & 0 \end{pmatrix}, \quad
R_{-} = \begin{pmatrix} 0 & 0 & 1 \\ 3 & -1 & 0 \\ -1 & 0 & 0 \end{pmatrix} .
$$
Multiplying out,
$$
P L_{-} = - E(-4)^{\mathsf T} R_{+}^{\mathsf T}, \qquad R_{-} P = - L_{+}^{\mathsf T} E(-4) .
$$

**Step 2: the factors of $P S^{-} P$ and $S^{-}$.** By Step 1,
$$
P S^{-} P = E(-4)^{\mathsf T}\, R_{+}^{\mathsf T} Z^{\mathsf T} L_{+}^{\mathsf T}\, E(-4)
= \bigl( S^{+} E(-4) \bigr)^{\mathsf T} E(-4) = U^{\mathsf T} E(-4) .
$$
Since $P^2 = I$ and $E(c) P = P\, E(c)^{\mathsf T}$, multiplying by $P$ on both sides gives $S^{-} = P U^{\mathsf T} P\, E(-4)^{\mathsf T} = L\, E(-4)^{\mathsf T}$. The formula $S^{+} = U\, E(4)$ is the definition of $U$, because $E(-4) E(4) = I$. Conjugating it with $P$ gives $P S^{+} P = (P U P)\, E(4)^{\mathsf T}$.

**Step 3: the square.** Insert $S^{+} = U E(4)$ and $S^{-} = P U^{\mathsf T} E(-4) P$ in the relation $(S^{+})^{\mathsf T} S^{-} = I$. Moving the constant factors to the other side,
$$
U^{\mathsf T} P\, U^{\mathsf T} = E(-4)^{\mathsf T}\, P\, E(4) = P .
$$
The transpose is $U P U = P$, and so $(P U)^2 = I$. This proves (1).

**Step 4: the constants.** From the constant terms of $S^{+}$,
$$
U(0) = \begin{pmatrix} 1 & 4 & 0 \\ 0 & 1 & 0 \\ -3 & -9 & 1 \end{pmatrix} E(-4)
= \begin{pmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ -3 & 3 & 1 \end{pmatrix}, \qquad
L(0) = P\, U(0)^{\mathsf T} P = \begin{pmatrix} 1 & 0 & 3 \\ 0 & 1 & -3 \\ 0 & 0 & 1 \end{pmatrix} .
$$
Together with $4$ in the place $(1,2)$ and $-4$ in the place $(2,1)$ this is $C$. For $P S^{-} P$ and $P S^{+} P$ the factors are $U(0)^{\mathsf T}$, $P U(0) P$, $E(-4)$ and $E(4)^{\mathsf T}$. The first has the entries $-3$ and $3$ in the places $(1,3)$ and $(2,3)$, the second has $3$ and $-3$ in the places $(3,1)$ and $(3,2)$. This is $-C$, and (2) is proved.

**Step 5: the product of two entries.** One more coefficient of the $q$-series gives
$$
S^{+}_{11} = 1 - 12 q + O(q^2), \qquad S^{+}_{12} = 4 - 33 q + O(q^2), \qquad S^{+}_{21} = -12 q + O(q^2) .
$$
So $S^{+}_{12} S^{+}_{21} = -48 q + O(q^2)$. By (1), the entries of $M = P S^{-} P$ are
$$
M_{12} = U_{21} - 4 U_{11} = S^{+}_{21} - 4 S^{+}_{11} = -4 + 36 q + O(q^2), \qquad
M_{21} = U_{12} = S^{+}_{12} - 4 S^{+}_{11} = 15 q + O(q^2),
$$
and $M_{12} M_{21} = -60 q + O(q^2)$.

Let $D = \operatorname{diag}(d_1, d_2, d_3)$ with $D S^{+} = M D$. The entries $(1,2)$ and $(2,1)$ say $d_1 S^{+}_{12} = M_{12} d_2$ and $d_2 S^{+}_{21} = M_{21} d_1$. Multiplying them, $d_1 d_2 \bigl( S^{+}_{12} S^{+}_{21} - M_{12} M_{21} \bigr) = 0$. The bracket is $12 q + O(q^2)$, which is not zero, and $\mathbb{Z}[[q]]$ has no zero divisors. So $d_1 = 0$ or $d_2 = 0$, and (3) is proved. Entries in Laurent series give nothing new, because a common power of $q$ can be taken out of $D$.

**Step 6: the knot $4_1$.** Here $\tfrac12 W_{-1} J W_{-1}^{\mathsf T}$ is a symmetric matrix $\begin{pmatrix} a & b \\ b & d \end{pmatrix}$, and the definition of $S^{\pm}$ gives
$$
S^{+} = \begin{pmatrix} d & 2d - b \\ b + d & b + 2d - a \end{pmatrix}, \qquad
S^{-} = \begin{pmatrix} b + 2d - a & -b - d \\ b - 2d & d \end{pmatrix}, \qquad
U = S^{+} E(-3) = \begin{pmatrix} d & -b - d \\ b + d & -a - 2b - d \end{pmatrix} .
$$
So $U_{21} = -U_{12}$, which is $D U D = U^{\mathsf T}$. The other formulas of (4) follow by multiplying out. With three branches there is no such relation for $U$, and by (3) no change of normalisation helps. $\blacksquare$
