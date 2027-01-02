The idea is to count square roots of permutations. By a theorem of Frobenius and Schur \cite{frobenius-schur1906}, and since all irreducible representations of the symmetric group $S_n$ are real,
$$
  \sum_\lambda\chi^\lambda(g) = \#\{h \in S_n : h^2 = g\} .
$$
Call this number $r(g)$ and extend $r$ linearly to the group ring. Let $J_i = \sum_{a<i}(a\;i)$ be the Jucys–Murphy elements. A symmetric polynomial in $J_1, \dots, J_n$ acts on the representation of $\lambda$ as the same polynomial in the contents \cite{jucys1974}. So
$$
  \sum_\lambda f^\lambda\,p_k(\lambda) = r\Bigl(\sum_iJ_i^k\Bigr),
$$
and in the same way for the products. It remains to write each element as a sum of permutations.

*Square roots.* A root of $g$ commutes with $g$, so it preserves the set of fixed points. It acts on the fixed points of $g$ by an involution, or the identity, and on the other points by a root of the rest. A $3$-cycle and a $5$-cycle have one root on their points. Two disjoint transpositions have two, both $4$-cycles. Two disjoint $3$-cycles have four: the product of the two roots, and three $6$-cycles. So
$$
  r(1) = I(n), \quad r(3) = I(n-3), \quad r(2^2) = 2I(n-4), \quad r(5) = I(n-5), \quad r(3^2) = 4I(n-6),
$$
where the argument is the cycle type. In $S_n$ there are $\frac13n^{\underline3}$ permutations of type $3$, $\frac18n^{\underline4}$ of type $2^2$ and $\frac15n^{\underline5}$ of type $5$.

*The sum with $f^\lambda$* is $r(1)$.

*The sum with $p_2$.* We have $J_i^2 = (i - 1) + \sum_{a\ne b}(a\;i)(b\;i)$, and each product is a $3$-cycle with largest letter $i$. Every $3$-cycle occurs once. So
$$
  \sum_iJ_i^2 = \tfrac12n^{\underline2} + C, \qquad C = \text{the sum of all $3$-cycles}.
$$

*The sum with $p_1^2$.* Here $\sum_iJ_i$ is the sum of all transpositions. In its square the identity occurs $\frac12n^{\underline2}$ times, each $3$-cycle three times, and each permutation of type $2^2$ twice. This gives $n^{\underline3}I(n-3)$ and $2\cdot\frac18n^{\underline4}\cdot2I(n-4)$.

*The sum with $p_4$.* Put $m = i - 1$ and expand $J_i^4$ into words $(a\;i)(b\;i)(c\;i)(d\;i)$ with $a, b, c, d < i$.

- The identity comes from the words $aabb$ and $abba$, with $a = b$ allowed. There are $2m^2 - m$ of them.
- A $3$-cycle comes from three kinds of words. Words with two equal neighbours whose product is not the identity: $m(m-1)(3m-2)$. Words $abab$: $m(m-1)$. Words $abca$ with different $a, b, c$: $m(m-1)(m-2)$. Together these are $m(m-1)(4m-3)$.
- Type $2^2$ comes from the words $abac$ and $abcb$ with different $a, b, c$: $2m(m-1)(m-2)$.
- A $5$-cycle comes from the words with four different letters: $m^{\underline4}$.

Summation over $m = 0, \dots, n - 1$ gives
$$
  \tfrac16n^{\underline2}(4n - 5), \qquad \tfrac13n^{\underline3}(3n - 4), \qquad \tfrac12n^{\underline4}, \qquad \tfrac15n^{\underline5} .
$$
Multiply by $r$ of the four types.

*The sum with $p_2^2$.* Put $u = \frac12n^{\underline2}$. Then $(u + C)^2 = u^2 + 2uC + C^2$. Count the ordered pairs of $3$-cycles by the number of letters that they share.

- Three letters: $\frac13n^{\underline3}$ pairs of inverse cycles, with product $1$, and $\frac13n^{\underline3}$ pairs of equal cycles, with a $3$-cycle as product.
- Two letters: $2n^{\underline4}$ pairs. In the alternating group on the four letters, half of the products are $3$-cycles and half are of type $2^2$.
- One letter: $n^{\underline5}$ pairs, and the product is a $5$-cycle.
- No letter: $\frac19n^{\underline6}$ pairs, and the product has type $3^2$.

So the identity occurs $u^2 + \frac13n^{\underline3} = \frac1{12}n^{\underline2}(3n^2 + n - 8)$ times. The $3$-cycles contribute
$$
  \tfrac13n^{\underline3}\bigl(2u + 1 + 3(n - 3)\bigr) = \tfrac13n^{\underline3}(n^2 + 2n - 8) = \tfrac13n^{\underline3}(n - 2)(n + 4) .
$$
Type $2^2$ contributes $n^{\underline4}\cdot2I(n-4)$, type $5$ contributes $n^{\underline5}I(n-5)$, and type $3^2$ contributes $\frac19n^{\underline6}\cdot4I(n-6)$.

*The expansion near $q = 1$.* From $[m]_q = m\bigl(1 + \frac{\hbar^2}6(m^2 - 1) + O(\hbar^4)\bigr)$ and $\dim_q(\lambda) = [n]_q!/\prod[h]_q$ we get
$$
  \dim_q(\lambda) = f^\lambda\Bigl(1 + \tfrac{\hbar^2}6\Bigl(\sum_{m=1}^nm^2 - \sum_\square h(\square)^2\Bigr) + O(\hbar^4)\Bigr) .
$$
We use [the identity](#lem:piece-a-hook-content-identity) $\sum_\square h(\square)^2 = n^2 + \sum_\square c(\square)^2$. Since $\sum_{m\le n}m^2 - n^2 - \frac12n^{\underline2} = \frac13n^{\underline3}$, the second sum gives the formula. $\square$
