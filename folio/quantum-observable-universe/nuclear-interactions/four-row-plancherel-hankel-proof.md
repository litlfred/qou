Write $h = q - q^{-1}$. Let $\lambda = (\lambda_1 \ge \lambda_2 \ge \lambda_3 \ge \lambda_4 \ge 0)$ and $\ell_i = \lambda_i + 4 - i$. Then $\ell_1 > \ell_2 > \ell_3 > \ell_4 \ge 0$ and $\sum\ell_i = n + 6$. This is a bijection between the shapes in $Z_n$ and the four-element sets of nonnegative integers with sum $n + 6$. The three numbers other than $\ell_i$ are distinct, so their sum is at least $3$ and $\ell_i \le n + 3$. By hypothesis every $[\ell_i]_q!$ is a unit. Frobenius's form of the hook product is
$$
  \prod_{x \in \lambda}[h(x)]_q\ \prod_{i<j}[\ell_i - \ell_j]_q = \prod_i [\ell_i]_q! .
$$
So the hook product is a unit, and $W_\lambda$ is defined.

*The weight as a square.* We have $h\,[a - b]_q = q^{-a-b}(q^{2a} - q^{2b})$. In the product over the six pairs each $\ell_i$ occurs three times. So by Vandermonde's determinant
$$
  h^6\prod_{i<j}[\ell_i - \ell_j]_q = \pm\det\bigl(q^{2j\ell_i}\,q^{-3\ell_i}\bigr)_{0 \le j \le 3,\ 1 \le i \le 4} .
$$
Put $u_j(s) = q^{(2j-3)s}/[s]_q!$. Dividing by $\prod_i[\ell_i]_q!$ and using Frobenius's form gives $\det\bigl(u_j(\ell_i)\bigr)\prod_{x\in\lambda}[h(x)]_q = \pm h^6$. So $h^{12}\,W_\lambda = [n]_q!\,\det\bigl(u_j(\ell_i)\bigr)^2$.

*The sum.* By the Cauchy–Binet formula,
$$
  \det\Bigl(\sum_{s=0}^{n+3}u_j(s)\,u_k(s)\,X^s\Bigr)_{j,k} = \sum_{\ell_1 > \ell_2 > \ell_3 > \ell_4}\det\bigl(u_j(\ell_i)\bigr)^2\,X^{\ell_1+\ell_2+\ell_3+\ell_4},
$$
where the $\ell_i$ run over $0, \dots, n+3$. The entry on the left is $F_{j+k}(X)$. The coefficient of $X^{n+6}$ is the sum over all shapes in $Z_n$, because no $\ell_i$ exceeds $n + 3$. Multiply it by $[n]_q!$.

*Positivity.* For $q > 0$ all $[m]_q$ with $m \ge 1$ are sums of positive terms. So $[n]_q!$ is positive, and $W_\lambda$ is its product with the square of a unit, hence positive. For $n \ge 2$ there are at least two shapes, $(n)$ and $(n-1, 1)$, so $W_\lambda < Z_n$. If the positive element $Z_n$ is a unit, its inverse is positive, and multiplying by it gives the statements on the quotients. In a field positive elements are units. $\square$
