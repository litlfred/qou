Let $R$ be any commutative ring, $q \in R^\times$, $h = q - q^{-1}$, $[2]_q = q + q^{-1}$, and $[3]_q = h^2 + 3$. For any $z \in R$, let $\mathrm{tr}_z \colon H_3(q) \to R$ be the unique $R$-linear functional with values $(1, z, z, z^2, z^2, hz^2 + z)$ on $(1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0)$, and let $\chi^{(3)}, \chi^{(2,1)}, \chi^{(1,1,1)}$ be the traces of the three representations of [the three-strand Wedderburn decomposition](#prop:hecke-three-strand-wedderburn). Let $H_3(q)$ act on $(R^N)^{\otimes 3}$ by the Jimbo braiding $e_a \otimes e_a \mapsto q\, e_a \otimes e_a$, $e_a \otimes e_b \mapsto e_b \otimes e_a + h\, e_a \otimes e_b$ ($a < b$), and $e_a \otimes e_b \mapsto e_b \otimes e_a$ ($a > b$) \cite{jones1987}.

1. **Markov trace in the character basis.** For every $z \in R$ and $x \in H_3(q)$,

$$
  [2]_q[3]_q\,\mathrm{tr}_z(x)
  = (q^{-1} + z)(q^{-2} + [2]_q z)\,\chi^{(3)}(x)
  + [2]_q(1 + h z - z^2)\,\chi^{(2,1)}(x)
  + (q - z)(q^2 - [2]_q z)\,\chi^{(1,1,1)}(x).
$$

2. **Quantum Schur--Weyl trace identity.** For every $N \ge 0$, every weight vector $k = (k_1, \dots, k_N) \in R^N$, and every $x \in H_3(q)$,

$$
  \operatorname{Tr}\bigl(\mathrm{diag}(k)^{\otimes 3}\,x\bigr)
  = s_{(3)}(k)\,\chi^{(3)}(x) + s_{(2,1)}(k)\,\chi^{(2,1)}(x) + s_{(1,1,1)}(k)\,\chi^{(1,1,1)}(x),
$$

with $s_{(3)}(k) = \sum_{a \le b \le c} k_a k_b k_c$, $s_{(2,1)}(k) = \sum_{a \le b,\, a < c} k_a k_b k_c$, and $s_{(1,1,1)}(k) = \sum_{a < b < c} k_a k_b k_c$.

3. **Balanced weights in ranks $2$ and $3$.** Setting $Z_2(x)$ at $k = (q^{-1}, q)$ and $Z_3(x)$ at $k = (q^{-2}, 1, q^2)$ gives

$$
\begin{aligned}
  Z_2(x) &= [2]_q([2]_q^2 - 2)\,\chi^{(3)}(x) + [2]_q\,\chi^{(2,1)}(x) = [2]_q^3\,\mathrm{tr}_z(x) && ([2]_q z = q^2), \\
  Z_3(x) &= (h^2 + 2)(h^4 + 5h^2 + 5)\,\chi^{(3)}(x) + [2]_q^2(h^2 + 2)\,\chi^{(2,1)}(x) + \chi^{(1,1,1)}(x) = [3]_q^3\,\mathrm{tr}_z(x) && ([3]_q z = q^3).
\end{aligned}
$$
