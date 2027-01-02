Roy's theorem says: let $M$ be a $2 \times 3$ matrix with entries in $\mathcal{P}_1$. If its two rows are linearly independent over
$\overline{\mathbb{Q}}$ and its three columns are too, then $M$ has rank $2$ \cite{roy1992}. We use a matrix of rank $1$.

Put $\lambda = \ln 2$. It is transcendental [by item 3](#prop:polylog-weight-filtration), since $e^\lambda = 2$. So $1, \lambda, \lambda^2, \lambda^3$ are linearly
independent over $\overline{\mathbb{Q}}$. The matrix
$$
  \begin{pmatrix} 1 & \lambda & \lambda^2 \\ \lambda & \lambda^2 & \lambda^3 \end{pmatrix}
$$
has rank $1$, because the second row is $\lambda$ times the first. Its rows are independent over $\overline{\mathbb{Q}}$, and so are its columns. By Roy's
theorem not all entries are in $\mathcal{P}_1$. The entries $1$ and $\lambda$ are, so $\lambda^2 \notin \mathcal{P}_1$ or $\lambda^3 \notin \mathcal{P}_1$.

In the first case $\lambda^2 = \lambda \cdot \lambda$ is an element of $\mathcal{P}_2$ outside $\mathcal{P}_1$. In the second case we may suppose
$\lambda^2 \in \mathcal{P}_1$. Then $\lambda^3 = \lambda \cdot \lambda^2$ is a product of two elements of $\mathcal{P}_1$, so it is in $\mathcal{P}_2$, and it is outside $\mathcal{P}_1$.
$\square$
