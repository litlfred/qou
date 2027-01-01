*Let $N \ge 1$, let $q \ne 0$ be a real number with $q^2 \ne 1$, $h = q - q^{-1}$ and $[m] = (q^m - q^{-m})/(q - q^{-1})$. Let $e_1, \dots, e_N$ be a basis of $\mathbb R^N$ and let $\check R$ act on $\mathbb R^N \otimes \mathbb R^N$ by*
$$
  \check R(e_ie_i) = q\,e_ie_i, \qquad \check R(e_ie_j) = e_je_i \ (i < j), \qquad \check R(e_ie_j) = e_je_i + h\,e_ie_j \ (i > j) .
$$
*Let $K_N = \operatorname{diag}(q^{N-1}, q^{N-3}, \dots, q^{1-N})$, and let $\check R_1, \check R_2$ act on $(\mathbb R^N)^{\otimes 3}$. Then*
$$
  F_N := \frac{1}{[N]^3}\operatorname{tr}\Bigl(K_N^{\otimes 3}\,(\check R_1\check R_2^{-1})^3\Bigr) = 1 - h^4\,\frac{[N-1][N+1]}{[N]^2} = 1 - h^4\Bigl(1 - \frac{1}{[N]^2}\Bigr) .
$$
*So $F_1 = 1$, and $F_N < 1$ for $N \ge 2$.*

The closure of the braid $(\sigma_1\sigma_2^{-1})^3$ is the Borromean link, and $[N]^3F_N$ is its $\mathfrak{sl}_N$ polynomial.

*Reading.* Give each quark strand a colour in $\mathbb R^N$ in addition to its label $u$ or $d$. The crossing of two strands is then the product of the crossing on the labels and the crossing on the colours, up to a constant $c$ that depends on the framing. The core has as many crossings as inverse crossings, so $c$ cancels. The trace of a product operator is the product of the traces. Let the labels carry the weight $K = \operatorname{diag}(q, q^{-1})$ and the colours the weight $K_N$. After division by $[N]^3$, the colour multiplies the traces of the core over the proton and over the neutron by the same number $F_N$. That the factor is the same for both nucleons is true [for every colour action and every word](#prop:colour-factor-nucleon-blind); the result here is its value on the core. The ratio of the two traces does not change, and for $N \ge 2$ their difference is multiplied by a number smaller than $1$. If the three colours are combined to a singlet for $N = 3$, then every crossing acts on it as one number, the core acts as $1$, and there is no factor at all.

> **Scope.** For $N \ge 2$ the number $F_N$ is negative if $h^4 > [N]^2/([N]^2 - 1)$, so for large $q$ its absolute value can be larger than $1$. The result is about the core $(\sigma_1\sigma_2^{-1})^3$ only. If the other factors of a nucleon also act on the colours, there is still a common factor, but it is not $F_N$.
