The content of a cell measures how far it sits from the main diagonal of the Young diagram, with sign: positive to the right of the diagonal, negative below it. Transposing reflects the diagram in that diagonal, so it carries each cell to a cell at the same distance on the other side. The contents of a diagram and of its transpose are therefore the same list of numbers with the signs reversed, and their sums cancel.

*Cell level.* The cell in row $r$ and column $\mathrm{col}$ has content $c(r, \mathrm{col}) = \mathrm{col} - r$. Its mirror image in the diagonal is the cell in row $\mathrm{col}$ and column $r$, with content $c(\mathrm{col}, r) = r - \mathrm{col}$. The two add to zero.

*Partition level.* The transpose $\lambda^T$ is, by definition, the set of mirror images $\{(\mathrm{col}, r) : (r, \mathrm{col}) \in \lambda\}$, and the map $(r, \mathrm{col}) \mapsto (\mathrm{col}, r)$ is a bijection from the cells of $\lambda$ onto those of $\lambda^T$. Reindexing the second sum along this bijection,

$$
  \sum_{x \in \lambda} c(x) + \sum_{y \in \lambda^T} c(y)
  \;=\; \sum_{(r,\mathrm{col}) \in \lambda} \bigl( c(r, \mathrm{col}) + c(\mathrm{col}, r) \bigr)
  \;=\; 0 ,
$$

since each bracket vanishes by the cell-level identity. The argument uses nothing beyond the list of cells, so it holds equally when $\lambda$ is given as any finite list of cells, with $\lambda^T$ the list of mirror images.

*Self-dual partitions.* If $\lambda = \lambda^T$, the two sums are equal, so twice the content sum is $0$. The content sum is an integer, hence it is $0$.

For example, $\lambda = (2, 1)$ has cells $(0,0), (0,1), (1,0)$ with contents $0, 1, -1$, and it is self-dual, so the sum is $0$. The pair $\lambda = (3)$ and $\lambda^T = (1,1,1)$ has contents $0, 1, 2$ and $0, -1, -2$, with sums $3$ and $-3$.

In the application to the chirality coefficient, the cancellation pairs the term of $\lambda$ with that of $\lambda^T$. Factoring out $c(\lambda)$ from each pair leaves $w_\lambda \chi^\lambda(\beta) - w_{\lambda^T}\chi^{\lambda^T}(\beta)$, and this becomes $w_\lambda\bigl[\chi^\lambda(\beta) - \chi^{\lambda^T}(\beta)\bigr]$ when the weights of a pair agree, $w_\lambda = w_{\lambda^T}$. $\square$
