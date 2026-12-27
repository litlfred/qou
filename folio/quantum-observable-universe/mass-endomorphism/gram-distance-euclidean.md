Let $V$ be a real inner product space, let $I$ be a set, and let $(v_i)_{i \in I}$ be a family in $V$. Write $G_{ij} = \langle v_i, v_j \rangle$ for its Gram matrix, and put
$$
  \delta^2(i, j) = G_{ii} + G_{jj} - 2\, G_{ij}, \qquad d(i, j) = \lVert v_i - v_j \rVert .
$$

1. $\delta^2(i, j) = \lVert v_i - v_j \rVert^2$ for all $i, j \in I$. In particular $\delta^2(i, j) \ge 0$.
2. $d(i, j) \ge 0$ (immediate, $d$ being a norm) and $d(i, j)^2 = \delta^2(i, j)$.
3. $d$ is a pseudometric on $I$: $d(i, i) = 0$, $d(i, j) = d(j, i)$, and $d(i, k) \le d(i, j) + d(j, k)$.
4. $d(i, j) = 0$ if and only if $v_i = v_j$.

By part 2, $d(i, j)$ is the non-negative square root of the expression $G_{ii} + G_{jj} - 2G_{ij}$ computed from the Gram matrix alone; it is unique because a non-negative real number has only one non-negative square root, an immediate consequence. The statement starts from the vectors; that every real positive semidefinite matrix is the Gram matrix of some family of vectors is the standard spectral factorisation and is not part of this proposition. Part 4 says $d$ separates two indices exactly when their vectors differ; this is why a degenerate Gram form must be quotiented by its radical (compare Proposition \ref{prop:gram-degeneracy-blocks-connes}).
