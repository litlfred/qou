Set $S_N = \sum_{k \le N} a_k \varepsilon^k$, $l_N = S_N - \varepsilon^N$, and $u_N = S_N + \varepsilon^N$. Because $|r\varepsilon| < 1$ for every real $r$, we have $l_{N+1} - l_N = \varepsilon^N(1 + (a_{N+1} - 1)\varepsilon) > 0$ and $u_{N+1} - u_N = \varepsilon^N((a_{N+1} + 1)\varepsilon - 1) < 0$; hence $(l_N)$ is strictly increasing, $(u_N)$ is strictly decreasing, and $l_m < u_n$ for all $m, n \in \mathbb{N}$.

*Item 2.* If $x$ has the expansion, then $|(x - S_N)/\varepsilon^N| < 1$, which is $l_N < x < u_N$. Conversely, if $l_{N+1} < x < u_{N+1}$ for every $N$, then $|(x - S_N)/\varepsilon^N| < (|a_{N+1}| + 1)\varepsilon$, which is smaller than every positive real, so $(x - S_N)/\varepsilon^N$ is infinitesimal.

*Item 1.* Because $\{l_N\}$ and $\{u_N\}$ form a countable gap $L < U$, the countable-cut simplicity axiom supplies a unique earliest-born element $x \in K$ strictly between every $l_N$ and $u_N$, which by item 2 has the expansion.

*Item 3.* Applying countable-cut existence to $\{0\} < \{\varepsilon^N : N \in \mathbb{N}\}$ yields $y > 0$ with $|y| < \varepsilon^N$ for every $N$. Adding such $y$ shifts $(x - S_N)/\varepsilon^N$ by $y/\varepsilon^N$, which remains infinitesimal since $|y| < \varepsilon^{N+1}$. $\square$
