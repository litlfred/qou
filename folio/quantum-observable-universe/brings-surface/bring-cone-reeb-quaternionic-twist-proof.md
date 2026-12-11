The three operators are right-multiplications, so composing them
multiplies on the right in the opposite order: for $p \in \mathbb{H}$,

$$
  (M_y \circ M_x)(p) \;=\; (p\,x)\,y \;=\; p\,(xy).
$$

Hence

$$
  [M_x, M_y](p)
  \;=\; p\,(xy) - p\,(yx)
  \;=\; p\,(xy - yx).
$$

For distinct imaginary units the quaternion relations give $xy = -yx$ and
$xy = x \cdot y$ in the cyclic sense $\mathbf{i}\mathbf{j} = \mathbf{k}$,
$\mathbf{j}\mathbf{k} = \mathbf{i}$, $\mathbf{k}\mathbf{i} = \mathbf{j}$.
Therefore $xy - yx = 2(x \cdot y)$ and

$$
  [M_x, M_y](p) \;=\; 2\,p\,(x \cdot y) \;=\; 2\,M_{x \cdot y}(p).
$$

Taking $(x,y) = (\mathbf{i},\mathbf{j}), (\mathbf{j},\mathbf{k}),
(\mathbf{k},\mathbf{i})$ gives the three stated brackets. Right-multiplication
rather than left is what produces the $+2$ rather than $-2$; the same
computation with left multiplication yields the opposite sign.

The split case runs the same computation with a different multiplication
table. In the split quaternions $\mathbf{i}^2 = -1$ but $\mathbf{j}^2 =
\mathbf{k}^2 = +1$, with $\mathbf{k} = \mathbf{i}\mathbf{j}$. The products
$\mathbf{i}\mathbf{j} = \mathbf{k}$ and $\mathbf{k}\mathbf{i} = \mathbf{j}$
are unchanged, and the units still anticommute, so $[M_i, M_j] = 2M_k$ and
$[M_k, M_i] = 2M_j$ as before. But $\mathbf{j}\mathbf{k} =
\mathbf{j}\mathbf{i}\mathbf{j} = -\mathbf{i}\mathbf{j}^2 = -\mathbf{i}$,
so $[M_j, M_k] = -2M_i$: the sign of $\mathbf{j}^2$ is the sign that flips.
Evaluated at $p = 1$ the two brackets $[M_j, M_k]$ are $-2\mathbf{i}$ and
$+2\mathbf{i}$; their $\mathbf{i}$-components differ by $4$, which is non-zero
when $R$ has characteristic zero, so the two are distinct.

Nothing in the argument uses an ordering, a radical, or any other archimedean
construct — only the quaternion multiplication table — so the statement holds
over a generic commutative ring and specializes to $\mathbb{H} =
\mathrm{Quaternion}\,\mathbb{R}$, the local model of the cone at its smooth points.
$\blacksquare$
