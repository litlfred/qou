The proof has one idea. A sum over the colours of the Peter–Weyl algebra carries the weight $[N]$, which vanishes at $N = 0$, and the regularised sum of an even function of $N$ sees only its value at $N = 0$.

By [the counted-once proposition](#prop:descended-counted-once) it is enough to show that every transient trace vanishes. By [the commutative-model remark](#rem:descended-level-zero-commutative-model) the transient trace at level $n+1$ is the difference of the traces at the levels $n + 1$ and $n$. So it is enough that the trace vanishes at every level.

*The colours at level $n$.* Since $A_{n+1} = A_n \oplus \ker(A_n \otimes A_n \to A_n)$, the object $A_{n+1}$ has the character of $A_n \otimes A_n$, and $A_n$ has that of $A^{\otimes 2^n}$. A strand coloured by $A^{\otimes(m+1)}$ is a sum over colours $N, M_1, \dots, M_m$ with the weight $[N][M_1]\cdots[M_m]$, and the invariant of $V_N \otimes V_{M_1} \otimes \cdots \otimes V_{M_m}$ is the sum of the invariants over the channels $j$ of this product.

*The expansion.* For a knot the invariant with colour $j$ is $[j] \sum_k a_k P_k(j)$ with $a_k \in \mathbb{Z}[q^{\pm1}]$, by [Habiro's theorem](#meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion) \cite{habiro2008}. For a link choose one component and fix the colours of the others. The invariant is then a function of $j$, and every function $J$ of $j \ge 1$ is $\sum_k a_k P_k(j)$ with unique $a_k$, over a ring in which the numbers $1 - q^{m/2}$, $m \ne 0$, are invertible: $P_k(j) = 0$ for $j \le k$, and $P_k(k+1)$ is invertible, so $J(1), J(2), \dots$ determine $a_0, a_1, \dots$ one after the other. For fixed $j$ the sum over $k$ is finite, so exchanging the sum over the colours with the sum over $k$ adds only zeros.

*Even sums regularise to $-f(0)/2$.* Let $f(N) = \sum_m a_m q^{mN/2}$ be a finite sum with $a_{-m} = a_m$, and let $w_m$ be the value given to $\sum_{N \ge 1} q^{mN/2}$. Then $w_m + w_{-m} = -1$, since $x/(1-x) + x^{-1}/(1-x^{-1}) = -1$, and $2 w_0 = 2\zeta(0) = -1$. Pairing $m$ with $-m$ gives $2\sum_m a_m w_m = -\sum_m a_m = -f(0)$. If $f(0) = 0$ and $2$ is invertible, the regularised sum is $0$. For $m \ne 0$ the value $w_m$ is the only one that respects the shift $N \mapsto N + 1$, and in this sense the rule is forced.

*Channel sums stay odd.* The function $\varphi(j) = [j]\,P_k(j)$ is odd in $j$, because $[j]$ is odd and $P_k$ is even. The channels of $V_N \otimes V_M$ are $j = N + M - 1 - 2i$ with $0 \le i < \min(M, N)$. For an odd function we may let $i$ run over all $0 \le i < M$: if $N < M$, the additional values $N \le i < M$ give numbers $j$ that are symmetric about $0$, and they cancel in pairs. So the channel sum is
$$
  (C_M\varphi)(N) = \sum_{i=0}^{M-1} \varphi(N + M - 1 - 2i) ,
$$
which is a Laurent polynomial in $q^{N/2}$ for fixed $M$. The shifts $M - 1 - 2i$ are symmetric about $0$, so $C_M\varphi$ is again odd in $N$. Repeating this for $M_1, \dots, M_m$ shows that the channel sum over $V_N \otimes V_{M_1} \otimes \cdots \otimes V_{M_m}$ is an odd function of $N$.

*The terms vanish.* With the weight $[N]$ the $k$-th term is the product of two odd functions of $N$, so it is even, and at $N = 0$ it is $0$ because $[0] = 0$. Its regularised sum over $N$ is $0$, for all $k$ and all $M_1, \dots, M_m$. The remaining sums, over the $M_i$ and over the colours of the other components, are sums of zeros.

So the trace of every braid closure vanishes at every level, the transients are traceless, and the display follows by the counted-once proposition. Nothing in the argument uses the values $a_k$. $\square$
