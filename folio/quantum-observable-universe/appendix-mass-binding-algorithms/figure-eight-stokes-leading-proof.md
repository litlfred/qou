Taking the constant term of a formal power series is a ring homomorphism $R[[q]] \to R$, and applied entrywise it respects matrix products. So the constant terms of $2S^{\pm}(q)$ are obtained by setting $q = 0$ in each factor and multiplying the resulting $2 \times 2$ integer matrices. The only work is to find $W_{-1}(0)$, and there each $q$-series has at most two terms that survive at $q = 0$. The statements to all orders follow from a recursion in $m$: it makes the determinant of two consecutive rows independent of $m$, so that the determinant can be computed as $m \to \infty$.

**Step 1: the series are well defined, and only $n \le 1$ matters at $q^{0}$.** The $n$-th term of $G^{j}_{m}$ carries the factor $q^{\,n(n+1)/2 + mn}$, and for $m \in \{-1, 0\}$ this exponent is at least $n(n-1)/2$. Hence the coefficient of $q^{i}$ receives contributions from finitely many $n$, and each $1/(q;q)_n$ is the formal inverse of a series with constant term $1$. In the constant term only exponents equal to $0$ contribute. For $m = -1$ these are $n = 0$ (exponent $0$) and $n = 1$ (exponent $1 - 1 = 0$); for $m = 0$ only $n = 0$ contributes, since the $n = 1$ exponent is $1$. At $q = 0$ one also has $(q;q)_n = 1$, $E_1 = 1$, and $(1 + q^{j})/(1 - q^{j}) = 1$.

**Step 2: the entries of $W_{-1}(0)$.** Using Step 1,

$$
G^{0}_{-1}(0) = 1 - 1 = 0, \qquad
G^{1}_{-1}(0) = (-2 + 1) - (-2 + 1 + 2) = -2,
$$

$$
G^{0}_{0}(0) = 1, \qquad G^{1}_{0}(0) = 0 + 1 = 1 .
$$

In the second line of the first display, the $n = 0$ term contributes the weight $2m + E_1 = -1$, and the $n = 1$ term contributes $(-1)$ times the weight $2m + E_1 + 2 = 1$. So $W_{-1}(0) = \begin{pmatrix} 0 & -2 \\ 1 & 1 \end{pmatrix}$ and $\det W_{-1}(0) = 0 \cdot 1 - (-2) \cdot 1 = 2$.

**Step 3: the symmetric middle factor.** Since $J$ is symmetric, $N = W_{-1}(0)\,J\,W_{-1}(0)^{\mathsf T}$ is symmetric. Multiplying out,

$$
W_{-1}(0)\,J = \begin{pmatrix} -2 & 0 \\ 1 & 1 \end{pmatrix}, \qquad
N = \begin{pmatrix} -2 & 0 \\ 1 & 1 \end{pmatrix}\begin{pmatrix} 0 & 1 \\ -2 & 1 \end{pmatrix}
= \begin{pmatrix} 0 & -2 \\ -2 & 2 \end{pmatrix}.
$$

**Step 4: the outer factors.** For $S^{+}$, the left factor $\begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix}$ replaces the rows of $N$ by (second row, sum of rows), giving $\begin{pmatrix} -2 & 2 \\ -2 & 0 \end{pmatrix}$, and the right factor then gives

$$
\begin{pmatrix} -2 & 2 \\ -2 & 0 \end{pmatrix}\begin{pmatrix} 0 & -1 \\ 1 & 2 \end{pmatrix}
= \begin{pmatrix} 2 & 6 \\ 0 & 2 \end{pmatrix} = 2\begin{pmatrix} 1 & 3 \\ 0 & 1 \end{pmatrix}.
$$

For $S^{-}$, the left factor $\begin{pmatrix} -1 & -1 \\ 0 & 1 \end{pmatrix}$ gives $\begin{pmatrix} 2 & 0 \\ -2 & 2 \end{pmatrix}$, and the right factor gives

$$
\begin{pmatrix} 2 & 0 \\ -2 & 2 \end{pmatrix}\begin{pmatrix} 1 & 0 \\ -2 & 1 \end{pmatrix}
= \begin{pmatrix} 2 & 0 \\ -6 & 2 \end{pmatrix} = 2\begin{pmatrix} 1 & 0 \\ -3 & 1 \end{pmatrix}.
$$

These are the constant terms of $2S^{+}$ and $2S^{-}$, over any commutative ring. When $2$ is not a zero divisor, as over $\mathbb{Z}$, the equation $2X = 2Y$ forces $X = Y$, so they determine $S^{+}(0)$ and $S^{-}(0)$ as stated.

**Step 5: the determinant to all orders.** Write $t^{j}_{m,n}$ for the $n$-th term of $G^{j}_m$. Replacing $m$ by $m+1$ multiplies the $n$-th term by $q^{n}$, and in $G^1$ it also raises the weight by $2$. The second difference $t_{m+1,n} - 2t_{m,n} + t_{m-1,n}$ of the terms of $G^{0}$ therefore contains the factor $q^{n} - 2 + q^{-n} = q^{-n}(1-q^{n})^2$. This cancels one factor of $(q;q)_n^2$ and turns the $n$-th term into $-q^{m}\, t_{m,n-1}$. For $G^{1}$ the change of the weight adds $2(q^{n} - q^{-n})$, and this is compensated by the summand $2(1+q^{n})/(1-q^{n})$ by which the weights for $n$ and $n-1$ differ. Summing over $n$,

$$
G^{j}_{m+1} = (2 - q^{m})\, G^{j}_{m} - G^{j}_{m-1}, \qquad j = 0, 1.
$$

The coefficient of $G_{m-1}$ is $-1$, so the determinant $G^{0}_{m} G^{1}_{m+1} - G^{1}_{m} G^{0}_{m+1}$ does not depend on $m$. For large $m$ all terms with $n \ge 1$ are divisible by $q^{m}$, so $G^{0}_m \equiv 1$ and $G^{1}_m \equiv 2m + E_1$ modulo $q^{m}$, and the determinant is congruent to $2(m+1) - 2m = 2$. It is constant and agrees with $2$ modulo every power of $q$, so it equals $2$.

**Step 6: integrality and unimodularity.** Every coefficient of $E_1 - 1$ is even, and $(1+q^j)/(1-q^j)$ enters the weight with the factor $2$. So the weight is $1$ plus twice a power series, and $G^{1}_m = G^{0}_m + 2H_m$ for a power series $H_m$. Then

$$
\tfrac12 W_{-1} J\, W_{-1}^{\mathsf T} = N = \begin{pmatrix} G^{0}_{-1} G^{1}_{-1} & G^{0}_{-1}G^{0}_{0} + G^{0}_{-1}H_0 + H_{-1}G^{0}_0 \\ G^{0}_{-1}G^{0}_{0} + G^{0}_{-1}H_0 + H_{-1}G^{0}_0 & G^{0}_0 G^{1}_0 \end{pmatrix}
$$

has entries in the ring of power series, and $S^{\pm}$ is obtained from $N$ by multiplying with the outer factors. If $2$ is not a zero divisor, Step 5 gives $G^{0}_{-1} H_0 - H_{-1} G^{0}_0 = 1$, and $\det N = -(G^{0}_{-1} H_0 - H_{-1} G^{0}_0)^2 = -1$. The outer factors have determinants $-1$ and $1$, so $\det S^{\pm}(q) = 1$.

**Step 7: the inversion relation.** The two left factors combine to $\begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix}^{\mathsf T}\begin{pmatrix} -1 & -1 \\ 0 & 1 \end{pmatrix} = \varepsilon$ with $\varepsilon = \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix}$. For a symmetric $2 \times 2$ matrix, $N \varepsilon N = \det(N)\, \varepsilon = -\varepsilon$. Hence

$$
S^{+}(q)^{\mathsf T} S^{-}(q) = -\begin{pmatrix} 0 & -1 \\ 1 & 2 \end{pmatrix}^{\mathsf T} \varepsilon \begin{pmatrix} 1 & 0 \\ -2 & 1 \end{pmatrix} = I . \qquad \blacksquare
$$

**Why the determinants are $1$.** Taking determinants of the factorisation, $\det\bigl(2S^{+}(0)\bigr) = \det\begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix} \cdot \bigl(\det W_{-1}(0)\bigr)^{2} \cdot \det J \cdot \det\begin{pmatrix} 0 & -1 \\ 1 & 2 \end{pmatrix} = (-1) \cdot 4 \cdot (-1) \cdot 1 = 4$. A $2 \times 2$ matrix scaled by $2$ has its determinant scaled by $4$, so $\det S^{+}(0) = 1$, and the same count gives $\det S^{-}(0) = 1$. The factor $2$ on the left of the definition exactly compensates $\det W_{-1}(0) = 2$. The same bookkeeping shows why the left factor printed in the source, $\begin{pmatrix} 0 & -1 \\ 1 & 1 \end{pmatrix}$, cannot be right: its determinant is $+1$, which would give $\det S^{+}(0) = -1$; with it the first row of the product becomes $(-2, -6)$.

**What is not claimed.** The proof concerns explicitly defined $q$-series. That these series are the Stokes matrices of the Borel-resummed perturbative series of $4_1$ is a conjecture of the source \cite{garoufalidis-gu-marino2023peacock}.
