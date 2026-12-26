Keep the setting and notation of Proposition \ref{prop:markov-trace-cumulants-eventually-affine}, with $K$ a field, and assume $\delta\varepsilon = 1$. Put $\beta = 1 - \varepsilon^2$.

A *pair word* on $\{0, \ldots, k - 1\}$ is a word of length $2k$ in which every index occurs exactly twice. Read the two occurrences of $i$ as the end points of a chord $i$; the chords $i$ and $j$ *cross* in $w$ when their letters read $i\,j\,i\,j$ or $j\,i\,j\,i$. Write $\chi_i(w) = 1$ if the chords $i$ and $i + 1$ cross and $\chi_i(w) = 0$ otherwise. A *crossing chain* is a pair word with $\chi_i(w) = 1$ for every $i < k - 1$, and $N_k$ is the number of crossing chains on $\{0, \ldots, k - 1\}$. Let
$$
  W_{2k}(k) = \sum_{w} \kappa(w),
$$
the sum of the joint cumulants, at level $k$, of the words $w$ of length $2k$ in the indices $0, \ldots, k - 1$ that use every index. Let $T_1, T_3, T_5, \ldots = 1, 2, 16, 272, \ldots$ be the tangent numbers, $T_n$ being the last entry of row $n$ of the Seidel–Entringer triangle (row $0$ is $(1)$, and row $n + 1$ is $0, a_n, a_n + a_{n-1}, \ldots$, the running sums of row $n = (a_0, \ldots, a_n)$ read backwards).

1. *(Pair words.)* For a pair word $w$ on $\{0, \ldots, m\}$,
$$
  M(w) = \beta \prod_{i < m} \bigl(\beta - \chi_i(w)\bigr), \qquad
  \kappa(w) = \beta \prod_{i < m} \bigl(-\chi_i(w)\bigr) .
$$
More generally, if every index occurs at most twice in a non-empty word $w$, then $\kappa(w) = 0$ unless $w$ is a pair word on an interval $\{a, \ldots, b\}$ of indices, and then $\kappa(w) = \beta \prod_{a \le i < b} (-\chi_i(w))$.
2. *(The top window.)* For every $k \ge 1$, $W_{2k}(k) = (-1)^{k-1}\, \beta\, N_k$.
3. *(Tangent numbers.)* For every $k \ge 1$, $2^{k-1} N_k = k\, T_{2k-1}$. Hence
$$
  W_{2k}(k) = (-1)^{k-1}\, (1 - \varepsilon^2)\, \frac{k\, T_{2k-1}}{2^{k-1}},
$$
where the quotient is an integer. Item 3's identity is an identity of integers and needs no hypothesis.

The first values are $N_1, \ldots, N_5 = 1, 2, 12, 136, 2480$, so $W_2(1), W_4(2), W_6(3) = \beta, -2\beta, 12\beta$. In terms of $\delta$, $\beta = (\delta^2 - 1)/\delta^2$. By Proposition \ref{prop:markov-trace-cumulants-eventually-affine}, item 2, a word of length $2k$ with non-zero cumulant fills at most $k$ consecutive indices, so $W_{2k}(k)$ collects the words of the widest possible spread. By the shift invariance of the same proposition, item 6, and its item 8, $W_{2k}(k)$ is, for every $n \ge k - 1$, the part of the slope $c_{2k} = \kappa_{2k}(S_{n+1}) - \kappa_{2k}(S_n)$ that comes from the words filling the top $k$ indices $n - k + 1, \ldots, n$. This reading is a direct consequence of the definitions, not a separate Lean statement.
