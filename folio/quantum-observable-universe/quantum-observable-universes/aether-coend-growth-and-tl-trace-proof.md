*Item 1.* Writing $(b_N b_{N-1} - b_2)(q - q_i)^2 = \bigl(b_N(q - q_i)\bigr)\bigl(b_{N-1}(q - q_i)\bigr) - \bigl(b_2(q - q_i)\bigr)(q - q_i) = (a - a_i)(a q_i - a_i q) - (q^2 - q_i^2)(q - q_i)$ and eliminating $q_i, a_i$ modulo $q\, q_i - 1 = 0$ and $a\, a_i - 1 = 0$ yields the exact polynomial identity
$$
q^3 a^2 \bigl((b_N b_{N-1} - b_2)(q - q_i)^2\bigr) = (a - q^2)(a + q^2)(a q - 1)(a q + 1).
$$
Under $d_L = 1$ and $d_L b_2 = b_N b_{N-1}$, the left-hand side vanishes identically. Because $1 < q$ and $1 \le a$ in the strictly linearly ordered domain $R$, each of the three factors $a + q^2 > 0$, $a q - 1 \ge q - 1 > 0$, and $a q + 1 > 0$ is strictly positive, so their product is non-zero and $(a - q^2)(a + q^2)(a q - 1)(a q + 1) = 0$ forces $a = q^2$. Multiplying $a\, a_i = 1$ and $q\, q_i = 1$ gives $a_i = q_i^2$, whence $(b_N - (q + q_i))(q - q_i) = 0$; since $1 < q$ implies $0 < q_i < 1 < q$ and $q - q_i > 0$, cancellation gives $b_N = q + q_i$. Then $d_S + 1 = b_N^2 = (q + q_i)^2 = q^2 + 2 + q_i^2$ yields $d_S = q^2 + 1 + q_i^2$, turning the two-strand trace equation into $z(q + q_i)^2 = q(q^2 + 1 + q_i^2) - q_i$. Moreover, $(q + q_i) - 2 = (q - 1)^2 q_i > 0$ implies $q + q_i > 2$, so $q + q_i \ne 0$ and $(q + q_i)^2 - 1 > 3 > 0$. Substituting into the two-dimensional fibre Ocneanu and three-strand Wedderburn equations gives $z(q + q_i) = q^2$, $y_{1^3} = 0$, and $(q + q_i)^2 y_{2,1} = 1$.

*Item 2.* Since every summand $(d_k)^2$ in $\mathrm{coendRank}(d, J) = \sum_{k=0}^J (d_k)^2$ is non-negative and every integer $d_J \ge 0$ satisfies $d_J \le (d_J)^2$, any polynomial bound $\mathrm{coendRank}(d, J) \le C(J + 1)^m$ implies $d_J \le C(J + 1)^m$, i.e., polynomial boundedness of $d$. By the Clebsch--Gordan fibre-rank dichotomy ([classical specialization and polynomial growth](#prop:transcription-fibre-rank-two)), non-negative Clebsch--Gordan ranks are polynomially bounded if and only if $n = 2$ (whereas for $n \ge 3$, $d_J \ge 2^J$ and $\mathrm{coendRank}(d, J) \ge 4^J$). Conversely, when $n = 2$, the recurrence gives $d_k = k + 1$ for every $k \in \mathbb{N}$; induction on $J$ proves
$$
6\,\mathrm{coendRank}(d, J) = 6 \sum_{k=0}^J (k + 1)^2 = (J + 1)(J + 2)(2J + 3),
$$
and $6(J + 1)^3 - (J + 1)(J + 2)(2J + 3) = (J + 1)(4J^2 + 5J) \ge 0$ gives $\mathrm{coendRank}(d, J) \le (J + 1)^3$. With $n = 2$, one has $\binom{2}{2} = 1$, $s = n^2 - 1 = 3$, and $s - 1 = 2 = n$.

*Item 3.* Expanding $(q^4 + 1) - q(q + 1) = (q - 1)(q^3 + q^2 - 1)$ and noting that $1 < q$ implies $q - 1 > 0$ and $q^3 + q^2 - 1 > 1 + 1 - 1 = 1 > 0$ gives $q(q + 1) < q^4 + 1$. Using $q\, q_i = 1$, direct ring combinations yield
$$
q^2\bigl(1 - (1 - q_i)^2\bigr) - (2q - 1) = (2q - q\, q_i - 1)(q\, q_i - 1) = 0,
$$
$$
\bigl(q(q - 1)\bigr)\bigl((1 - q_i) m_p\bigr) - (q - 1)^2 m_p = (q - 1) m_p (q\, q_i - 1) = 0,
$$
and $(1 - q_i)^3 (q M_1) - (1 + q_i) = q\bigl((1 - q_i)^3 M_1 - q_i(1 + q_i)\bigr) + (1 + q_i)(q\, q_i - 1) = 0$.
