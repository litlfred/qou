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

Whether the chain is the Kron reduction of a critical (massless) isoradial planar graph is open. The fan is excluded by item 4. The rhombic strip with track directions $2\alpha_k$ is excluded only numerically.
