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

Since $R_n(\lambda_{2m}) = 0$ for $n > m$, the sums over $n \le m$ are the values at $\lambda_{2m}$ of the formal expansion $\sum_n d_n R_n$.

The next parts say what these values mean for strands. For $s \ge 1$ let $\mathrm{TL}_s$ be the Temperley–Lieb algebra on $s$ strands over $K$, with generators $e_1, \ldots, e_{s-1}$, loop value $-a - a^{-1}$ and crossings $\sigma_i = A + A^{-1}e_i$. Let $f_s \in \mathrm{TL}_s$ be the Jones–Wenzl projector, which exists because every $[n]$ is a unit. Let $z_s \in \mathrm{TL}_s$ be the closed loop around all $s$ strands: it is what remains when a strand that goes once around $s$ others is closed. Let $t_s = (-A^3)^s (\sigma_1 \cdots \sigma_{s-1})^s$ be the framed twist: the full twist of the $s$ strands, with one curl on every strand. Closing a strand through one crossing gives the factor $-A^3$ of a curl.

3. For every $s \ge 1$, $z_s f_s = \lambda_s f_s$ and $t_s f_s = \mu_s f_s$.
4. For all $m \ge 1$, $p \in \mathbb{Z}$ and $N \ge m$,
$$
  \sum_{n=0}^{N} c_{n,p}\, R_n(z_{2m})\, f_{2m} = t_{2m}^{\,p}\, f_{2m} .
$$
5. If $d_0 = 1$ and $\sum_{n=0}^{m} d_n\, R_n(z_{2m})\, f_{2m} = t_{2m}^{\,p}\, f_{2m}$ for every $m \ge 1$, then $d_n = c_{n,p}$ for every $n$.

This is Masbaum's Theorem 3.2, eq. (33). There $\omega^p$ is the combination of parallel loops that, placed around an even number of strands, has the effect of $p$ twists, and the theorem says that $\omega^p = \sum_n c_{n,p} R_n$. Part 4 proves that this series has the effect of $p$ twists on every even projector, where only finitely many terms are not zero. Part 5 proves that no other series does. The condition $d_0 = 1$ is the case of no strands. The value of $\omega^p$ at the node $\lambda_{2m}$, which Masbaum recalls from Blanchet–Habegger–Masbaum–Vogel \cite{bhmv1995} and Habiro, is therefore proved here and not assumed.

Written with braces, and with $\{m\}! = \{1\}\{2\}\cdots\{m\}$, $c_{n,p}=\sum_{k}(-1)^k\mu_{2k}^{\,p}\{2k+1\}/(\{n+k+1\}!\{n-k\}!)$, and with $a$ written $q$ this is the inner sum in the proof of Theorem \ref{thm:coloured-jones-twist-knots}, where $f_{p,i}=q^{i(i+3)/2}\{i\}!\,c_{i,p}$.
