A braid with $n$ strands permutes its ends, and each cycle of the permutation is one component of the closed braid. Here we compute the simplest characters of this permutation from the lengths of the cycles alone. The answer counts the ways to take some of the components so that they have $k$ strands together. So a condition on the signs of these characters is a condition on the components.

Let $\sigma$ be a permutation of $\{1, \dots, n\}$. Let $a_k$ be the number of subsets with $k$ elements that $\sigma$ maps to themselves. If $\sigma$ has $c$ cycles, with the lengths $\ell_1, \dots, \ell_c$ (fixed points are cycles of length $1$), then $a_k$ is the number of sets of cycles whose lengths add up to $k$. So
$$
  \sum_{k=0}^{n} a_k\,t^k = \prod_{i=1}^{c} (1 + t^{\,\ell_i}) .
$$

1. *For $1 \le k \le n/2$ let $S^{(n-k, k)}$ be the Specht module over $\mathbb{Q}$ of the partition $(n - k, k)$, and let $\chi_{(n-k, k)}$ be its character. Then*
$$
  \chi_{(n-k, k)}(\sigma) = a_k - a_{k-1} .
$$

2. *If $\chi_{(n-k, k)}(\sigma) \ge 0$ for all $k$ with $1 \le k \le n/2$, then $n + 1 \le 2^c$.*

*Examples.* For the identity $a_k = \binom{n}{k}$, and item 1 is the dimension $\binom{n}{k} - \binom{n}{k-1}$. Let $\sigma$ be a cycle of length $n \ge 2$. Then $a_0 = a_n = 1$ and all other $a_k$ are zero. So $\chi_{(n-1, 1)}(\sigma) = -1$, and $\chi_{(n-k, k)}(\sigma) = 0$ for $2 \le k \le n/2$. Here $2^c = 2 < n + 1$, in agreement with item 2.

*On six strands.* Let $W$ be a word in the generators of the braid group on six strands such that, in each component of its closure, the signs of the crossings of the component with itself add up to zero. If the characters $\chi_{(5,1)}$, $\chi_{(4,2)}$ and $\chi_{(3,3)}$ are not negative at its permutation, then $W$ is a pure braid. This is item 1 together with [the theorem on self-crossings](#prop:self-crossings-and-odd-cycles).

**Earlier work.** Item 1 follows from Young's rule, applied to subsets with $k$ and with $k - 1$ elements; see \cite[Theorem 2.11.2]{sagan2001}. The description of a Specht module as a kernel, which we use in the proof, is a case of the kernel intersection theorem of James \cite[Section 17]{james1978}.
