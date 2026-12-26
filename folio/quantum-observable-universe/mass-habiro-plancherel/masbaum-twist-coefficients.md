Let $K$ be a commutative ring and $A \in K^\times$. Following \cite{masbaum2003}, §1–§2, put $a = A^2$ and $\{n\} = a^n - a^{-n}$, and suppose that $\{n\}$ is a unit for every $n \ge 1$. If $K$ is a field, this holds when $A$ is not a root of unity, for instance in $K = \mathbb{Q}(A)$. Put $[n] = \{n\}/\{1\}$ and $[n]! = [1][2]\cdots[n]$, and
$$
  \mu_i = (-1)^i A^{i^2 + 2i}, \qquad \lambda_i = -a^{i+1} - a^{-i-1}, \qquad R_n(z) = \prod_{i=0}^{n-1} \bigl(z - \lambda_{2i}\bigr).
$$
For $p \in \mathbb{Z}$ and $n \ge 0$ let
$$
  c_{n,p} = \frac{1}{(a - a^{-1})^{2n}} \sum_{k=0}^{n} \frac{(-1)^k\, \mu_{2k}^{\,p}\, [2k+1]}{[n+k+1]!\,[n-k]!} .
$$

1. For every $m \ge 0$,
$$
  \sum_{n=0}^{m} c_{n,p}\, R_n(\lambda_{2m}) = \mu_{2m}^{\,p} .
$$
2. If $(d_n)_{n \ge 0}$ is a sequence in $K$ with $\sum_{n=0}^{m} d_n\, R_n(\lambda_{2m}) = \mu_{2m}^{\,p}$ for every $m \ge 0$, then $d_n = c_{n,p}$ for every $n$.

Since $R_n(\lambda_{2m}) = 0$ for $n > m$, the sums over $n \le m$ are the values at $\lambda_{2m}$ of the formal expansion $\sum_n d_n R_n$. This is the algebraic content of Masbaum's Theorem 3.2, eq. (33): the coefficients of the expansion $\omega^p = \sum_n c_{n,p} R_n$ of a power of the twist $\omega$ are the $c_{n,p}$ above. What Masbaum's theorem adds is the skein-theoretic fact, recalled there from Blanchet–Habegger–Masbaum–Vogel \cite{bhmv1995} and Habiro, that $\omega^p$ takes the value $\mu_{2m}^p$ at the node $\lambda_{2m}$; that fact is the hypothesis of part 2 and is not proved here. Written with braces, and with $\{m\}! = \{1\}\{2\}\cdots\{m\}$, $c_{n,p}=\sum_{k}(-1)^k\mu_{2k}^{\,p}\{2k+1\}/(\{n+k+1\}!\{n-k\}!)$, and with $a$ written $q$ this is the inner sum in the proof of Theorem \ref{thm:coloured-jones-twist-knots}, where $f_{p,i}=q^{i(i+3)/2}\{i\}!\,c_{i,p}$.
