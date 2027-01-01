*(a)* For fixed $j$, $(1-\varepsilon)^j - 1$ is $\varepsilon$ times a finite element, so it is infinitesimal, and $[k]_{1-\varepsilon} - k$ is a sum of $k$ such terms. Then $[k]_{1-\varepsilon}^2 - k^2$ is infinitesimal, and so is its product with the finite $a_k$. A sum of $N$ infinitesimals is infinitesimal.

*(b)* Each power of $1+\varepsilon$ is at least $1$, so $[k]_{1+\varepsilon} \ge k$ and $\Omega \ge \Omega_N(1+\varepsilon) \ge \Omega_N(1)$. A finite $\Omega$ would lie below some natural number, against the assumption. In the same way $\varepsilon\,\Omega_N(1) \le \varepsilon\,\Omega$.

*(c)* Now $0 \le [k]_{1-\varepsilon} \le k$, so $\Omega_N(1-\varepsilon) \le \Omega_N(1) < B$ for all $N$. Hence $B$ is an upper bound, and $0 \le \Omega \le B$.

*(d)* $[k]_q \le k\,q^k$, so $[k]_q^2a_k \le C\,k^2(q^2r)^k \le C\,k^2\,2^{-k}$. Since $\sum_{k<N}k^22^{-k} = 6 - (2N^2+4N+6)\,2^{-N} \le 6$ by induction, $\Omega_N(q) \le 6C$ for all $N$, so $6C$ is an upper bound and $0 \le \Omega \le 6C$. $\square$
