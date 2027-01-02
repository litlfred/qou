**Item 1.** Both sides are the values at $q$ of polynomials with integer coefficients. So it is enough to show the identity in $\mathbb{Q}(q)$. For $a = 0$ or $b = 0$ both sides are $1$. Let $a, b \ge 1$ and $n = a + k$.

Let $\tau(i, j) = \sigma(i, j) + i - 1$. This is a bijection from $\mathcal{B}_k$ to the set of all functions $\tau$ from $\{1, \dots, a\} \times \{1, \dots, b\}$ to $\{0, \dots, n - 1\}$ that increase weakly along the rows and strictly along the columns. Indeed, if $\tau$ is such a function, then $\sigma(i, j) = \tau(i, j) - i + 1$ increases weakly in $i$ and $j$, $\sigma(1, 1) \ge 0$, and $\sigma(a, b) \le n - 1 - a + 1 = k$. The functions $\tau$ are the semistandard tableaux of the shape $\lambda = (b, \dots, b, 0, \dots, 0)$ with $a$ entries $b$ and $k$ entries $0$. So
$$
  q^{\,b\,a(a-1)/2} \sum_{\sigma \in \mathcal{B}_k} q^{|\sigma|} = s_\lambda(1, q, \dots, q^{n-1}) ,
$$
where $s_\lambda$ is the Schur polynomial in $n$ variables. By the formula of Jacobi for $s_\lambda$ as a quotient of two determinants \cite[Theorem 7.15.1]{stanley1999}, both determinants are of Vandermonde type at these values, and
$$
  s_\lambda(1, q, \dots, q^{n-1}) = \prod_{1 \le i < j \le n} \frac{q^{\,\lambda_j + n - j} - q^{\,\lambda_i + n - i}}{q^{\,n - j} - q^{\,n - i}} .
$$
For $j \le a$ the factor is $q^b$, and there are $a(a-1)/2$ such pairs. For $i > a$ the factor is $1$. For $i \le a < j$ the factor is $(1 - q^{\,b + j - i}) / (1 - q^{\,j - i}) = [b + j - i] / [j - i]$. We put $i = a + 1 - i'$ and $j = a + l$ with $1 \le i' \le a$ and $1 \le l \le k$. Then $j - i = i' + l - 1$, and we get
$$
  \sum_{\sigma \in \mathcal{B}_k} q^{|\sigma|} = \prod_{i'=1}^{a} \prod_{l=1}^{k} \frac{[i' + l - 1 + b]}{[i' + l - 1]} .
$$
With $[m]! = [1] \cdots [m]$, the product over $l$ is
$$
  \frac{[i' + k + b - 1]!\;[i' - 1]!}{[i' + b - 1]!\;[i' + k - 1]!} .
$$
This does not change when we exchange $b$ and $k$. So it is also $\prod_{j=1}^{b} [i' + j - 1 + k] / [i' + j - 1]$, and this is item 1.

**Item 2.** We have $[m] + q^m [k] = [m + k]$. So $E([k])$ is the quotient of the two products in item 1. Let $E'$ be another polynomial with $E'([k]) = E([k])$ for all $k \ge 0$. The $[k]$ are infinitely many different elements of $\mathbb{Q}(q)$. So $E' - E$ has infinitely many zeros, and $E' = E$. $\blacksquare$
