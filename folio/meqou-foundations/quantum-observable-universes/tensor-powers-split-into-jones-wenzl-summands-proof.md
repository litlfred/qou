The idea is to add one strand at a time. Every step uses a formula with denominators $[k]_q$ only.

Write $U_i$ for the diagram with a cap below a cup at the strands $i, i + 1$, and $\delta = -(q + q^{-1}) = -[2]_q$ for the loop value. Diagrams act through $\rho$.

*Part 1.* A vector $v = \sum_w v(w)\,e_w$ is killed by all $U_i$ exactly when all caps kill it. By the formula for the cap this means
$$
  v(\dots 1\,0 \dots) = q\,v(\dots 0\,1 \dots)
$$
at every pair of neighbours. Every word with $k$ letters $1$ can be sorted by such exchanges, and $z(w)$ changes by $1$ at each. So $v$ is a linear combination of $v_0, \dots, v_N$, and each $v_k$ is killed by all $U_i$. Every diagram on $N$ strands other than the identity contains a cap on two neighbours, so $p_N$ is $1$ plus a combination of diagrams that kill the $v_k$. So $p_Nv_k = v_k$. All caps kill $p_N$, so the image of $p_N$ consists of vectors killed by all $U_i$. So the image is the span of the $v_k$. They are linearly independent, because different $v_k$ use different words and the coefficients are units.

This also gives the quantum trace. Cups and caps remove or add one letter $0$ and one letter $1$, so $\rho(p_N)$ preserves the number of letters $1$. On the words with $k$ letters $1$ the projector has the one-dimensional image $Kv_k$ and so the trace $1$. The sum of $q^{N - 2k}$ for $0 \le k \le N$ is $[N + 1]_q$.

*Part 2.* By the theorem on comodule maps a comodule map $V_M \to V_N$ is $p_N\,f\,p_M$ with a combination $f$ of diagrams from $M$ to $N$ strands. If $M > N$, every such diagram has a cap on two neighbouring lower strands, and $f\,p_M = 0$. If $M < N$, every diagram has a cup on top, and $p_N\,f = 0$. If $M = N$, only the identity diagram contributes, and $p_Nfp_N$ is a scalar times $p_N$.

*Part 3.* Let $N \ge 1$ and $p' = p_N \otimes 1$ on $N + 1$ strands. We have the two formulas of Wenzl
$$
  p_{N+1} = p' + \frac{[N]_q}{[N + 1]_q}\,p'\,U_N\,p' , \qquad
  \cap_N\,p'\,\cup_N = -\frac{[N + 1]_q}{[N]_q}\,p_{N-1} ,
$$
where $\cap_N$ and $\cup_N$ are the cap and the cup at the strands $N, N + 1$. They follow together by induction. For $N = 1$ they are $p_2 = 1 - \delta^{-1}U_1$ and $\cap\cup = \delta$. For the second formula at $N + 1$, insert the first formula for $p_{N+1}$. The term $p_N \otimes 1 \otimes 1$ gives $\delta\,p_N$, and the term with $U_N$ gives $\frac{[N]_q}{[N+1]_q}\,p_N$ by the snake identity. The sum is $-\frac{[N + 2]_q}{[N + 1]_q}\,p_N$, because $[2]_q[N + 1]_q = [N + 2]_q + [N]_q$. For the first formula at $N + 1$, the right side has coefficient $1$ at the identity. It is killed by the caps at $1, \dots, N$, because $p'$ is, and by the cap at $N + 1, N + 2$ by the second formula and $p_N\cap_{N+1}p' = \cap_{N+1}p'$. The same holds for cups. These properties determine the projector.

Put $u = -\frac{[N]_q}{[N+1]_q}\,p'\,U_N\,p'$, so $p' = p_{N+1} + u$. Let $f = \cap_N\,p'$ and $g = -\frac{[N]_q}{[N+1]_q}\,p'\,\cup_N$. Then $gf = u$ and $fg = p_{N-1}$. Also $p_{N-1}f = \cap_N\,(p_{N-1} \otimes 1 \otimes 1)\,p' = f$, so $u^2 = g\,p_{N-1}f = u$. So $u$ is an idempotent with image isomorphic to $V_{N-1}$. Since $p_{N+1}\,p' = p_{N+1}$ and $p_{N+1}U_N = 0$, we have $p_{N+1}u = 0$, and in the same way $u\,p_{N+1} = 0$. So
$$
  V_N \otimes V \cong V_{N+1} \oplus V_{N-1} \quad (N \ge 1), \qquad V_0 \otimes V = V_1 .
$$
Let $m(N, t)$ be the number of summands $V_t$ of $V^{\otimes N}$. Then $m(N + 1, t) = m(N, t - 1) + m(N, t + 1)$, with $m(N, -1) = 0$ and $m(0, t) = 1$ only for $t = 0$. The numbers $\binom{N}{j} - \binom{N}{j-1}$ at $t = N - 2j$ satisfy this recursion by Pascal's rule. At $t = 0$ one also needs $\binom{2j-1}{j} = \binom{2j-1}{j-1}$.

*Part 4.* If every $p^n - 1$ is a unit, $\mathcal{O}$ has an [invariant functional with value $1$ at $1$](#prop:oq-su2-haar-bi-invariance), part (ii) there with $p$ for $q$. By [averaging](#prop:oq-su2-cosemisimple-averaging) every comodule $C$ on a finite free module is a direct summand of a finite sum of tensor powers $V^{\otimes N}$, so by part 3 of a finite sum $W = \bigoplus_N V_N^{\oplus n_N}$. By part 2 the comodule endomorphisms of $W$ are the product of the matrix rings $M_{n_N}(K)$. The projection onto $C$ is an idempotent there. Over a field an idempotent matrix is conjugate to a diagonal matrix with entries $0$ and $1$. So $C$ is a direct sum of comodules $V_N$.
