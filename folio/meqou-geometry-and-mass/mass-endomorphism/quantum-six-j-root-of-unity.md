*Let $R$ be a commutative ring, $\delta \in R$ and $r \ge 2$. Assume that $[r] = 0$ and that $[1], \dots, [r-1]$ are units of $R$. The tetrahedra $S$ and the face weights $\theta^{-1}$ are those of [the generic identities](#prop:quantum-six-j-identities), and $\theta(a,b,c)^{-1}$ is read as $0$ when its denominator $[s+1]!$ is $0$. All colours below are at most $r-2$.*

1. *Pentagon. For five points $0,\dots,4$ and colours on all their edges except $13$,*

$$
\sum_{x=0}^{r-2} (-1)^x [x+1]\;\frac{S(0123)\,S(0134)\,S(1234)}{\theta(013)\,\theta(123)\,\theta(134)} \;=\; \frac{S(0124)\,S(0234)}{\theta(024)} .
$$

2. *Orthogonality. If $(a,j,b)$ and $(j,d,c)$ are faces with half perimeter at most $r-2$, then*

$$
\frac{(-1)^j[j+1]}{\theta(a,j,b)\,\theta(j,d,c)} \sum_{x=0}^{r-2} (-1)^x[x+1]\,\frac{S_j(x)\,S_{j'}(x)}{\theta(a,d,x)\,\theta(b,x,c)} = \delta_{j j'} .
$$

Call a face *good* if its half perimeter is at most $r-2$. If some face of a tetrahedron is not good, then $S = 0$. So both sums run in fact only over those $x$ for which every face with the edge $x$ is good. This is the truncated Clebsch–Gordan rule \cite{kirillov-reshetikhin1989}, and the statement says that recoupling is consistent after the truncation \cite{kauffman-lins1994}.

For $\delta = q + q^{-1}$ the assumption holds over any commutative ring $R$ (not only over a field) whenever $q^{2r} = 1$ and $q^{2n} - 1$ is a unit for $0 < n < r$, that is, whenever $q^2$ is an $r$-th root of unity with invertible lower cyclotomic differences. If $\delta^2 = \delta + 1$, then $[1], [2], [3], [4], [5]$ are $1, \delta, \delta, 1, 0$, so the case $r = 5$ holds over $\mathbb{Z}[\varphi]$, where $\varphi$ is the golden ratio.
