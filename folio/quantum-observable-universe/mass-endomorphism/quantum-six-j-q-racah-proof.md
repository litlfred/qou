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

*Item 3.* A step from $E$ to $E+2$ raises $A, B, P, Q$ by one. It can be split into two half steps, one that raises $A$ and $P$ and one that raises $B$ and $Q$. Half steps are covered by the contiguous relation from the proof of [the pentagon identity](#prop:quantum-six-j-identities),

$$
[Q-A][A+B-T+1]\,S = [P-F+1][P-C+1]\,S(A+1;P+1) + [T-B+1][B+1]\,S(B-1;Q-1),
$$

where only the changed arguments are shown. It is used three times: at the given data, at the point $(A+1;P+1)$ with the two pairs exchanged, and at the point $(B-1;Q-1)$ with the two pairs exchanged. The second relation expresses $[P-B+1][E+2]\,S(A+1;P+1)$ through $S$ and its upper neighbour. The third expresses $[P-B+1][E]\,S(B-1;Q-1)$ through $S$ and its lower neighbour. Substituting both in the first gives item 3 multiplied by $[P-B+1]$.

This computation takes place in the field of fractions of $\mathbb{Z}[X]$ at $\delta = X$. There $[P-B+1]$ is invertible, because $B \le P$, and can be cancelled. The result is an identity between polynomials in $X$ with integer coefficients, since every Racah sum is such a polynomial. Substituting $X = \delta$ gives it in $R$. $\square$
