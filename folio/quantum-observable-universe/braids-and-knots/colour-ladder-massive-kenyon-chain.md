Let $q > 1$, $\lambda = \ln q$, $h = q - q^{-1}$ and $[n] = (q^{n} - q^{-n})/(q - q^{-1})$. Let $T$ be the unknot ladder of Remark \ref{rem:colour-tower-ladder}: the tridiagonal matrix on the sites $k = 1, 2, \dots$ with diagonal $[2]$ and off-diagonal $-1$, whose determinants are the colour values $[k+1]$ and whose pivots are $r_k = [k+1]/[k]$.

1. *Massive chain.* $T = \Delta + m^{2}$, where $\Delta$ is the Laplacian of the path (diagonal $2$, off-diagonal $-1$) and
$$
m^{2} = [2] - 2 = \frac{(q-1)^{2}}{q} = 4\sinh^{2}(\lambda/2) > 0 .
$$
On $N$ sites with Dirichlet ends the Green function is $G_N(i,j) = [\min(i,j)]\,[N+1-\max(i,j)]/[N+1]$, with $[n] = \sinh(n\lambda)/\sinh\lambda$. On $\mathbb Z$ the decaying Green function is $g(x) = q^{-|x|}/h$.

2. *Rhombus angles.* Let $\beta_k \in (0, \pi/2)$ be the angle at the leg of length $\lambda$ in the hyperbolic right triangle with that leg and hypotenuse $(k+1)\lambda$, so that
$$
\cos\beta_k = \frac{\tanh\lambda}{\tanh((k+1)\lambda)} = \frac{(q^{2}-1)(q^{2k+2}+1)}{(q^{2}+1)(q^{2k+2}-1)} .
$$
Equivalently $\beta_k = \pi - 2\alpha_k$, where $\cos^{2}\alpha_k = [k]/([2][k+1])$ is the Jones–Wenzl step angle. In the pivot-normalised ladder $D^{-1/2} T D^{-1/2}$, $D = \operatorname{diag}(r_k)$, the coupling between sites $k$ and $k+1$ and the diagonal at site $k$ are
$$
\frac{1}{\sqrt{r_k r_{k+1}}} = \tan\frac{\beta_k}{2}, \qquad \frac{[2]}{r_k} = [2]^{2}\sin^{2}\frac{\beta_k}{2} .
$$
So each coupling is Kenyon's isoradial conductance $\tan\theta$ of a rhombus with half-angle $\theta = \beta_k/2$ \cite{kenyon2002}, and the colour ladder is a massive one-dimensional Kenyon chain whose rhombus angles are fixed by the hyperbolic right-triangle configuration; no angle is chosen. The weights are Kenyon's critical weights plus a mass term, not the elliptic weights of the massive isoradial Laplacian \cite{boutillier-detiliere-raschel2017}.

3. *Rates.* With $Q = q^{2}$,
$$
\tan^{2}\frac{\beta_k}{2} - \frac1Q = -\frac{Q^{2}-1}{Q\,(Q^{k+2}-1)}, \qquad
\frac{[2]}{r_k} - \Bigl(1 + \frac1Q\Bigr) = -\frac{Q^{2}-1}{Q\,(Q^{k+1}-1)},
$$
whose absolute values are at most $(Q+1)/Q^{k+2}$ and $(Q+1)/Q^{k+1}$. So the chain tends geometrically to the translation-invariant chain with coupling $1/q$, diagonal $1 + q^{-2}$ and shunt $(1 - q^{-1})^{2} = m^{2}/q$, and $\beta_k$ tends to the angle of parallelism $\Pi(\lambda)$, $\cos\Pi(\lambda) = \tanh\lambda$.

4. *The fan is excluded.* Eliminating the hub of a fan over the chain by Kron reduction (Proposition \ref{prop:kron-reduction}) gives every pair of rim vertices $a, b$ that were not adjacent the conductance $c_{au}c_{ub}/d_u \neq 0$. With three or more rim vertices the result is not a path, so it is not the ladder.

5. *A critical planar graph realises the chain.* Let $\theta \in (0, \pi/2)$ satisfy $2\tan^{2}\theta = [2] - 2$, so that
$$
\cos^{2}\theta = \frac{2}{[2]} = \operatorname{sech}\lambda = \sin\Pi(\lambda) .
$$
On the box $\{0, \dots, N+1\} \times \{0, 1, 2\}$ of the square grid put conductance $\cot\theta$ on the horizontal edges and $\tan\theta$ on the vertical ones. These are Kenyon's critical weights for the rectangular isoradial embedding \cite{kenyon2002}. Ground every vertex except the $N$ interior vertices of the middle row, and let $L$ be the Dirichlet Laplacian on those vertices. Then
$$
T = \tan\theta \cdot L .
$$
At each kept vertex the rhombus angles are $2(\pi - 2\theta) + 2(2\theta) = 2\pi$, so every kept vertex is a critical interior vertex, and no vertex is eliminated. The mass $m^{2} = 2\tan^{2}\theta$ is the conductance from the middle row to the two grounded rows: it is the transverse Dirichlet mass of a massless strip.

6. *A ground is necessary.* The Kron reduction of a graph with conductances and no grounded vertex is again such a graph, and its Laplacian has zero row sums. The first row of $T$ sums to $[2] - 1 \neq 0$, so no such reduction is $T$. If a set $B$ is grounded, the row sum of the reduced Laplacian at a vertex is its reduced conductance to $B$. The mass is therefore always supplied by the ground, never by a critical interior.

7. *The rhombic strip is excluded.* For $k \ge 1$ the step angles satisfy $\tan^{2}\alpha_k = [k+2]/[k]$ and
$$
[k+2][k+3] - [k][k+1] = [2][2k+3] > 0 ,
$$
so $\alpha_k + \alpha_{k+1} > \pi/2$. The strip with track directions $2\alpha_k$ therefore turns by $\tau = 2(\alpha_k + \alpha_{k+1}) - \pi > 0$ at every rung, for every $q > 1$, and is never straight. From $[k+1][k+2] - [k][k+3] = [2]$, the angle $\alpha_k$ decreases strictly. From $[k+2] - q^{2}[k] = [2]\,q^{-k}$, $\tan\alpha_k \to q$, so $\tau$ tends to $4\arctan q - \pi = 2\operatorname{gd}\lambda > 0$.

8. *The lattice class is a choice.* In a critical triangular strip, the half-angle is $\theta_1$ along the row and $\theta_2 + \theta_3 = \pi/2 - \theta_1$ across it. Put $x = \tan\theta_2$ and $y = \tan\theta_3$, so that $\tan\theta_1 = (1 - xy)/(x + y)$. The Dirichlet reduction of the strip is proportional to $T$ exactly when
$$
2(x + y)^{2} = m^{2}(1 - xy) .
$$
For every $y \ge 0$ with $2y^{2} < m^{2}$ this has exactly one solution $x > 0$. So the critical triangular strips realising $T$ form a one-parameter family. The square strip of item 5, with one cross edge per side, is the end $y = 0$ of the family, and only there is the angle forced. The family has exactly one mirror-symmetric member, $x = y$, given by $x^{2}(8 + m^{2}) = m^{2}$. The chain therefore does not single out a lattice class: a canonical strip needs a chosen criterion. Minimal degree gives the square strip, and mirror symmetry gives the isosceles triangular strip.
