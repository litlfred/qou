Taking the constant term of a formal power series is a ring homomorphism $R[[q]] \to R$, and applied entrywise it respects matrix products. So the constant terms of $2S^{\pm}(q)$ are obtained by setting $q = 0$ in each factor and multiplying the resulting $2 \times 2$ integer matrices. The only work is to find $W_{-1}(0)$, and there each $q$-series has at most two terms that survive at $q = 0$.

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

These are the constant terms of $2S^{+}$ and $2S^{-}$, over any commutative ring. When $2$ is not a zero divisor, as over $\mathbb{Z}$, the equation $2X = 2Y$ forces $X = Y$, so they determine $S^{+}(0)$ and $S^{-}(0)$ as stated. $\blacksquare$

**Why the determinants are $1$.** Taking determinants of the factorisation, $\det\bigl(2S^{+}(0)\bigr) = \det\begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix} \cdot \bigl(\det W_{-1}(0)\bigr)^{2} \cdot \det J \cdot \det\begin{pmatrix} 0 & -1 \\ 1 & 2 \end{pmatrix} = (-1) \cdot 4 \cdot (-1) \cdot 1 = 4$. A $2 \times 2$ matrix scaled by $2$ has its determinant scaled by $4$, so $\det S^{+}(0) = 1$, and the same count gives $\det S^{-}(0) = 1$. The factor $2$ on the left of the definition exactly compensates $\det W_{-1}(0) = 2$. The same bookkeeping shows why the left factor printed in the source, $\begin{pmatrix} 0 & -1 \\ 1 & 1 \end{pmatrix}$, cannot be right: its determinant is $+1$, which would give $\det S^{+}(0) = -1$; with it the first row of the product becomes $(-2, -6)$.

**What is not claimed.** The proof computes constant terms of explicitly defined $q$-series. That these series are the Stokes matrices of the Borel-resummed perturbative series of $4_1$ is a conjecture of the source \cite{garoufalidis-gu-marino2023peacock}, and the identities at higher powers of $q$ are not proved here.
