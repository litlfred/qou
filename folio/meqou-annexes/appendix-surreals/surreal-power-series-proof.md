Conway's construction gives a number in every gap between two families of numbers. The bounds in part 2 leave such a gap, and a number in the gap is squeezed to every order in $\varepsilon$.

Write $S_N = \sum_{k \le N} a_k\varepsilon^k$, $l_N = S_N - \varepsilon^N$ and $u_N = S_N + \varepsilon^N$. The only fact about $\varepsilon$ that is used is that $r\varepsilon$ lies strictly between $-1$ and $1$ for every real $r$.

*The bounds are nested.* We have
$$
l_{N+1} - l_N = \varepsilon^N\bigl(1 + (a_{N+1} - 1)\varepsilon\bigr) > 0,
\qquad
u_{N+1} - u_N = \varepsilon^N\bigl((a_{N+1} + 1)\varepsilon - 1\bigr) < 0 .
$$
So $l_N$ increases and $u_N$ decreases. Since $l_N < u_N$ for each $N$, every $l_m$ is smaller than every $u_n$: compare both at the index $\max(m,n)$.

*Part 2.* If $x$ has the expansion, then $(x - S_N)/\varepsilon^N$ lies between $-1$ and $1$, which is $l_N < x < u_N$. Conversely, suppose that $l_N < x < u_N$ for all $N$. The bounds at $N + 1$ give
$$
\Bigl| \frac{x - S_N}{\varepsilon^N} \Bigr| \;\le\; (|a_{N+1}| + 1)\,\varepsilon ,
$$
which is infinitesimal.

*Part 1.* Since every $l_m$ is smaller than every $u_n$, there is a surreal number $x = \{\, l_0, l_1, \dots \mid u_0, u_1, \dots \}$ between them. By part 2 it has the expansion, and every number with the expansion lies in the same gap. By Conway's simplicity theorem $x$ is born before every other number of the gap.

*Part 3.* The number $\{\, 0 \mid 1, \varepsilon, \varepsilon^2, \dots \}$ is positive and smaller than every $\varepsilon^N$. If $|y| < \varepsilon^{N+1}$, then $y/\varepsilon^N$ is infinitesimal, so adding $y$ to $x$ changes the quotient in the definition by an infinitesimal. $\square$
