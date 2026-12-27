*Let $R$ be a commutative ring, $q \in R$ invertible, $h = q - q^{-1}$ and $[2]_q = q + q^{-1}$, $[3]_q = h^2 + 3$. For $z \in R$ let $\mathrm{tr}_z$ be the linear functional on $H_3(q)$ with*

$$
  \mathrm{tr}_z(1) = 1, \quad \mathrm{tr}_z(\sigma_i) = z, \quad \mathrm{tr}_z(\sigma_0\sigma_1) = \mathrm{tr}_z(\sigma_1\sigma_0) = z^2, \quad \mathrm{tr}_z(\sigma_0\sigma_1\sigma_0) = hz^2 + z,
$$

*and let $\chi^{(3)}, \chi^{(2,1)}, \chi^{(1,1,1)}$ be the irreducible characters, with $\sigma_i \mapsto q$ in the first and $\sigma_i \mapsto -q^{-1}$ in the last.*

1. *For every $z \in R$ and $x \in H_3(q)$,*

$$
  [2]_q[3]_q\,\mathrm{tr}_z(x) = (q^{-1} + z)(q^{-2} + [2]_qz)\,\chi^{(3)}(x) + [2]_q(1 + hz - z^2)\,\chi^{(2,1)}(x) + (q - z)(q^2 - [2]_qz)\,\chi^{(1,1,1)}(x).
$$

2. *Let $H_3(q)$ act on $(R^N)^{\otimes 3}$ by the braiding $e_a \otimes e_a \mapsto q\,e_a \otimes e_a$, $e_a \otimes e_b \mapsto e_b \otimes e_a + h\,e_a \otimes e_b$ for $a < b$ and $e_a \otimes e_b \mapsto e_b \otimes e_a$ for $a > b$. Let $Z_N(x)$ be the trace of $x$ weighted by $K^{\otimes 3}$, with $K = \mathrm{diag}(q^{-1}, q)$ for $N = 2$ and $K = \mathrm{diag}(q^{-2}, 1, q^2)$ for $N = 3$. Then*

$$
\begin{aligned}
  Z_2(x) &= [2]_q([2]_q^2 - 2)\,\chi^{(3)}(x) + [2]_q\,\chi^{(2,1)}(x) = [2]_q^3\,\mathrm{tr}_z(x), && [2]_q\,z = q^2,\\
  Z_3(x) &= (h^2 + 2)(h^4 + 5h^2 + 5)\,\chi^{(3)}(x) + [2]_q^2(h^2 + 2)\,\chi^{(2,1)}(x) + \chi^{(1,1,1)}(x) = [3]_q^3\,\mathrm{tr}_z(x), && [3]_q\,z = q^3 .
\end{aligned}
$$

*The last expression in each line is read as the polynomial in $q^{\pm 1}$ obtained by clearing the denominator of $z$.*

$Z_N$ is a sum over all $N^3$ colourings of three strands, the partition function of a vertex model. The proposition says that this sum, the sum over Young diagrams and the Markov trace \cite{jones1987} are one functional. The coefficients in $Z_3$ are the quantum dimensions of the decuplet, the octet and the singlet; at $q = 1$ the value at $x = 1$ is $27 = 10 \cdot 1 + 8 \cdot 2 + 1 \cdot 1$. For $N = 2$ the diagram $(1,1,1)$ is absent, because it has more than two rows.

> **Scope.** The statement concerns three strands and $N = 2, 3$. In this Lean module an element of $H_3(q)$ is given by its six coefficients, and the characters, $\mathrm{tr}_z$ and the diagonal entries of the action are defined by their formulas on the basis words. That these are characters and a representation is classical and is not proved in this module. The module proves the analogous identity for two strands and $N = 2$ (`partition_unification_H2_three_way`).
