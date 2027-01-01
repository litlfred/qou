*The hooks of $\mu[n]$.* The boxes below the first row have the same hooks as in $\mu$. In the first row, the box in column $j$ has $n - m - j$ boxes to its right and $\mu'_j$ boxes below it, where $\mu'_j = 0$ for $j > b$. So its hook length is $n - m - j + 1 + \mu'_j$. For $j \le b$ this is $n - c_j$. For $j > b$ these are the numbers $n - m - b, \dots, 2, 1$. Therefore
$$
  \prod_{\square\in\mu[n]}[h(\square)] = [n - m - b]!\;\prod_{j=1}^b[n - c_j]\;H_q(\mu) .
$$

*The quotient.* By definition $\dim_q(\mu[n])$ is $[n]!$ divided by this product, and $[n]! = [n - m - b]!\,\prod_{i=0}^{m+b-1}[n - i]$. The factor $[n - m - b]!$ cancels. This is the first formula.

*The short form.* For $m = 0$ both sides are $1$. Let $m \ge 1$. The sequence $\mu'_j$ does not increase, so $c_j$ increases. Since $\mu'_1 \le m$ and $\mu'_b \ge 1$, we have $0 \le c_1$ and $c_b \le m + b - 2$. Put $d_i = m + \mu_i - i$ for $1 \le i \le m$. These numbers decrease with $i$, and $0 \le d_m$ and $d_1 = m + b - 1$. No $d_i$ is equal to a $c_j$. Indeed $d_i = c_j$ means $(\mu_i - j) + (\mu'_j - i) + 1 = 0$. If the box $(i, j)$ is in $\mu$, then $\mu_i \ge j$ and $\mu'_j \ge i$, and the left side is positive. If it is not, then $\mu_i \le j - 1$ and $\mu'_j \le i - 1$, and the left side is negative. So the $m$ numbers $d_i$ and the $b$ numbers $c_j$ are all the numbers from $0$ to $m + b - 1$. What is left of the numerator is $\prod_i[n - d_i]$. $\square$
