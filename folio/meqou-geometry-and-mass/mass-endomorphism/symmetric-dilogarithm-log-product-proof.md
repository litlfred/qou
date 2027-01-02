All four parts are the power series of the logarithm, summed in the other order.

**The logarithm of a product.** Let $|w| < 1$ and $|r| < 1$. For each $k \ge 0$ we have $|w r^k| < 1$, so $-\log(1 - w r^k) = \sum_{n \ge 1} w^n r^{kn} / n$. The double series over $k$ and $n$ converges absolutely, because its terms are at most $|r|^k |w|^{n-1}$ in absolute value. So we may sum over $k$ first. For fixed $n$ this is a geometric series with ratio $r^n$, and we get
$$
-\sum_{k \ge 0} \log(1 - w r^k) = \sum_{n \ge 1} \frac{w^n}{n (1 - r^n)} .
$$
The exponential turns the sum of logarithms into the product $\prod_{k \ge 0} (1 - w r^k)^{-1}$. No factor $1 - w r^k$ is $0$.

**Parts 1 and 2.** Take $w = z/q$ and $r = q^{-2}$. Then $w r^k = q^{-(2k+1)} z$, and
$$
\frac{w^n}{1 - r^n} = \frac{z^n}{q^n - q^{-n}} = \frac{1}{q - q^{-1}} \cdot \frac{z^n}{[n]_q} .
$$
Here $q \ne q^{-1}$, since $|q| > 1$. Multiply by $q - q^{-1}$ to get part 1, and take exponentials to get part 2. The factor of $\Phi_{q^2}(qz)$ with index $k + 1$ is $(1 - q^{-2(k+1)} q z)^{-1} = (1 - q^{-(2k+1)} z)^{-1}$.

**Part 3.** Take $w = z/q$ and $r = q^{-1}$. Then $w r^k = q^{-(k+1)} z$ and $w^n / (1 - r^n) = z^n / (q^n - 1)$.

**Part 4.** With $x = q^n \ne 1$,
$$
\frac{1}{x - 1} + \frac{1}{x^{-1} - 1} = \frac{1}{x - 1} - \frac{x}{x - 1} = -1 .
$$
So the $n$-th term of the mean is $-z^n / (2n)$. For $|z| < 1$ these terms add up to $\frac12 \log(1 - z)$. ∎
