Let $K$ be a field and let $\delta, \varepsilon \in K$. For $n \ge 0$ let $\mathrm{TL}_n$ be the :refterm[Temperley–Lieb]{#temperley-lieb-algebra} algebra over $K$ with loop value $\delta$ on the $n$ generators $e_0, \ldots, e_{n-1}$ (that is, on $n + 1$ strands; here $\mathrm{TL}_n$ is indexed by its number of generators, not by its number of strands as in the glossary entry), and let $\iota \colon \mathrm{TL}_n \to \mathrm{TL}_{n+1}$ be the inclusion $e_i \mapsto e_i$. A *Markov trace with parameters $(\delta, \varepsilon)$* is a family of $K$-linear maps $\tau_n \colon \mathrm{TL}_n \to K$ with
$$
  \tau_0(1) = 1, \qquad \tau_{n+1} \circ \iota = \tau_n, \qquad \tau_n(xy) = \tau_n(yx), \qquad \tau_{n+1}\bigl(\iota(x)\, e_n\bigr) = \varepsilon\, \tau_n(x) .
$$
Fix one. Put $X_i = e_i - \varepsilon$ and $S_n = \sum_{i < n} X_i \in \mathrm{TL}_n$, and let $\kappa_r(S_n)$ be the classical cumulants of the moment sequence $m_k = \tau_n(S_n^k)$, defined by $\kappa_0 = 0$ and
$$
  m_{r+1} = \sum_{j=0}^{r} \binom{r}{j}\, \kappa_{j+1}\, m_{r-j} \qquad (r \ge 0).
$$
For a word $w = i_1 \cdots i_k$ in the indices $0, \ldots, N - 1$ write $M(w) = \tau_N(X_{i_1} \cdots X_{i_k})$. Its *joint cumulant* $\kappa(w)$ is defined by $\kappa(\varnothing) = 0$ and the first-letter recursion
$$
  M(a\, l) = \sum_{(u, v)} \kappa(a\, u)\, M(v),
$$
where $(u, v)$ runs over the $2^{|l|}$ ways of splitting $l$ into a sub-word $u$ and the complementary sub-word $v$, both read in order.

1. *(Eventually affine.)* For every $r \ge 0$ there are $c_r, d_r \in K$ with
$$
  \kappa_r(S_n) = n\, c_r + d_r \qquad \text{for every } n \text{ with } \lfloor r/2 \rfloor \le n + 1 .
$$
2. *(Which words contribute.)* If some index occurs exactly once in $w$, then $M(w) = 0$ and $\kappa(w) = 0$. If $\kappa(w) \ne 0$, the indices of $w$ are consecutive integers and each of them occurs at least twice, so they fill at most $\lfloor |w|/2 \rfloor$ consecutive places.
3. *(Low order.)* $\tau_n(S_n^2) = n\,(\delta\varepsilon - \varepsilon^2)$ for every $n$, and $\varepsilon\,(\delta\varepsilon - 1) = 0$. Both hold over any commutative ring $K$.
4. *(The threshold is attained for $r = 4, 5, 6$.)* Suppose $\varepsilon \ne 0$, so that $\delta\varepsilon = 1$ by item 3. Then
$$
\begin{aligned}
  \kappa_4(S_2) - 2\kappa_4(S_1) + \kappa_4(S_0) &= -2\,(1 - \varepsilon^2), \\
  \kappa_5(S_2) - 2\kappa_5(S_1) + \kappa_5(S_0) &= -10\,\delta\,(1 - \varepsilon^2)(1 - 2\varepsilon^2), \\
  \kappa_6(S_3) - 2\kappa_6(S_2) + \kappa_6(S_1) &= 12\,(1 - \varepsilon^2).
\end{aligned}
$$
If moreover $K$ has characteristic $0$ and $\delta^2 \ne 1$, then $\kappa_4(S_n)$ is not affine on $n \in \{0, 1, 2\}$ and $\kappa_6(S_n)$ is not affine on $n \in \{1, 2, 3\}$; if also $\delta^2 \ne 2$, then $\kappa_5(S_n)$ is not affine on $n \in \{0, 1, 2\}$.

5. *(Uniqueness.)* Two Markov traces with the same parameters $(\delta, \varepsilon)$ agree on every $\mathrm{TL}_n$.
6. *(Shift invariance.)* Let $\mathrm{sh} \colon \mathrm{TL}_m \to \mathrm{TL}_{n+m+1}$ be the algebra map $e_i \mapsto e_{n+1+i}$, which adds $n + 1$ strands on the left. Then $\tau_{n+m+1} \circ \mathrm{sh} = \tau_m$. In particular, for a word $w$ in the indices $0, \ldots, m - 1$, the moment $\tau_{n+m+1}(X_{i_1 + n + 1} \cdots X_{i_k + n + 1})$ of the shifted word equals $\tau_m(X_{i_1} \cdots X_{i_k})$, and so do the joint cumulants: shifting all indices of a word by the same amount changes neither $M$ nor $\kappa$.
7. *(Factorisation across an unused index.)* For $a \in \mathrm{TL}_{n+1}$, on the generators $e_0, \ldots, e_n$ and pushed up to level $n + m + 1$, and $y \in \mathrm{TL}_m$,
$$
  \tau_{n+m+1}\bigl(a \cdot \mathrm{sh}(y)\bigr) = \tau_{n+1}(a)\, \tau_m(y) .
$$
Consequently, if a word $w$ avoids the index $c$, then $M(w) = M(w_{<c})\, M(w_{>c})$, where $w_{<c}$ and $w_{>c}$ are the sub-words of the letters below and above $c$; and if $w$ moreover has letters on both sides of $c$, then $\kappa(w) = 0$.
8. *(Classical cumulants as sums of joint cumulants.)* At level $N$, $\kappa_r(S_N) = \sum_{|w| = r} \kappa(w)$, the sum over the words of length $r$ in the indices $0, \ldots, N - 1$. Hence $\kappa_r(S_{n+1}) - \kappa_r(S_n) = D_r(n)$, where $D_r(n)$ is the sum of $\kappa(w)$ over the words of length $r$ at level $n + 1$ that use the top index $n$; and $D_r(n) = D_r(m)$ whenever $m \le n$ and $r \le 2m + 3$, in particular for every $n \ge \lfloor r/2 \rfloor - 1$ when $r \ge 2$.

By item 3 a Markov trace over a field exists only for $\varepsilon = 0$ or $\varepsilon = \delta^{-1}$. The second is the Jones value $\mathrm{tr}_M(e_i) = 1/\delta$ of the Markov trace of Theorem \ref{thm:jones-markov-trace}, and there item 3 gives the variance per generator $\tau_n(S_n^2)/n = 1 - \delta^{-2}$ for $n \ge 1$. At $\delta = [2]_q$ this is $(q^4 + q^2 + 1)/(q^2 + 1)^2$, the variance of Proposition \ref{prop:centered-hecke-variance-positive}, because $\sigma_i - z = -X_i$ under $e_i = q - \sigma_i$. Item 1 needs no hypothesis on $q$, on positivity or on the characteristic: only the four axioms of the trace. Item 4 shows that the threshold $\lfloor r/2 \rfloor - 1$ of item 1 cannot be lowered for $r = 4, 5, 6$ when $K$ has characteristic $0$ and $\delta^2 \ne 1$ (for $r = 5$ also $\delta^2 \ne 2$): since $\lfloor r/2 \rfloor - 1$ is $1, 1, 2$ there, a non-zero second difference on $\{0, 1, 2\}$, respectively $\{1, 2, 3\}$, rules out an affine form one step earlier.

**Remark (Gaussian limit).** Item 1 has an immediate consequence, recorded in Lean: suppose in addition that $K$ is a linearly ordered field that is Archimedean. Then for every $k \ge 0$ the normalised even moments converge,
$$
  \frac{\tau_n(S_n^{2k})}{n^k} \longrightarrow (\delta\varepsilon - \varepsilon^2)^k\, (2k - 1)!! \qquad (n \to \infty),
$$
the even moments of a Gaussian of variance $\delta\varepsilon - \varepsilon^2$; convergence is meant in the order of $K$: the cut of the sequence, given by its eventual lower and upper bounds, is located and contains the limit. The reason is that cumulants which grow at most linearly in $n$ make every cumulant of order $r \ge 3$ negligible against $n^{r/2}$, so only the pairings of the variance survive in the moment.
