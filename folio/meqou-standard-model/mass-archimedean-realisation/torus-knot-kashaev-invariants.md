> *General Volume 1 foundation:* The Kashaev invariants and zero exponential volume growth of all torus knots $T(s, t)$ are proved in Volume 1 ([torus-knot Kashaev invariants](#meqou-geometry-and-mass:thm:torus-knot-kashaev-volume-zero)).

Let $1 < s < t$ be coprime, and let $J_N$ be the coloured Jones polynomials of [the torus knot $T(s,t)$](#thm:torus-knot-coloured-jones), given by the closed braid $\beta_{s,t}$ or $\beta_{t,s}$. Let $K_N$ be the value of $J_N$ at $q = e^{2\pi i/N}$, taken at $u = e^{\pi i/(2N)}$.

1. $K_N$ is Kashaev's invariant: closing all strands of the braid but the first with Kashaev's $R$-matrix of dimension $N$ gives $K_N$ times the identity.

2. There are numbers $R_N$ with $R_N \to 1$ such that for all $N \ge 1$
$$
  e^{2\pi i c/N}\, K_N \;=\; R_N + \sqrt{2st}\; N^{3/2}\, e^{-3\pi i/4}\, F_N ,
  \qquad c = \frac{(st - s - t)^2}{4st} - \frac{(s-1)(t-1)}{2},
$$
where, with $B_2(x) = x^2 - x + \tfrac16$,
$$
  F_N \;=\; \sum_{k=0}^{2st-1} (-1)^k \sin\frac{\pi k}{s}\, \sin\frac{\pi k}{t}\; B_2\!\Bigl(\frac{k}{2st}\Bigr)\, e^{-\pi i N k^2/(2st)} .
$$

3. There is a constant $A$ such that $\tfrac12 \le |K_N| \le A\, N^{3/2}$ for all large $N$.

4. The exponential growth rate is zero:
$$
  \lim_{N \to \infty} \frac{2\pi}{N} \log |K_N| = 0 .
$$

Item 4 is the [volume conjecture](#conj:kashaev-volume-conjecture) for torus knots, whose complements [have volume zero](#meqou-geometry-and-mass:prop:torus-link-simplicial-volume-zero). It is the theorem of Kashaev and Tirkkonen \cite{kashaev-tirkkonen2014}; the expansion was studied further by Dubois and Kashaev \cite{dubois-kashaev2007}. Only the $k$ divisible by neither $s$ nor $t$ contribute to $F_N$, and $F_N$ depends only on $N$ modulo $4st$. The growth is at most of order $N^{3/2}$. It has exactly this order along each residue class of $N$ modulo $4st$ on which $F_N \ne 0$, and $K_N$ stays bounded along the others.
