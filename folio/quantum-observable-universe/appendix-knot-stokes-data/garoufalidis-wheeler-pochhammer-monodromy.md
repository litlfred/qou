Let $q, t \in \mathbb{C}$ with $t \neq 0$ and $0 < |q| < 1$. Put
$$
  (x; q)_\infty = \prod_{i \ge 0}(1 - x q^{i}), \qquad
  \Theta(t, q) = \sum_{k \in \mathbb{Z}} (-1)^k q^{k(k+1)/2}\, t^k ,
$$
and, writing $a^{-1} = 0$ when $a = 0$,
$$
  f(t) = (qt; q)_\infty, \qquad
  g(t) = \Theta(t, q)\,\bigl((t^{-1}; q)_\infty\, (q; q)_\infty\bigr)^{-1}, \qquad
  \mathsf{M}(t) = f(t)\, g(t)^{-1} .
$$
If $\Theta(t, q) \neq 0$, then
$$
  \mathsf{M}(t) = 1 .
$$

In the work of Garoufalidis and Wheeler \cite{garoufalidis-wheeler-modular}, $f$ and $g$ are the solutions near $t = 0$ and $t = \infty$ of the first-order $q$-difference equation $(1 - qt)\,y(qt) = y(t)$, and $\mathsf{M} = f/g$ is its monodromy. This is the monodromy part of their Theorem 1.5. The input is the Jacobi triple product $\Theta(t, q) = (qt; q)_\infty\, (t^{-1}; q)_\infty\, (q; q)_\infty$ \cite{gasper-rahman-2004}. The other half of Theorem 1.5, the modularity of the cocycle $\Omega_S$, is not stated here.
