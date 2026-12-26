Write $h = q - q^{-1}$. Let $\lambda = (\lambda_1 \ge \lambda_2 \ge \lambda_3 \ge \lambda_4 \ge 0)$ and $\ell_i = \lambda_i + 4 - i$. Then $\ell_1 > \ell_2 > \ell_3 > \ell_4 \ge 0$ and $\sum\ell_i = n + 6$. This is a bijection between the shapes in $Z_n$ and the four-element sets of nonnegative integers with sum $n + 6$. Frobenius's form of the hook product is
$$
  \prod_{x \in \lambda}[h(x)]_q\ \prod_{i<j}[\ell_i - \ell_j]_q = \prod_i [\ell_i]_q! .
$$

*The weight as a square.* We have $[a - b]_q = (q^{2a} - q^{2b})/(h\,q^{a+b})$. In the product over the six pairs each $\ell_i$ occurs three times. So by Vandermonde's determinant
$$
  \prod_{i<j}[\ell_i - \ell_j]_q = \pm\,h^{-6}\det\bigl(q^{2j\ell_i}\,q^{-3\ell_i}\bigr)_{0 \le j \le 3,\ 1 \le i \le 4} .
$$
With $u_j(s) = q^{(2j-3)s}/[s]_q!$ this gives $W_\lambda = [n]_q!\,h^{-12}\,\det\bigl(u_j(\ell_i)\bigr)^2$.

*The sum.* By the Cauchy–Binet formula,
$$
  \det\Bigl(\sum_{s=0}^{n+6}u_j(s)\,u_k(s)\,X^s\Bigr)_{j,k} = \sum_{\ell_1 > \ell_2 > \ell_3 > \ell_4}\det\bigl(u_j(\ell_i)\bigr)^2\,X^{\ell_1+\ell_2+\ell_3+\ell_4},
$$
where the $\ell_i$ run over $0, \dots, n+6$. The entry on the left is $F_{j+k}(X)$. The coefficient of $X^{n+6}$ is the sum over the shapes in $Z_n$, because no $\ell_i$ can exceed $n + 6$.

*Positivity.* For $q > 1$ all $[m]_q$ with $m \ge 1$ are positive, so each $W_\lambda$ in the sum and $Z_n$ itself are positive, and the quotients add up to $1$. For $n \ge 2$ there are at least two shapes, $(n)$ and $(n-1, 1)$, so each quotient is less than $1$. $\square$
