The weights of the [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace) are known in the variable $q$, and go back to Wenzl \cite{wenzl1988}. What has to be checked is that the recipe writes the same weights in the variable $Q = q^2$. Each simplification can then be read off from the product over the cells, or from the trace of 1. Take $q$ to be an indeterminate, or a unit such that every $1 - q^m$ with $m \neq 0$ is a unit.

**Step 2: the level.** Put $z_W = qz = q^4/(q^2+1)$. Then
$$
  1 - Q + z_W = \frac{(1 - q^2)(1 + q^2) + q^4}{q^2 + 1} = \frac{1}{q^2 + 1},
$$
because $(1 - q^2)(1 + q^2) = 1 - q^4$. So $z_W/(1 - Q + z_W) = q^4 = Q^2$, and the relation $X = Q^r$ holds at the integer level $r = 2$. Every quantity involved is a rational function of $q$, so no square root of $q$ enters.

**Steps 3 and 4: the weights are the recipe.** By [the hook form of the weights](#prop:two-row-schur-weyl-markov-decomposition), the weight of $\lambda \vdash n$ is
$$
  y_\lambda = \frac{1}{[2]_q^{\,n}} \prod_{\square \in \lambda} \frac{[2 + c(\square)]_q}{[h(\square)]_q} .
$$
For every integer $m$ one has $[m]_q = q^{1 - m}\,(1 - Q^m)/(1 - Q)$. So the product is $\prod_{\square} (1 - Q^{2 + c(\square)})/(1 - Q^{h(\square)})$ times $q$ to the power $\sum_{\square} (h(\square) - c(\square) - 2)$. With $\lambda'$ the transposed shape, the hook lengths add up to $n(\lambda) + n(\lambda') + n$ and the contents to $n(\lambda') - n(\lambda)$, so this power is $2n(\lambda) - n$. Also $[2]_q^{\,n} = q^{-n}(1 + Q)^n$. The factors $q^{-n}$ cancel, and with $X = Q^2$,
$$
  y_\lambda = \frac{s_{\lambda,2}(Q)}{(1 + Q)^n} .
$$
The trace of $1$ is $1$, which says $\sum_{\mu \vdash n} f^\mu y_\mu = 1$. So $Z_n = \sum_\mu f^\mu s_{\mu,2}(Q) = (1 + Q)^n = (1 + q^2)^n$, and the sum over all $p(n)$ partitions is not needed.

**More than two rows give zero.** If $\lambda$ has a third row, the cell $(3,1)$ has content $-2$, and its factor is $1 - XQ^{-2} = 0$.

**Two-row shapes.** For $\lambda = (n-k, k)$ the weight is $[n-2k+1]_q/[2]_q^{\,n}$, so $s_{\lambda,2}(Q) = q^n[n-2k+1]_q = Q^k(1 + Q + \cdots + Q^{n-2k})$. This is the Schur polynomial $s_\lambda(1, Q)$ \cite{macdonald1995}. The [branching coherence](#prop:markov-branching-three-term) of these weights is the three-term recursion of the $q$-integers.

**Step 5: the denominator.** By the two-row formula, $s_{\lambda,2}(Q)$ is a polynomial in $q^2$ with integer coefficients. So the denominator of $y_\lambda$ divides $(1 + q^2)^n = \Phi_4(q)^n$, a power of a single cyclotomic polynomial. The numerator factors over $\mathbb{Q}$ in the usual way.

**The worked example.** At $n = 2$, $s_{(2),2}(Q) = 1 + Q + Q^2 = q^4 + q^2 + 1 = (q^2 - q + 1)(q^2 + q + 1)$ and $s_{(1,1),2}(Q) = Q = q^2$. Dividing by $(1 + q^2)^2$ gives the two stated values, and they add up to $(1 + q^2)^2/(1 + q^2)^2 = 1$.

**Cost.** Steps 1 and 3 take one content, one hook and one factor per cell, and step 4 is closed-form. So the cost is that of a single product over the cells of $\lambda$. ∎
