**Scope.** That the [Jones–Markov weights](#thm:jones-markov-trace) are the normalised principal specialisations $s_{\lambda,r}(Q)/Z_n$ on Wenzl's lattice is proved with that theorem, and goes back to Wenzl \cite{wenzl1988}: the weight of $\lambda$ is $s_\lambda(q, q^{-1})/[2]_q^{\,n}$, and since $s_\lambda$ is homogeneous of degree $n$ this equals $s_\lambda(1, Q)/(1 + Q)^n$ with $Q = q^2$. The rest of the recipe is proved below: the level $r = 2$, the meaning of the product in step 3, the closed form of $Z_n$, the vanishing beyond two rows, the cyclotomic denominator and the worked example.

The idea is that at level $r = 2$, the product in step 3 is the Schur polynomial $s_\lambda$ evaluated at the two points $1$ and $Q$. Each of the recipe's simplifications is then a standard property of Schur polynomials in two variables. They vanish on partitions with more than two rows. They are polynomials, so no square roots or extra denominators appear. Weighted by $f^\mu$, they sum to $(x_1 + x_2)^n$.

**Step 2: the level.** Put $z_W = qz = q^4/(q^2+1)$ and $Q = q^2$. Then
$$
  1 - Q + z_W = \frac{(1 - q^2)(1 + q^2) + q^4}{q^2 + 1} = \frac{1}{q^2 + 1},
$$
because $(1 - q^2)(1 + q^2) = 1 - q^4$. So $z_W/(1 - Q + z_W) = q^4 = Q^2$. The lattice relation $X = Q^r$ is therefore satisfied at the integer level $r = 2$. Every quantity involved is a rational function of $q$, so no square root of $q$ enters.

**Step 3: the product is a Schur polynomial.** The principal specialisation of the Schur polynomial in $r$ variables is \cite{macdonald1995}
$$
  s_\lambda(1, Q, \ldots, Q^{r-1}) = Q^{n(\lambda)} \prod_{(i,j)\in\lambda} \frac{1 - Q^{\,r + c(i,j)}}{1 - Q^{\,h(i,j)}} .
$$
With $X = Q^r$, the right-hand side is exactly the boxed $s_{\lambda,r}(Q)$. At $r = 2$ this gives $s_{\lambda,2}(Q) = s_\lambda(1, Q)$, a polynomial in $Q$ with nonnegative integer coefficients. For generic $q$ the hook denominators do not vanish. Since the product equals the polynomial $s_\lambda(1, Q)$, the hook denominators cancel in the product as a whole.

**More than two rows give zero.** If $\lambda$ has a third row, the cell $(3,1)$ has content $-2$, and its factor is $1 - XQ^{-2} = 1 - Q^{2}Q^{-2} = 0$. In terms of polynomials, a Schur polynomial in two variables vanishes on any partition with more than two parts. So only one- and two-row partitions contribute.

**Step 4: the normaliser.** Frobenius' identity $p_1^{\,n} = \sum_{\mu\vdash n} f^\mu s_\mu$ expresses the power sum $p_1 = x_1 + x_2 + \cdots$ in the Schur basis. Restricting to two variables gives $\sum_\mu f^\mu s_\mu(x_1, x_2) = (x_1 + x_2)^n$, and at $(x_1, x_2) = (1, Q)$,
$$
  Z_n = \sum_{\mu\vdash n} f^\mu\, s_{\mu,2}(Q) = (1 + Q)^n = (1 + q^2)^n = [2]_Q^{\,n} .
$$
The sum over all $p(n)$ partitions therefore collapses, and $\sum_\lambda f^\lambda y_\lambda = 1$ holds by construction.

**Step 5: the denominator.** Since $s_\lambda(1, Q)$ is a polynomial in $q^2$ with integer coefficients, $y_\lambda = s_\lambda(1, q^2)/(1 + q^2)^n$. Its denominator divides $(1 + q^2)^n = \Phi_4(q)^n$, a power of a single cyclotomic polynomial. The numerator factors over $\mathbb{Q}$ in the usual way.

**Two-row shapes and the worked example.** For $\lambda = (n-k, k)$, the two-variable Schur polynomial is $s_\lambda(1, Q) = Q^k(1 + Q + \cdots + Q^{n-2k})$. Writing $Q = q^2$, this is $q^n[n-2k+1]_q$, and $(1 + q^2)^n = q^n[2]_q^{\,n}$. So $y_{(n-k,k)} = [n-2k+1]_q/[2]_q^{\,n}$, the closed form whose [branching coherence](#prop:markov-branching-three-term) is the three-term $q$-integer recursion. At $n = 2$, $s_{(2)}(1, Q) = 1 + Q + Q^2 = q^4 + q^2 + 1 = (q^2 - q + 1)(q^2 + q + 1)$ and $s_{(1,1)}(1, Q) = Q = q^2$. Dividing by $(1 + q^2)^2$ gives the two stated values, and $1\cdot y_{(2)} + 1\cdot y_{(1,1)} = (1 + q^2)^2/(1 + q^2)^2 = 1$.

**Cost.** Steps 1 and 3 take one content, one hook and one factor per cell, and step 4 is closed-form. So the cost is that of a single product over the cells of $\lambda$. ∎
