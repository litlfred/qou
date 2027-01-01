Let a group $G$ act on a set $P$, and let $H$ be a group. Call a map $D \colon G \times P \to H$ a *cocycle* if
$$
  D(\gamma\gamma', p) = D(\gamma, \gamma' p)\, D(\gamma', p) \qquad \text{for all } \gamma, \gamma' \in G,\ p \in P .
$$
For $F \colon P \to H$ put $(F|_D \gamma)(p) = F(\gamma p)\, D(\gamma, p)$. Given cocycles $D_U, D_V$ and maps $U, V \colon P \to H$, put $M(p) = V(p)^{-1} U(p)$ and say that the *modularity relation holds for $\gamma$* if
$$
  M(p) = D_V(\gamma, p)^{-1}\, (M|_{D_U} \gamma)(p) \qquad \text{for all } p \in P .
$$
Let $S = \begin{pmatrix} 0 & -1 \\ 1 & 0 \end{pmatrix}$ and $T = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ in $\mathrm{SL}(2, \mathbb{Z})$.

1. *(Modularity on generators.)* If the modularity relation holds for every element of a set $s \subseteq G$ that generates $G$, it holds for every $\gamma \in G$. In particular, for any action of $\mathrm{SL}(2, \mathbb{Z})$ on $P$, any cocycles $D_U, D_V$ and any $U, V$: if the modularity relation holds for $S$ and for $T$, it holds for every $\gamma \in \mathrm{SL}(2, \mathbb{Z})$.

2. *(Extension of a cocycle trivial at $T$.)* Let $\mathrm{SL}(2, \mathbb{Z})$ act on a set $X$, let $A$ be a monoid, let $\mathrm{dom} \subseteq X$ be a subset stable under the action, and let $\Omega \colon \mathrm{SL}(2, \mathbb{Z}) \times X \to A$ satisfy $\Omega(\alpha\beta, x) = \Omega(\alpha, \beta x)\, \Omega(\beta, x)$ and $\Omega(T, x) = 1$ for all $\alpha, \beta$ and all $x \in \mathrm{dom}$. For each $\gamma$ let $\mathrm{cut}(\gamma) \subseteq X$, and let "$F$ is regular at $x$" be a relation between maps $F \colon X \to A$ and points $x \in X$. Assume:
   - $\mathrm{cut}(T^{k}\gamma) \subseteq \mathrm{cut}(\gamma)$ for all $k \in \mathbb{Z}$ and all $\gamma$;
   - for $\varepsilon = \pm 1$, $\alpha = S^{\varepsilon}$ and every $\gamma = \begin{pmatrix} a & b \\ c & d \end{pmatrix}$ with $\varepsilon c \ge 0$, $\varepsilon c' > 0$ for the lower left entry $c'$ of $\alpha\gamma$, and lower row not $(0, -1)$: every $x \in \mathrm{cut}(\alpha\gamma)$ has $x \in \mathrm{cut}(\gamma)$ and $\gamma x \in \mathrm{cut}(\alpha)$;
   - $x \in \mathrm{cut}(S^{-1})$ implies $S^{-1} x \in \mathrm{cut}(S)$;
   - the constant map $1$ is regular everywhere; if $F$ and $F'$ are regular at $x$, so is $y \mapsto F(y) F'(y)$; and if $x \in \mathrm{cut}(\gamma)$ and $F$ is regular at $\gamma x$, then $y \mapsto F(\gamma y)$ is regular at $x$.

   Suppose $F, F^{\ast} \colon X \to A$ satisfy $F(x) = \Omega(S, x)$ and $F^{\ast}(x) F(x) = 1$ for $x \in \mathrm{dom}$, and both are regular at every point of $\mathrm{cut}(S)$. Then for every $\gamma \in \mathrm{SL}(2, \mathbb{Z})$ whose lower row is not $(0, -1)$ there is $H_\gamma \colon X \to A$ with $H_\gamma(x) = \Omega(\gamma, x)$ for $x \in \mathrm{dom}$, regular at every point of $\mathrm{cut}(\gamma)$.

In the work of Garoufalidis and Wheeler on modular $q$-holonomic modules \cite{garoufalidis-wheeler-modular}, $U$ and $V$ are fundamental solutions of a linear $q$-difference equation with values in invertible matrices, $\mathrm{SL}(2, \mathbb{Z})$ acts by $\gamma(z, \tau) = \bigl(z/(c\tau + d), (a\tau + b)/(c\tau + d)\bigr)$, and $D(\gamma, (z, \tau)) = \mathrm{diag}\bigl((c\tau + d)^{-\kappa}\bigr)$ is the weight-$\kappa$ automorphy factor, whose cocycle law is $j(\gamma\gamma', \tau) = j(\gamma, \gamma'\tau)\, j(\gamma', \tau)$. Part 1 is their Theorem 1.2(a). Here it is a statement about arbitrary groups and arbitrary cocycles, so it covers every weight at once. Part 2 is the algebraic reduction in their proof of Theorem 1.2(c): the regions $\mathrm{cut}(\gamma)$ stand for cut planes, and "regular" for holomorphic or meromorphic. The regions enter only through the listed inclusions, and no analysis is used.

Part 1 is pointwise: $U(p)$ and $V(p)$ are assumed invertible at every point, and poles are not modelled. In part 2 regularity is an abstract relation.
