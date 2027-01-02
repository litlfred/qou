Let $W$ be a braid word in the letters $\sigma_i^{\pm1}$ and $\pi_W$ its strand permutation. The components of the closure are [the cycles of $\pi_W$](#prop:braid-closure-geometry), fixed points included. For two strands $x \ne y$ of the word let $c(x, y)$ be the number of crossings between them, counted with sign: $+1$ for $\sigma_i$ and $-1$ for $\sigma_i^{-1}$. For a component $C$ let $w(C) = \sum_{\{x,y\}\subset C}c(x, y)$ be the sum over the pairs of its strands.

*(a) $c(x, y)$ is even if and only if $x$ and $y$ end in the same order in which they start.*

*(b) $w(C) \equiv \#C - 1 \pmod 2$ for every component $C$. So if $w(C) = 0$ for every component, all cycles of $\pi_W$ have odd length.*

*(c) Let $W$ have six strands, and let $a_k$ be the number of sets of components that have $k$ strands in total. If $w(C) = 0$ for every component and $a_0 \le a_1 \le a_2 \le a_3$, then $W$ is a pure braid.*

*Examples.* The closure of $(\sigma_1\sigma_2^{-1})^2$ is the figure-eight knot. It is one component with three strands, and $w = 0$. If a word with an even number of strands closes to a knot, then $w$ is odd. The converse of the second sentence of (b) is false: $\sigma_1\sigma_2$ closes to one component with three strands, and $w = 2$.

*The condition in (c).* By Young's rule, $a_k - a_{k-1}$ is the value at $\pi_W$ of the character of $S_6$ that belongs to the partition $(6-k, k)$, for $k = 1, 2, 3$. So the condition says that these three characters are not negative at $\pi_W$. Without this condition (c) is false: $(\sigma_1\sigma_2^{-1})^2$ on six strands has $w(C) = 0$ for every component, and it is not pure. Here $a_0, \dots, a_3 = 1, 3, 3, 2$.
