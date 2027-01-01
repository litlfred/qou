Let $R$ be a commutative ring and $q \in R$. For $m \ge 0$ put
$$
  \langle m \rangle_q = \sum_{i=0}^{m-1} q^{2i}, \qquad
  \Delta_m(q) = \sum_{j=0}^{m-1} (-q)^j .
$$
Then for every $n \ge 0$ and $m \ge 0$:

1. $\langle n+1 \rangle_q - q\,\langle n \rangle_q = \Delta_{2n+1}(q)$.
2. $(1+q)\,\Delta_m(q) = 1 - (-q)^m$; in particular $(1+q)\,\Delta_{2n+1}(q) = 1 + q^{2n+1}$, and hence $(1+q)\bigl(\langle n+1 \rangle_q - q\,\langle n \rangle_q\bigr) = 1 + q^{2n+1}$.
3. $\displaystyle\sum_{j=0}^{2n} (-1)^j\, q^{2n-j} = \Delta_{2n+1}(q)$.
4. $\langle 2 \rangle_q - q\,\langle 1 \rangle_q = 1 - q + q^2$ and $\langle 3 \rangle_q - q\,\langle 2 \rangle_q = 1 - q + q^2 - q^3 + q^4$.

$\Delta_m$ is [the Alexander polynomial of the $(2, m)$ torus link](#meqou-foundations:prop:one-variable-alexander-torus), normalised for $m \ge 1$ to have constant term $1$. For odd $m$, a knot, its usual form is $(1 + t^m)/(1+t)$ \cite{rolfsen,lickorish1997}. Part 2 is that formula with the division cleared, so it holds even where $1+q$ is not invertible. When $q$ is a unit, $\langle m \rangle_q = q^{m-1}[m]_q$ with the symmetric $q$-integer $[m]_q$ of Definition \ref{def:q-step}, $[m]_q = q^{m-1} + q^{m-3} + \cdots + q^{-(m-1)}$, and part 1 reads $q^n\bigl([n+1]_q - [n]_q\bigr) = \Delta_{2n+1}(q)$: consecutive symmetric $q$-integers differ by the symmetrised Alexander polynomial $q^{-n}\Delta_{2n+1}(q)$ of $T(2, 2n+1)$. Part 3 is the palindromic symmetry $\Delta_{2n+1}(q) = q^{2n}\Delta_{2n+1}(q^{-1})$, written without inverses. Part 4 is the case $n = 1$, the trefoil $T(2,3)$, and $n = 2$, the knot $T(2,5)$. As an immediate consequence of part 1, $\langle n+1 \rangle_q = q\,\langle n \rangle_q$ exactly when $q$ is a root of $\Delta_{2n+1}$.
