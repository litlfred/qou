*Write $\{k\} = q^k - q^{-k}$, $[k] = \{k\}/\{1\}$, and $[k]! = [1][2] \cdots [k]$, and let $J_{B_3}(N) \in \mathbb{Z}[q^{\pm 1}]$ be the $N$-dimensional Jones polynomial of the closed braid $(\sigma_1\sigma_2^{-1})^3$ with every component labelled by the $N$-dimensional irreducible representation of $\mathcal{U}_q(\mathfrak{sl}_2)$, normalised to be $1$ at the unknot. For all $N \ge 1$,*

$$
  J_{B_3}(N) \;=\; \sum_{i=0}^{N-1} (-1)^i \begin{bmatrix} N + i \\ 2i + 1 \end{bmatrix}^2 \{1\}^{4i}\, [i]!^2 \prod_{j=1}^{i} [N+j][N-j] .
$$

*The terms are Laurent polynomials with integer coefficients, so the formula holds for every invertible $q$ in every commutative ring.*

**Scope and root-of-unity specialisation.** The closure of $(\sigma_1\sigma_2^{-1})^3$ is the Borromean rings \cite{rolfsen}. The formula is due to Habiro \cite{habiro2000}, who computed it from the Kauffman bracket of cables. At the root of unity $q = e^{\pi i/N}$ ($q^2 = \zeta_N$), one has $\{N+j\} = -\{j\}$ and $\{N-j\} = \{j\}$, so the $i$-th term becomes $\begin{bmatrix} N + i \\ 2i + 1 \end{bmatrix}^2 (\{1\}\{2\}\cdots\{i\})^4$, which vanishes for $2i + 1 < N$ and is strictly positive for $2i + 1 \ge N$, yielding the Kashaev invariant $\langle B_3 \rangle_N$.
