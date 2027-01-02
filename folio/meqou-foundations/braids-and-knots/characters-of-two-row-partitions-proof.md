**The modules.** Let $1 \le k \le n/2$. Let $M_k$ be the vector space over $\mathbb{Q}$ with the basis of all subsets of $\{1, \dots, n\}$ with $k$ elements. The symmetric group $S_n$ permutes this basis. A tabloid of the shape $(n - k, k)$ is given by its second row, so $M_k$ is the space of these tabloids. Take a tableau with the columns $(x_1, y_1), \dots, (x_k, y_k)$ and with the other numbers in the first row. Its polytabloid is
$$
  e = \sum_{I \subseteq \{1, \dots, k\}} (-1)^{k - |I|}\; \bigl\{\, y_i : i \in I \,\bigr\} \cup \bigl\{\, x_i : i \notin I \,\bigr\} .
$$
The Specht module $S^{(n-k, k)} \subseteq M_k$ is the span of all polytabloids. Let $\partial : M_k \to M_{k-1}$ be the linear map that sends a subset $X$ to the sum of all $X \setminus \{x\}$, $x \in X$. It commutes with $S_n$.

**Step 1: $\partial e = 0$.** In $\partial e$ we take one element away, which comes from some column $l$. The terms with $y_l$ taken away and with $x_l$ taken away give the same subset, with opposite signs. So they cancel in pairs, and $S^{(n-k, k)} \subseteq \ker \partial$.

**Step 2: $\partial$ is onto.** If it is not, there is a function $w \ne 0$ on the subsets with $k - 1$ elements such that $\sum_{x \in X} w(X \setminus \{x\}) = 0$ for every subset $X$ with $k$ elements. Fix a subset $A$ with $k - 1$ elements. Let $W_i$ be the sum of the $w(B)$ over all $B$ with $k - 1$ elements and $|B \cap A| = i$, and $W_{-1} = 0$. We add the equations for all $X$ with $|X \cap A| = i$, $0 \le i \le k - 1$. The term $w(B)$ comes from $X = B \cup \{x\}$ with $x \notin B$. If $|B \cap A| = i$, then $x \notin A$, and there are $n - 2(k - 1) + i$ such $x$. If $|B \cap A| = i - 1$, then $x \in A$, and there are $k - i$ such $x$. So
$$
  (n - 2k + 2 + i)\,W_i + (k - i)\,W_{i-1} = 0 .
$$
The first factor is positive, because $2k \le n$. By induction all $W_i$ are zero. In particular $w(A) = W_{k-1} = 0$. This holds for every $A$, so $w = 0$, a contradiction.

**Step 3: $S^{(n-k, k)} = \ker \partial$.** By step 2 the kernel has the dimension $\binom{n}{k} - \binom{n}{k-1}$. The dimension of $S^{(n-k, k)}$ is the number of standard tableaux of this shape \cite[Theorem 2.6.5]{sagan2001}. These are the sequences of $n - k$ letters $1$ and $k$ letters $2$ in which every initial part has at least as many $1$ as $2$. By the ballot theorem their number is $\binom{n}{k} - \binom{n}{k-1}$ too. With step 1 the two spaces are equal.

**Item 1.** The trace of $\sigma$ on $M_k$ is the number of basis elements that $\sigma$ fixes, that is $a_k$. As $\partial$ is onto and commutes with $\sigma$, the trace on $\ker \partial$ is $a_k - a_{k-1}$. A subset is mapped to itself if and only if it is a union of cycles. This gives the description of $a_k$ by the lengths, and the product formula.

**Item 2.** By item 1, $a_{k-1} \le a_k$ for $1 \le k \le n/2$. As $a_0 = 1$, all $a_k$ with $k \le n/2$ are at least $1$. The complement of an invariant subset is invariant, so $a_k = a_{n-k}$, and $a_k \ge 1$ for $0 \le k \le n$. So $n + 1 \le \sum_k a_k = 2^c$, by the product formula at $t = 1$.

**Six strands.** By item 1, the condition on the three characters says $a_0 \le a_1 \le a_2 \le a_3$. This is the condition in (c) of [the theorem on self-crossings](#prop:self-crossings-and-odd-cycles). $\blacksquare$
