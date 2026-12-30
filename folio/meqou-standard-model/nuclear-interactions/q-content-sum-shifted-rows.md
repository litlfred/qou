*Let $R$ be a commutative ring and $q \in R$ a unit. Let $[m]_q = q^{m-1} + q^{m-3} + \dots + q^{1-m}$ for $m \ge 0$ and $[-m]_q = -[m]_q$, so that $(q - q^{-1})[m]_q = q^m - q^{-m}$ for every integer $m$. Let $\lambda = (\lambda_0, \dots, \lambda_{r-1})$ be a list of row lengths and $\ell_i = \lambda_i - i$. Then*
$$
  (q - 1)(q - q^{-1})\sum_{x \in \lambda}[c(x)]_q
  = \sum_{i=0}^{r-1}\bigl(q^{\ell_i} + q^{1-\ell_i}\bigr) - \sum_{i=0}^{r-1}\bigl(q^{-i} + q^{1+i}\bigr),
$$
*where $c(x)$ is the content of the box $x$, the column minus the row.*

The second sum depends only on the number of rows. The first does not change when the numbers $\ell_i$ are permuted, or when one $\ell_i$ is replaced by $1 - \ell_i$. The Harish-Chandra theorem asks for invariance under permutations, among other conditions, of the eigenvalue of a central element of the quantum group $U_q(\mathfrak{gl}_r)$. The content sum itself, from which [the full-twist proposition](#prop:uqsu4-casimir-from-full-twist) obtains the Casimir, is $\sum_i \tfrac12(\ell_i^2 - \ell_i) - \sum_i \tfrac12 i(i+1)$ and has the same two symmetries. The proposition does not name a central element of the quantum group with this eigenvalue. With $q^2$ in place of $q$, $(q^2 - q^{-2})[c]_{q^2} = q^{2c} - q^{-2c}$ is the eigenvalue of $J - J^{-1}$ for a multiplicative Jucys–Murphy element $J$ at a box of content $c$.
