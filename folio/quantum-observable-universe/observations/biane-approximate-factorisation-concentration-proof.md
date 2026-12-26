Biane's own proof goes through the transition measure and non-commutative moments. For character values alone a second-moment argument is enough. For each permutation $g$ with $2|g| \le n$ we compute the $p$-average of $|\chi^\mu(g) - \psi(g)|^2$ exactly, show it is at most a constant times $e^4 r^{2|g|}$, and apply Chebyshev's inequality. Only finitely many cycle types are involved, and their number does not depend on $N$.

*The constants.* Put $C = \sum_{l \le n} c_l$, so that $c_l \le C$ for $l \le n$, and
$$
  B = (C + C^2) \sum_{j < n} n^{2(j+1)} (j+1)^{j+1} .
$$
Let $T$ be the set of partitions of the integers $0, 1, \dots, n$, and put $K = |T|(1 + B) + 1$. None of these depends on $\delta$, $N$, $\psi$ or $p$.

*Step 1: what the characters satisfy.* Each $\chi^\mu$ is a class function with $\chi^\mu(g^{-1}) = \overline{\chi^\mu(g)}$. Since $S^\mu$ is irreducible, it satisfies the functional equation
$$
  N!\; \chi^\mu(h)\,\chi^\mu(g) = \sum_{\tau \in S_N} \chi^\mu(h\,\tau g \tau^{-1}) .
$$
The reason is that $\sum_\tau S^\mu(\tau g\tau^{-1})$ commutes with the action, so by Schur's lemma it is the scalar $N!\,\chi^\mu(g)$. From the expansion $\psi = \sum_\mu p_\mu \chi^\mu$ with real weights, $\psi(g^{-1}) = \overline{\psi(g)}$ as well.

*Step 2: the second moment is an average of $\psi$.* Expanding the square and using $\sum_\mu p_\mu = 1$ and $\sum_\mu p_\mu \chi^\mu(g) = \psi(g)$ gives $\sum_\mu p_\mu |\chi^\mu(g) - \psi(g)|^2 = \sum_\mu p_\mu |\chi^\mu(g)|^2 - |\psi(g)|^2$. In the first term write $|\chi^\mu(g)|^2 = \chi^\mu(g^{-1})\chi^\mu(g)$, apply the functional equation with $h = g^{-1}$, and sum against $p$:
$$
  N! \sum_\mu p_\mu\, |\chi^\mu(g) - \psi(g)|^2 = \sum_{\tau \in S_N} \Bigl( \psi\bigl(g^{-1}\,\tau g \tau^{-1}\bigr) - \overline{\psi(g)}\,\psi(g) \Bigr) .
$$
So the spread of the characters around $\psi$ at $g$ measures how far $\psi$ is from factorising on the pairs $g^{-1}$, $\tau g\tau^{-1}$.

*Step 3: the average is small.* Let $2|g| \le n$. Sort the $\tau$ by the number $j$ of points of the support of $g$ that the support of $\tau g \tau^{-1}$ meets.

- If $j = 0$, then $g^{-1}$ and $\tau g\tau^{-1}$ have disjoint supports, and $|g^{-1}\,\tau g\tau^{-1}| = 2|g| \le n$. Since $\psi$ is central and $\psi(g^{-1}) = \overline{\psi(g)}$ (step 1), $\psi(g^{-1})\psi(\tau g\tau^{-1}) = \overline{\psi(g)}\psi(g)$, and approximate factorisation bounds the term by $\delta\, r^{2|g|}$.
- Let $A$ be the support of $g$, so $|A| \le 2|g| \le n$, and note that $\tau g\tau^{-1}$ has support $\tau(A)$. If $|A \cap \tau(A)| = j \ge 1$, the product $g^{-1}\tau g\tau^{-1}$ has length at most $2|g| \le n$ and at least $2|g| - 2(j-1)$. Since $r \le 1$, the size bound gives $|\psi(g^{-1}\tau g\tau^{-1})| \le C r^{2|g|} N^{j-1}$, using $r^{-2} = N$. Also $|\psi(g)|^2 \le C^2 r^{2|g|}$, so the term has modulus at most $(C + C^2)\, r^{2|g|} N^{j-1}$, with $1 \le j \le n$. Now count the $\tau$. A $\tau$ with $|A \cap \tau(A)| \ge j$ sends some $j$ points of $A$ to $j$ points of $A$. There are at most $|A|^j \cdot |A|^j \le n^{2j}$ such choices of points and images. For each choice, the permutations with those $j$ prescribed values number $N!/(N(N-1)\cdots(N-j+1)) \le j^j N!/N^j$. So at most $n^{2j} j^j N!/N^j$ permutations have overlap at least $j$. Each overlap level $j$ therefore contributes at most $(C + C^2)\, n^{2j} j^j\, N!\, N^{-1}\, r^{2|g|}$, and summing over $j = 1, \dots, n$ gives $N!\,(B/N)\, r^{2|g|}$.

Adding up, the right side of step 2 has modulus at most $N!\,(\delta + B/N)\, r^{2|g|}$. Since $\delta + B/N \le (1 + B)(\delta + N^{-1}) = (1 + B)e^4$,
$$
  \sum_\mu p_\mu\, |\chi^\mu(g) - \psi(g)|^2 \le (1 + B)\, e^4\, r^{2|g|} \qquad (2|g| \le n) .
$$

*Step 4: Chebyshev for one cycle type.* Fix a cycle type $t$ and a permutation $g$ of that type with $2|g| \le n$, if there is one. Both $\chi^\mu$ and $\psi$ are class functions, so the condition $|\chi^\mu(\rho) - \psi(\rho)| > K e\, r^{|\rho|}$ depends on $\rho$ only through its cycle type. Let $S_t$ be the set of $\mu$ for which it holds at $g$. By step 3,
$$
  (K e\, r^{|g|})^2 \sum_{\mu \in S_t} p_\mu \le \sum_\mu p_\mu\, |\chi^\mu(g) - \psi(g)|^2 \le (1 + B)\, e^4 r^{2|g|} ,
$$
and dividing by $e^2 r^{2|g|} > 0$ gives $K^2 \sum_{\mu \in S_t} p_\mu \le (1 + B)\, e^2$. If no permutation of type $t$ has $2|g| \le n$, take $S_t = \emptyset$.

*Step 5: the union over cycle types.* A permutation $\rho$ moves at most $2|\rho|$ points, since each non-trivial cycle of length $\ell$ contributes $\ell - 1 \ge \ell/2$ to $|\rho|$. So when $2|\rho| \le n$ its cycle type is a partition of an integer at most $n$, and lies in $T$. A diagram outside $G$ fails the bound at some $\rho$ with $2|\rho| \le n$, so it lies in $S_t$ for the cycle type $t$ of that $\rho$. Hence
$$
  \sum_{\mu \notin G} p_\mu \le \sum_{t \in T} \sum_{\mu \in S_t} p_\mu \le \frac{|T|(1 + B)}{K^2}\, e^2 < e^2 ,
$$
because $|T|(1 + B) < K \le K^2$ (as $K \ge 1$). Since the weights sum to $1$, $\sum_{\mu \in G} p_\mu > 1 - e^2$.
