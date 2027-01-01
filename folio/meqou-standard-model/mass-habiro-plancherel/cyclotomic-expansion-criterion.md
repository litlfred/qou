Let $\mathbb{A} = \mathbb{Z}[z^{\pm 1}]$, and read the cyclotomic polynomials $\Phi_r \in \mathbb{Z}[z]$ in $\mathbb{A}$. For $N \ge 1$ and $i \ge 0$ put
$$
  u_N = z^N + z^{-N}, \qquad \pi_i(N) = \prod_{j=1}^{i} (u_N - u_j) .
$$
Let $J$ be a function from the integers $N \ge 1$ to $\mathbb{A}$, and consider the two conditions:

- **(I)** for every $K \ge 0$ there are an integer $c \ge 0$ and a polynomial $P \in \mathbb{A}[X]$ with $z^{cN} J(N) = P(z^N)$ for all $1 \le N \le K$;
- **(S)** for all integers $0 < N < r$, $\Phi_r$ divides $J(r - N) - J(N)$ in $\mathbb{A}$.

Then there are $a_0, a_1, a_2, \ldots \in \mathbb{A}$ with
$$
  J(N) \;=\; \sum_{i=0}^{N-1} a_i\, \pi_i(N) \qquad \text{for all } N \ge 1
$$
if and only if $J$ satisfies (I) and (S).

Condition (I) says that $J$ is, up to a power of $z^N$, a polynomial function of $z^N$ on every finite range of colours. Condition (S) is a congruence version of the symmetry $z^N \mapsto z^{-N}$: modulo $\Phi_r$ one has $z^{r-N} \equiv z^{-N}$. A sum of the displayed shape is a cyclotomic expansion in the sense of Habiro \cite{habiro2008}. [The coloured Jones polynomials of every knot have one](#meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion), because they satisfy (I) and (S); the proposition characterises the functions of the colour that have one, and its proof does not use knots.

As an immediate consequence of the "only if" direction, the twist knots give examples. Take $z = q^2$. Then $\{N + j\}\{N - j\} = q^{2N} + q^{-2N} - q^{2j} - q^{-2j} = u_N - u_j$, and the coefficients $f_{p,i}$ of [the twist-knot coloured Jones theorem](#meqou-geometry-and-mass:thm:coloured-jones-twist-knots) lie in $\mathbb{Z}[q^{\pm 2}]$, because $i(i+3)$ is even and $C_{k,i}(q^{\pm 2}) \in \mathbb{Z}[q^{\pm 2}]$. So that theorem writes $J_{K_p}(N) = [N]\, J'_p(N)$ with $J'_p(N) = \sum_{i<N} f_{p,i}\, \pi_i(N)$, and $J'_p$ satisfies (I) and (S) with $z = q^2$.
