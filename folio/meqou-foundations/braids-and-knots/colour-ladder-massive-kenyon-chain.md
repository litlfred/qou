Let $q > 1$ in an ordered field (for instance $\mathbb R$), $h = q - q^{-1}$, $[n] = (q^{n} - q^{-n})/(q - q^{-1})$ and $Q = q^{2}$. Let $T$ be the unknot ladder of Remark \ref{rem:colour-tower-ladder}: the tridiagonal matrix on the sites $k = 1, 2, \dots$ with diagonal $[2]$ and off-diagonal $-1$, whose determinants are the colour values $[k+1]$ and whose pivots are $r_k = [k+1]/[k]$. Put
$$
c_k = \frac{(Q-1)(Q^{k+1}+1)}{(Q+1)(Q^{k+1}-1)} .
$$

1. *Massive chain.* $T = \Delta + m^{2}$, where $\Delta$ is the Laplacian of the path (diagonal $2$, off-diagonal $-1$) and
$$
m^{2} = [2] - 2 = \frac{(q-1)^{2}}{q} > 0 .
$$
For all $k, a, b \ge 0$,
$$
[2][k+1] - [k] - [k+2] = 0, \qquad \frac{[2][a+1][b+1] - [a][b+1] - [a+1][b]}{[a+b+2]} = 1 ,
$$
and these are the off-diagonal and diagonal rows of $T\,G_N = 1$ on $N$ sites with Dirichlet ends, for $G_N(i,j) = [\min(i,j)]\,[N+1-\max(i,j)]/[N+1]$. On $\mathbb Z$ the function $g(x) = q^{-|x|}/h$ solves $Tg = \delta_0$: $[2]\,g(0) - 2g(1) = 1$ and $[2]q^{-x-1} - q^{-x} - q^{-x-2} = 0$ for $x \ge 0$.

2. *Coupling and diagonal.* Suppose each pivot $r_k$ has a positive square root in the field, so that the pivot-normalised ladder $D^{-1/2} T D^{-1/2}$, $D = \operatorname{diag}(r_k)$, is defined. Its squared coupling between sites $k$ and $k+1$ and the diagonal at site $k$ are the following elements, which involve no square root:
$$
\frac{1}{r_k r_{k+1}} = \frac{[k]}{[k+2]} = \frac{1 - c_k}{1 + c_k} = \frac{Q(Q^{k}-1)}{Q^{k+2}-1},
\qquad
\frac{[2]}{r_k} = \frac{[2][k]}{[k+1]} = [2]^{2}\,\frac{1 - c_k}{2} = \frac{(Q+1)(Q^{k}-1)}{Q^{k+1}-1} .
$$

3. *Rates.*
$$
\frac{Q(Q^{k}-1)}{Q^{k+2}-1} - \frac1Q = -\frac{Q^{2}-1}{Q\,(Q^{k+2}-1)}, \qquad
\frac{(Q+1)(Q^{k}-1)}{Q^{k+1}-1} - \Bigl(1 + \frac1Q\Bigr) = -\frac{Q^{2}-1}{Q\,(Q^{k+1}-1)},
$$
$$
c_k - \frac{Q-1}{Q+1} = \frac{2(Q-1)}{(Q+1)(Q^{k+1}-1)},
$$
and the first two errors have absolute values at most $(Q+1)/Q^{k+2}$ and $(Q+1)/Q^{k+1}$. So the chain tends geometrically to the translation-invariant chain with coupling $1/q$, diagonal $1 + q^{-2}$ and shunt $1 + q^{-2} - 2q^{-1} = m^{2}/q$.

4. *The fan is excluded.* Eliminating the hub $u$ of a fan over the chain by Kron reduction (Proposition \ref{prop:kron-reduction}) gives every pair of rim vertices $a, b$ that were not adjacent the conductance $c_{au}c_{ub}/d_u \neq 0$; with nonnegative conductances, positive hub conductances and $d_u > 0$, every pair of rim vertices has positive conductance $c_{ab} + c_{au}c_{ub}/d_u$ after the elimination. Among any three distinct sites of $T$ some pair is not coupled. With three or more rim vertices the result is therefore not a path, so it is not the ladder.

5. *A critical planar graph realises the chain.* Let $N \ge 2$ and suppose $t > 0$ satisfies $2t^{2} = [2] - 2$; such a $t$ is a hypothesis, and it exists exactly when $([2] - 2)/2$ has a square root in the field. On the box $\{0, \dots, N+1\} \times \{0, 1, 2\}$ of the square grid put conductance $t^{-1}$ on the horizontal edges and $t$ on the vertical ones; with $t = \tan\theta$ these are Kenyon's critical weights $\cot\theta$, $\tan\theta$ for the rectangular isoradial embedding \cite{kenyon2002}. Ground every vertex except the $N$ interior vertices of the middle row, and let $L$ be the Dirichlet Laplacian on those vertices. Then
$$
T = t\,L, \qquad \frac{1}{1 + t^{2}} = \frac{2}{[2]} .
$$
No vertex is eliminated, and the mass $m^{2} = 2t^{2}$ is the conductance from the middle row to the two grounded rows: it is the transverse Dirichlet mass of a massless strip.

6. *A ground is necessary.* Let $N \ge 2$. The Laplacian of a graph with conductances has zero row sums, and so has every Kron reduction of it, which is again such a graph. The first row of $T$ sums to $[2] - 1 \neq 0$, so the ladder $T$ on $N$ sites is not the Laplacian of any graph with conductances on its sites, and no reduction without a ground is $T$. If a set $S$ is kept and $a \in S$, the row sum of the Laplacian over $S$ at $a$ is the conductance from $a$ to the complement of $S$. The mass is therefore always supplied by the ground, never by a critical interior.

7. *The rhombic strip.* Put $t_k = [k+2]/[k]$ for $k \ge 1$, so that $1 + t_k = [2][k+1]/[k]$. Then $[n] > 0$ for $n \ge 1$, and
$$
[k+2][k+3] - [k][k+1] = [2][2k+3] > 0, \qquad [k+1][k+2] - [k][k+3] = [2], \qquad [k+2] - q^{2}[k] = [2]\,q^{-k} .
$$
So $t_k t_{k+1} > 1$, the sequence $t_k$ decreases strictly, and $t_k - q^{2} = [2]\,q^{-k}/[k]$.

8. *The triangular strips.* On the box of item 5 add the diagonals $(i, r)$–$(i+1, r+1)$, with conductance $a > 0$ on the row edges, $b \ge 0$ on the vertical edges and $d \ge 0$ on the diagonals, and ground the two outer rows and the end columns. The Dirichlet Laplacian on the middle row, times $a^{-1}$, is $T$ whenever $2(b + d) = ([2] - 2)\,a$. With $b = x \ge 0$, $d = y \ge 0$ and $a = (1 - xy)/(x + y)$, where $x + y > 0$ and $xy < 1$ (so that $a > 0$), this condition reads
$$
2(x + y)^{2} = m^{2}(1 - xy) .
$$
For each $y \ge 0$ this curve has at most one point with $x > 0$. At $y = 0$ it is the square strip $2x^{2} = m^{2}$ of item 5, and its only mirror-symmetric points $x = y$ are given by $x^{2}(8 + m^{2}) = m^{2}$.

The identities in items 1, 2, 3 and 7 hold in any commutative ring in which $q$, $h$ and the elements divided by are units, and $2$ as well in item 2. The order is used only for the inequalities.
