Let $H$ be the algebra over $\mathbb{Z}[h]$ with generators $\sigma_1, \dots, \sigma_{n-1}$, the braid relations (with $\sigma_i\sigma_j = \sigma_j\sigma_i$ for $|i - j| \ge 2$) and $\sigma_i^2 = h\,\sigma_i + 1$. At $h = q - q^{-1}$ it is the Hecke algebra. Let $s_i$ be the transposition of $i$ and $i + 1$, and let $\varepsilon \colon H \to \mathbb{Z}[S_n]$ be the ring map with $\sigma_i \mapsto s_i$ and $h \mapsto 0$. So $\varepsilon(x)$ is the value of $x$ at $h = 0$.

1. *$\varepsilon(x) = 0$ if and only if $x$ is a multiple of $h$. So every $x \ne 0$ is $h^k E$ with a unique $k \ge 0$ and a unique $E$ with $\varepsilon(E) \ne 0$. We call $k$ the order of $x$.*
2. *Let $x = h^kE$ and $y = h^lF$ be as in part 1. Then $xy$ is not $0$ and has order $k + l$ if and only if $\varepsilon(E)\,\varepsilon(F) \ne 0$. Otherwise $xy$ is a multiple of $h^{k + l + 1}$.*
3. *Let $n = 3$ and $\Delta = \sigma_1\sigma_2\sigma_1$. Then*
$$
  (1 - \Delta^2)(\sigma_1 - \sigma_2) = 0 .
$$
*So $(1 - \Delta^2)\,w = (1 - \Delta^2)\,\sigma_1^{\,e}$ for every word $w$ in $\sigma_1^{\pm 1}$, $\sigma_2^{\pm 1}$ with exponent sum $e$.*

Part 3 shows that the exception in part 2 happens, and that the product can even be zero. The element $1 - \Delta^2$ has order $1$, with $1 - \Delta^2 = h E$ and $\varepsilon(E) = -(s_1 + s_2 + s_1s_2s_1)$. The element $\sigma_1 - \sigma_2$ has order $0$. In $\mathbb{Z}[S_3]$ the product $(s_1 + s_2 + s_1s_2s_1)(s_1 - s_2)$ is $0$.

*What part 3 says about braids.* The full twist $\Delta^2$ is the full turn of three strands. Multiplying by $1 - \Delta^2$ forgets everything about the image in $H$ of a braid on three strands except its exponent sum. When $H$ is semisimple, the reason is visible in the representations. The full twist acts on each of them by a scalar, a classical fact (see \cite{geckpfeiffer2000}). The scalar is $1$ on the [representation of the partition $(2,1)$](#prop:young-symmetrisers-over-any-ring), and $\sigma_1 - \sigma_2$ acts as $0$ on the two of dimension one. The identity holds over $\mathbb{Z}[h]$, so it holds for every value of $q \ne 0$, also at roots of unity where $H$ is not semisimple.

For the algebra and its value at $h = 0$ see \cite[\S 7.4]{humphreys1990} and \cite{geckpfeiffer2000}.
