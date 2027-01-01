> *General Volume 0 foundation:* The general Noetherian degree-$3$ bound for first-derivative quotients of volume forms over any commutative Noetherian ring is proved in Volume 0 ([volume-form Noetherian degree bound](#meqou-foundations:prop:volume-form-noetherian-degree-bound)); this Volume 2 entry applies $k = 3$ to the flavoured vacuum ring.

Let $R$ be a nonzero commutative Noetherian ring. Let $w$ be a form of degree $k$ on $n$ letters, that is, a coefficient $w(i_1, \dots, i_k) \in R$ for each word in $x_1, \dots, x_n$. For $0 \le j \le k$ its $j$-fold derivatives are the elements
$$
\partial_u w = \sum_{v} w(uv)\, x_{v_1} \cdots x_{v_{k-j}} \in R\langle x_1, \dots, x_n\rangle ,
$$
one for each word $u$ of length $j$, where $v$ runs over the words of length $k - j$. The *$q$-antisymmetric volume form* of degree $k$ is the form on $k$ letters with $w(\sigma) = (-q)^{\mathrm{inv}(\sigma)}$ on a permutation $\sigma$ with $\mathrm{inv}(\sigma)$ inversions, and $w = 0$ on words with a repeated letter.

1. *For every unit $q$ of $R$ and every $k \ge 1$, the ring $R\langle x_1, \dots, x_k\rangle / (\partial_1 w, \dots, \partial_k w)$ of the $q$-antisymmetric volume form of degree $k$ is left Noetherian if and only if $k \le 3$.*
2. *Let $w$ be a form of degree $k$ on $n \ge 2$ letters that vanishes on every word with a repeated letter, and let $0 \le j \le k$. If the free algebra modulo all $j$-fold derivatives of $w$ is left Noetherian, then $k \le j + 2$.*
3. *Let $w$ be any form of degree $k$ on $n \ge 3$ letters; letters may repeat. If the free algebra modulo the first derivatives of $w$ is left Noetherian, then $k \le 3$.*
4. *On two letters item 3 fails. For every unit $v$ of $R$ the form of degree four*
$$
w = x_1^2 x_2^2 + x_2^2 x_1^2 + x_1 x_2^2 x_1 + x_2 x_1^2 x_2 - (v + v^{-1})\,(x_1 x_2 x_1 x_2 + x_2 x_1 x_2 x_1)
$$
*has a left Noetherian ring of first derivatives.*

For $k = 3$ the ring in item 1 is the colour vacuum ring of the [flavoured quantum observable universe](#def:flavoured-quantum-observable-universe) when the coform of $W$ is the $q$-antisymmetric form. Item 2 says that, for a form of degree $k \ge 2$ on two or more letters that vanishes on repeated letters, a left Noetherian ring needs at least $k - 2$ derivatives, one more for each further degree. Item 3 covers the coform of every strand with three or more letters, whatever its braiding. In item 4 the relations are the quantum Serre relations of $\mathfrak{sl}_3$. That antisymmetrisers of degree $N > 2$, taken as relations, leave a free algebra on two letters is due to Berger and Marconnet \cite{berger-marconnet2006}, and Dubois-Violette gives the growth of the derivation-quotient algebras that are Koszul and Gorenstein of global dimension three \cite{dubois-violette2007-multilinear}.
