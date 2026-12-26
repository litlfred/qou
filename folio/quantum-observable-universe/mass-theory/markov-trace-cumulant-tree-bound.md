Keep the setting and notation of Proposition \ref{prop:markov-trace-cumulants-eventually-affine}, now over $K = \mathbb{R}$: $\delta, \varepsilon$ are real numbers and $(\tau_n)$ is a Markov trace with parameters $(\delta, \varepsilon)$ on the real Temperley–Lieb tower. Put
$$
  A = \max(1, |\delta|, |\varepsilon|) + |\varepsilon| .
$$
For a word $v = v_0 v_1 \cdots v_s$ of length $s + 1$ in the indices $0, \ldots, N - 1$, let $G(v)$ be the graph on the positions $0, \ldots, s$ with an edge between $p$ and $q$ when $|v_p - v_q| \le 1$, and let $t(v)$ be the number of spanning trees of $G(v)$.

1. *(Moments.)* $|M(w)| \le A^{|w|}$ for every word $w$.
2. *(Tree-graph bound.)* $|\kappa(v)| \le 2^{s} A^{s+1}\, t(v)$ for every word $v$ of length $s + 1$.
3. *(Counting.)* $\sum_{v} t(v) \le N\, (s + 1)^{s}\, 3^{s}$, the sum over all $N^{s+1}$ words of length $s + 1$.
4. *(Cumulant bound.)* For every $n \ge 0$ and every $r \ge 2$,
$$
  |\kappa_r(S_n)| \le n\, r^{r-2}\, 24^{r-1} A^r .
$$

Item 4 has the shape $|\kappa_r| \le N_n\, r^{r-2} (2D)^{r-1} A^r$ of the uniform cumulant bounds of Féray, Méliot and Nikeghbali \cite{feray-meliot-nikeghbali2019}, with $N_n = n$ in their notation (their $N_n$ is not the alphabet size $N$ above) and $D = 12$. Their per-word inequality, the analogue of item 2, is proved for commuting random variables. The letters $X_i$ do not commute, so item 2 is proved here directly for the ordered joint cumulant of Proposition \ref{prop:markov-trace-cumulants-eventually-affine}, using its items 7 and 8. Their speed-of-convergence corollary also needs the $\tau_n$ to be the expectations of a probability measure. That is not supplied here, so the proposition stops at the cumulant bound.
