Let $\mu$ be a partition of $m$ with columns of lengths $\mu'_1 \ge \dots \ge \mu'_b$, so $b = \mu_1$ is the length of its first row. For $n \ge m + b$ let $\mu[n] = (n - m, \mu_1, \mu_2, \dots)$ be the partition of $n$ that has $\mu$ below a long first row. Let $q$ be a unit of a commutative ring. Write $[k] = q^{k-1} + q^{k-3} + \dots + q^{1-k}$ and $H_q(\mu) = \prod_{\square\in\mu}[h(\square)]$, where $h$ is the hook length. For a partition $\lambda$ of $n$ let $\dim_q(\lambda) = [n]!/H_q(\lambda)$ be its [$q$-dimension](#prop:q-hook-product-divides-q-factorial).

*If the quantum integers $[1], \dots, [n]$ are units, then*
$$
  \dim_q(\mu[n]) = \frac{1}{H_q(\mu)}\cdot\frac{\prod_{i=0}^{m+b-1}[n - i]}{\prod_{j=1}^b[n - c_j]}, \qquad c_j = m + j - 1 - \mu'_j .
$$

So the dependence on $n$ is explicit: both products have a fixed number of factors, and $H_q(\mu)$ does not depend on $n$.

*The short form.* The numbers $c_1 < \dots < c_b$ lie between $0$ and $m + b - 1$, so the denominator cancels. The $m$ numbers that remain are $m + \mu_i - i$ for $i = 1, \dots, m$, with $\mu_i = 0$ below the last row. Hence
$$
  \dim_q(\mu[n]) = \frac{1}{H_q(\mu)}\prod_{i=1}^m[n - m - \mu_i + i] .
$$
If $q - q^{-1}$ is a unit, then $[n - c] = (q^{n-c} - q^{c-n})/(q - q^{-1})$, so this is a fixed Laurent polynomial in $q^n$, with coefficients that do not depend on $n$. At $q = 1$ it is a polynomial in $n$ of degree $m$. It is the classical polynomial behind the representations of the symmetric groups $S_n$ with $n$ not an integer \cite{deligne2007-st}.

*Examples*, for $n \ge 2$, $n \ge 4$ and $n \ge 3$.
$$
  \dim_q(n-1, 1) = [n-1], \qquad \dim_q(n-2, 2) = \frac{[n]\,[n-3]}{[2]}, \qquad \dim_q(n-2, 1, 1) = \frac{[n-1]\,[n-2]}{[2]} .
$$
