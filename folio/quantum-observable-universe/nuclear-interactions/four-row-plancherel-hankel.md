*Let $K$ be a field and $q \in K$ with $q \ne 0$ and $q \ne q^{-1}$. For $n \ge 0$ and a partition $\lambda$ of $n$ put*
$$
  W_\lambda = \frac{[n]_q!}{\prod_{x \in \lambda}[h(x)]_q^2}, \qquad Z_n = \sum_{\lambda \vdash n,\ \ell(\lambda) \le 4} W_\lambda,
$$
*where $h(x)$ is the hook length, $\ell(\lambda)$ the number of rows, $[m]_q = (q^m - q^{-m})/(q - q^{-1})$ and $[m]_q! = [1]_q \cdots [m]_q$. Suppose $[m]_q! \ne 0$ for $m \le n + 6$. Then*
$$
  Z_n = \frac{[n]_q!}{(q - q^{-1})^{12}}\;\bigl[X^{n+6}\bigr]\,\det\bigl(F_{j+k}(X)\bigr)_{0 \le j,k \le 3}, \qquad F_m(X) = \sum_{s=0}^{n+6}\frac{q^{(2m-6)s}}{([s]_q!)^2}\,X^s .
$$

*If $K$ is an ordered field and $q > 1$, the condition on $[m]_q!$ holds. For the shapes with at most four rows, every $W_\lambda$ is positive and the numbers $W_\lambda / Z_n$ add up to $1$. For $n \ge 2$ each of these numbers lies strictly between $0$ and $1$.*

Four rows are what the spin and isospin of a nucleon allow: the shapes with at most four rows are the ones that occur in $(K^4)^{\otimes n}$, as in [the four-row proposition](#prop:jucys-murphy-four-row-wigner-cusp). The sum has more and more terms as $n$ grows, but the right side is always one coefficient of a determinant of fixed size, whose entries are polynomials of degree $n + 6$. The last statement makes $W_\lambda/Z_n$ a probability distribution on the four-row shapes. The single weights $W_\lambda$ are not probabilities: for $n = 2$ the two weights are both $1/[2]_q$ and their sum is $2/[2]_q$, which is not $1$.
