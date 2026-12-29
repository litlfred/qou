All the lists come from one fact: the terms of a quantity are fixed by the quantity, through $\varphi_O(T) = \sum_{U \subseteq T} (-1)^{|T \setminus U|} O(U)$. When $O$ does not notice some site of $T$, the subsets with and without that site cancel in pairs, and the term is zero. Each item finds the clusters where this cannot happen.

*Item 1.* The grid has six matter positions, so there are finitely many pairs. The conditions on colour, on the weak doublet and on hypercharge are checked for each pair. For example, $(1,1)$ has hypercharge $\tfrac16$ and pairs in colour only with the level two on $W$. There $(2,0)$ gives $\tfrac16 - \tfrac23 = -\tfrac12$ and $(2,2)$ gives $\tfrac16 + \tfrac13 = \tfrac12$.

*Item 2.* For one component $\varphi_O(a) = O(a)$, since $O(\varnothing) = 0$. Writing $O(ab)$ as the sum of its terms gives the first formula. If $O(ab) = O(a) + O(b)$ the pair term must be zero. With all three pair terms zero, the sum of the terms of $abc$ leaves the three single terms and the triple term.

*Item 3.* Terms are additive in $O$, so take one cell $c$. Its part of $O$ is zero unless $c \subseteq X$, and it sees only $X \cap N(c)$. If $T$ has a site outside $N(c)$, that site is not noticed, and the term is zero. If $c \not\subseteq T$, every summand is zero. Otherwise the alternating sum runs over the $U$ with $c \subseteq U \subseteq T$, which is the formula. When $g_c$ is constant on these $U$, the sum is $g_c(c)$ times $\sum_{c \subseteq U \subseteq T} (-1)^{|T \setminus U|}$, which is one for $T = c$ and zero otherwise.

*Item 4.* The site must be present, so the term on it and a set of $n$ neighbours is $\sum_k (-1)^{n-k} \binom nk f(k)$. For $n = 2$ and $n = 3$ this is a difference of order at least two of the linear function $k\,w$, hence zero. For $n = 4$ it would be zero if $f(4)$ were $4w$, and the only correction is $f(4) - 4w$.

*Item 5.* Write each of the three values as a sum of terms. The clusters inside $A \sqcup D$ are of three kinds: inside $A$, inside $D$, or meeting both. Only the empty cluster is of the first two kinds at once, and its term is $O(\varnothing) = 0$. So $O(A \sqcup D) - O(A) - O(D)$ is the sum over clusters that meet both parts, and the rest is rearrangement. The number of pairs is $2 \cdot (Z-2)$, one for each choice of a member from either side.

*Item 6.* Replace every state by its antiparticle. The sum is unchanged, because this only reorders the states. Each summand changes sign, because $k$ is odd. So the sum equals its own negative, and without torsion it is zero.

*Item 7.* The charges are $0$, $1$, $\tfrac23$ and $-\tfrac13$ three times each, $-\tfrac23$ and $\tfrac13$ three times each, $0$ and $-1$. They come in opposite pairs, so odd powers cancel. The squares add to $2 + 6 \cdot \tfrac49 + 6 \cdot \tfrac19 = \tfrac{16}{3}$, and the fourth powers to $2 + 6 \cdot \tfrac{16}{81} + 6 \cdot \tfrac1{81} = \tfrac{88}{27}$. $\square$
