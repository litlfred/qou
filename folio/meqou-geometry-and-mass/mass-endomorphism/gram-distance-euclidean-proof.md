*Part 1* is the expansion of a squared norm. Expanding the inner product of $v_i - v_j$ with itself by bilinearity and symmetry,
$$
  \lVert v_i - v_j \rVert^2 = \langle v_i, v_i \rangle - 2\langle v_i, v_j \rangle + \langle v_j, v_j \rangle = G_{ii} + G_{jj} - 2G_{ij} = \delta^2(i, j),
$$
where $\langle v, v \rangle = \lVert v \rVert^2$ identifies the diagonal entries of the Gram matrix with squared norms. A square is non-negative, so $\delta^2(i, j) \ge 0$.

*Part 2.* A norm is non-negative, and $d(i, j)^2 = \lVert v_i - v_j \rVert^2 = \delta^2(i, j)$ by part 1.

*Part 3.* Since $d$ is the distance $\lVert v - w \rVert$ of the normed space $V$ evaluated at $v = v_i$, $w = v_j$, it inherits the axioms of that metric. $d(i, i) = \lVert 0 \rVert = 0$. Symmetry holds because $v_j - v_i = -(v_i - v_j)$ and $\lVert -u \rVert = \lVert u \rVert$. For the triangle inequality, write $v_i - v_k = (v_i - v_j) + (v_j - v_k)$ and apply the triangle inequality of the norm.

*Part 4.* A norm vanishes only at the zero vector, so $d(i, j) = 0$ if and only if $v_i - v_j = 0$, that is $v_i = v_j$. As an immediate consequence, the pseudometric $d$ is a metric on $I$ exactly when $i \mapsto v_i$ is injective.
