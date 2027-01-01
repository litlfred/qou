*Let $R$ be a commutative ring and $q \in R$. For $s \in \mathbb{Z}$ define a polynomial $P_s \in R[X]$ of degree at most one by*
$$
  P_s = 1 + (q + q^3 + \cdots + q^{2s-1})\,X \quad (s \ge 0), \qquad
  P_{-m} = q^{2m-1} - (1 + q^2 + \cdots + q^{2m-2})\,X \quad (m \ge 1).
$$
*For a Young shape $\lambda$ let $W_\lambda = \prod P_{j - i}$, the product over the cells of $\lambda$ in row $i$ and column $j$, counted from $0$, and let $m_\lambda$ be the number of cells with $j - i = -2$. Then*
$$
  \big((q^2 + 1)X - q^3\big)^{m_\lambda} \;\text{ divides }\; W_\lambda \text{ in } R[X].
$$
*If $z \in R$ satisfies $(q^2 + 1)z = q^3$ and $\lambda$ has at least three rows, then $W_\lambda(z) = 0$.*

Up to a power of $q$, $W_\lambda(z)$ is the numerator of the hook-content formula for [the Markov weight $y_\lambda$](#meqou-foundations:prop:wenzl-markov-trace-weights) of a trace with $\operatorname{tr}(\sigma_i) = z$ \cite{wenzl1988}. The shapes with a cell of content $-2$ are those with three or more rows. So the last statement is the known fact that only shapes with one or two rows contribute at $z = q^3/(q^2+1)$. The first statement adds a lower bound, $m_\lambda$, for the order to which the others vanish there. For example, $(1,1,1)$ has $m_\lambda = 1$, and $(3,3,3,3)$ has $m_\lambda = 2$. A renormalised trace that divides by the factor $(q^2+1)X - q^3$ once, in the manner of \cite{geer-patureau-mirand-turaev-2009}, still vanishes on the shapes with $m_\lambda \ge 2$.
