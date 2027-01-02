Let $u$ and $w$ be permutations of $1, \dots, n$. The length $\ell(w)$ is the number of pairs $i < j$ with $w(i) > w(j)$. Let $s_j$ exchange $j$ and $j + 1$, and put
$$
  r_w(i, m) = \#\{\,x \le i : w(x) \le m\,\} .
$$

*The following are equivalent.*

1. *A reduced word $s_{j_1} \cdots s_{j_\ell}$ of $w$ has a subword with product $u$.*
2. *There is a chain $u = w_0, w_1, \dots, w_k = w$ in which every $w_{i+1}$ is $w_i$ times a transposition, and the lengths increase.*
3. *$r_w(i, m) \le r_u(i, m)$ for all $i$ and $m$.*

*The equivalence of 1 and 2 holds in every Coxeter group, with reflections in place of transpositions.*

This is the Bruhat order $u \le w$. In the [algebra of complete flags](#prop:hecke-algebra-of-complete-flags) let $w$ be the relative position of a flag $F$ with respect to a flag $F'$. Then $r_w(i, m)$ is the dimension of $F_i \cap F'_m$. So condition 3 compares the dimensions of intersections. It needs $n^2$ comparisons and no search for a word.

The theorem is classical: condition 3 is the criterion of Ehresmann, and the three descriptions are in \cite[\S 2.1--2.2]{bjornerbrenti2005}.

*Example.* For $n = 3$ the only pairs that cannot be compared are $s_1, s_2$ and $s_1s_2, s_2s_1$. For $s_1$ and $s_2$ the ranks at $(1, 1)$ are $0$ and $1$, and at $(2, 2)$ they are $2$ and $1$.
