Record the summands of $V^{\otimes k}$ by their twice-spins $2j$. The Clebsch–Gordan rule gives $\{3, 1, 1\}$ for
$k = 3$ (`cgSpins_three`), and every summand has $2j \equiv k \pmod 2$ (`cgSpins_parity`). So $2j = 0$ does not occur in
$V^{\otimes 3}$ (`zero_not_mem_cgSpins_three`).

A fibre functor is monoidal and exact, so the dimensions $d_{k/2} = \dim \tau'(V_{k/2})$ satisfy the same recursion:
$d_0 = 1$, $d_{1/2} = n$ and $d_{(k+2)/2} = n\,d_{(k+1)/2} - d_{k/2}$. This gives $d_1 = n^2 - 1$ and $d_{3/2} = n^3 - 2n$, and
$d_{3/2} + 2d_{1/2} = n^3$ (`dimSeq_three`, `cube_total`); at $n = 3$ the dimensions are $21, 3, 3$ (`dims_cube_at_three`). For $n \ge 2$ the sequence is positive and non-decreasing
(`dimSeq_ge`), so every summand of positive spin has dimension at least $n \ge 2$ (`dimSeq_succ_ge_n`). Hence none
has dimension $1$ (`no_one_dimensional_summand_of_cube`, `one_not_mem_dims_cube`). The same recursion shows that
$n^3 - 2n$ is never $10$ or $8$ for a natural number $n$ (`dimSeq_three_ne_ten`, `dimSeq_three_ne_eight`).
