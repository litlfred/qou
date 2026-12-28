*Let $K$ be a commutative ring and $q \in K^\times$ a unit. Put $[m]_q = q^{m-1} + q^{m-3} + \cdots + q^{1-m}$ and $[m]_q! = [1]_q \cdots [m]_q$. Let $n \ge 0$, and suppose that $[m]_q$ is a unit for $1 \le m \le n + 3$. For a partition $\lambda$ of $n$ put*
$$
  W_\lambda = \frac{[n]_q!}{\prod_{x \in \lambda}[h(x)]_q^2}, \qquad Z_n = \sum_{\lambda \vdash n,\ \ell(\lambda) \le 4} W_\lambda,
$$
*where $h(x)$ is the hook length and $\ell(\lambda)$ the number of rows. Then*
$$
  (q - q^{-1})^{12}\,Z_n = [n]_q!\;\bigl[X^{n+6}\bigr]\,\det\bigl(F_{j+k}(X)\bigr)_{0 \le j,k \le 3}, \qquad F_m(X) = \sum_{s=0}^{n+3}\frac{q^{(2m-6)s}}{([s]_q!)^2}\,X^s .
$$

*If $K$ is ordered and $q > 0$, every $W_\lambda$ is positive. If also $n \ge 2$, then $W_\lambda < Z_n$ for each shape with at most four rows. If moreover $Z_n$ is a unit, the numbers $W_\lambda / Z_n$ of these shapes add up to $1$, and for $n \ge 2$ each lies strictly between $0$ and $1$. If $K$ is an ordered field and $q > 0$, all these conditions hold.*

Where $q - q^{-1}$ is a unit, as when $K$ is a field and $q^2 \ne 1$, the first formula gives $Z_n$ itself. At $q = 1$ both of its sides are $0$, while the statements on the weights still hold.

Four rows are what the spin and isospin of a nucleon allow: the shapes with at most four rows are the ones that occur in $(K^4)^{\otimes n}$, as in [the four-row proposition](#prop:jucys-murphy-four-row-wigner-cusp). The sum has more and more terms as $n$ grows, but the right side is always one coefficient of a determinant of fixed size, whose entries are polynomials of degree at most $n + 3$. The last statement makes $W_\lambda/Z_n$ a probability distribution on the four-row shapes. The single weights $W_\lambda$ are not probabilities: for $n = 2$ the two weights are both $1/[2]_q$ and their sum is $2/[2]_q$, which is not $1$.
