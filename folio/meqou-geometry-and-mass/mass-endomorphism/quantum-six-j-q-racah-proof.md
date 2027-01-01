Both sides of item 1 are sums over the same range, and the proof shows that they agree term by term. The point is that a symbol $(p^m;p)_k$ is a ratio of two quantum factorials, up to a power of $q$ and a power of $q - q^{-1}$. These extra powers cancel for exactly one reason: $\sum a_i = \sum b_j$.

*From symbols to factorials.* For every integer $m$,

$$
1 - p^{m} = -(q-q^{-1})\,q^{m}\,[m] .
$$

Put $w_m = \prod_{i=0}^{k-1}\bigl(-(q-q^{-1})\,q^{m+i}\bigr)$. For natural numbers $d$ and $N \ge k$ this gives

$$
(p^{d+1};p)_k\,[d]! = w_{d+1}\,[d+k]!, \qquad (p^{-N};p)_k\,[N-k]! = (-1)^k\, w_{-N}\,[N]! .
$$

If $k > N$, then $(p^{-N};p)_k = 0$, because the factor $1 - p^0$ occurs.

*One term.* Start the Racah sum at its lowest index and write $s = a_0 + k$. Its summand is $(-1)^{a_0+k}$ times

$$
\frac{[a_0+k+1]!}{[k]!\,\prod_{i=1}^{3}[a_0-a_i+k]!\,\prod_{j}[b_j-a_0-k]!} .
$$

The factorial in the numerator gives $(p^{a_0+2};p)_k$. The four factorials that grow with $k$ in the denominator give the four lower symbols, and the three that shrink give $(p^{-n};p)_k$, $(p^{-x};p)_k$ and $(p^{-y};p)_k$. The three signs $(-1)^k$ from the shrinking factorials, together with the sign of the summand, multiply to $1$. What is left is the comparison of the weights,

$$
w_{-n}\,w_{a_0+2}\,w_{-x}\,w_{-y}\;p^k = w_1\,w_{a_0-a_1+1}\,w_{a_0-a_2+1}\,w_{a_0-a_3+1} .
$$

Each side contains $(q-q^{-1})^{4k}$. The powers of $q$ agree if the four upper exponents plus $2$ add up to the sum of the four lower exponents:

$$
\bigl(4a_0 + 2 - \textstyle\sum_j b_j\bigr) + 2 = 4 + \bigl(4a_0 - \textstyle\sum_i a_i\bigr) .
$$

This is the relation $\sum a_i = \sum b_j$. It says that the hypergeometric series is balanced.

*Items 1 and 2.* No division was needed above. So the comparison of terms, multiplied by the lower symbols, holds over every commutative ring that contains the unit $q$, and also at a root of unity or at $q = 1$. The Racah sum stops at $s = \min b_j$. The terms of the series with $a_0 + k > \min b_j$ are zero, because one of the upper symbols vanishes. Adding the terms gives item 2. The factors of the lower symbols with $k \le n$ are $1 - p^m$ with $1 \le m \le b_0$, so under the hypothesis of item 1 one may divide by them. The four upper parameters are $p^{-n}$, $\alpha\beta p^{n+1}$, $p^{-x}$, $\gamma\kappa p^{x+1}$ and the lower ones are $\alpha p$, $\beta\kappa p$, $\gamma p$, for the stated $\alpha, \beta, \gamma, \kappa$; the condition on $\beta\kappa$ is again $\sum a_i = \sum b_j$. These are the parameters of $R_n$.

*Item 3.* The three sums in item 3 are linked by two more sums, in which $C$ and $T$ are lowered by one. Write $S_{+}, S_0, S_{-}$ for the three sums at the colours $E+2$, $E$, $E-2$, and $S_0', S_{-}'$ for $S_0$ and $S_{-}$ with $C$ and $T$ lowered by one. The contiguous relations from the proof of [the pentagon identity](#prop:quantum-six-j-identities) give

$$
\begin{aligned}
[T-F][E+1]\,S_0 &= [P-C+1][Q-C+1]\,S_0' - [A+1][B+1]\,S_{-}',\\
[C+1][E+2]\,S_0' &= [T-A][T-B]\,S_0 - [P-F+1][Q-F+1]\,S_{+},\\
[C+1][E]\,S_{-}' &= [T-A+1][T-B+1]\,S_{-} - [P-F][Q-F]\,S_0 .
\end{aligned}
$$

Multiply the first by $[C+1][E][E+2]$ and insert the other two. This gives item 3 with the stated coefficient $K$. Nothing is cancelled in this step.

The contiguous relations were proved in the field of fractions of $\mathbb{Z}[X]$ at $\delta = X$. Item 3 is an identity between polynomials in $X$ with integer coefficients, since every Racah sum is such a polynomial. Substituting $X = \delta$ gives it in $R$. $\square$
