> *General Volume 0 foundation:* The ring-first equivalence of the three-strand vertex-model sum, weighted character sum, and Markov trace is proved in Volume 0 ([three-strand vertex, character, and Markov trace](#meqou-foundations:prop:three-strand-vertex-character-markov)); this Volume 2 entry applies it to the three-strand mass-theory reading.

*Let $R$ be a commutative ring, $q \in R$ invertible, $h = q - q^{-1}$ and $[2]_q = q + q^{-1}$, $[3]_q = h^2 + 3$. For $z \in R$ let $\mathrm{tr}_z$ be the linear functional on $H_3(q)$ with*

$$
  \mathrm{tr}_z(1) = 1, \quad \mathrm{tr}_z(\sigma_i) = z, \quad \mathrm{tr}_z(\sigma_0\sigma_1) = \mathrm{tr}_z(\sigma_1\sigma_0) = z^2, \quad \mathrm{tr}_z(\sigma_0\sigma_1\sigma_0) = hz^2 + z,
$$

*and let $\chi^{(3)}, \chi^{(2,1)}, \chi^{(1,1,1)}$ be the traces of three representations of $H_3(q)$. In the first $\sigma_i \mapsto q$, in the last $\sigma_i \mapsto -q^{-1}$, and the second acts on $R^2$ by*

$$
  \sigma_0 \mapsto \begin{pmatrix} q & 1 \\ 0 & -q^{-1} \end{pmatrix}, \qquad
  \sigma_1 \mapsto \begin{pmatrix} -q^{-1} & 0 \\ 1 & q \end{pmatrix}.
$$

*Let $H_3(q)$ act on $(R^N)^{\otimes 3}$ by the braiding $e_a \otimes e_a \mapsto q\,e_a \otimes e_a$, $e_a \otimes e_b \mapsto e_b \otimes e_a + h\,e_a \otimes e_b$ for $a < b$ and $e_a \otimes e_b \mapsto e_b \otimes e_a$ for $a > b$.*

1. *For every $z \in R$ and $x \in H_3(q)$,*

$$
  [2]_q[3]_q\,\mathrm{tr}_z(x) = (q^{-1} + z)(q^{-2} + [2]_qz)\,\chi^{(3)}(x) + [2]_q(1 + hz - z^2)\,\chi^{(2,1)}(x) + (q - z)(q^2 - [2]_qz)\,\chi^{(1,1,1)}(x).
$$

2. *Let $N \ge 0$ and let $k = (k_1, \dots, k_N) \in R^N$ be arbitrary. Then for every $x \in H_3(q)$ the trace of $x$ weighted by $\mathrm{diag}(k)^{\otimes 3}$ is*

$$
  \operatorname{Tr}\bigl(\mathrm{diag}(k)^{\otimes 3}\,x\bigr) = s_{(3)}(k)\,\chi^{(3)}(x) + s_{(2,1)}(k)\,\chi^{(2,1)}(x) + s_{(1,1,1)}(k)\,\chi^{(1,1,1)}(x),
$$

*with the Schur polynomials*

$$
  s_{(3)}(k) = \sum_{a \le b \le c} k_ak_bk_c, \qquad s_{(2,1)}(k) = \sum_{a \le b,\ a < c} k_ak_bk_c, \qquad s_{(1,1,1)}(k) = \sum_{a < b < c} k_ak_bk_c .
$$

3. *Let $Z_N(x)$ be this trace for $k = (q^{-1}, q)$ when $N = 2$ and $k = (q^{-2}, 1, q^2)$ when $N = 3$. Then*

$$
\begin{aligned}
  Z_2(x) &= [2]_q([2]_q^2 - 2)\,\chi^{(3)}(x) + [2]_q\,\chi^{(2,1)}(x) = [2]_q^3\,\mathrm{tr}_z(x), && [2]_q\,z = q^2,\\
  Z_3(x) &= (h^2 + 2)(h^4 + 5h^2 + 5)\,\chi^{(3)}(x) + [2]_q^2(h^2 + 2)\,\chi^{(2,1)}(x) + \chi^{(1,1,1)}(x) = [3]_q^3\,\mathrm{tr}_z(x), && [3]_q\,z = q^3 .
\end{aligned}
$$

*The last expression in each line is read as the polynomial in $q^{\pm 1}$ obtained by clearing the denominator of $z$.*

The weighted trace is a sum over all $N^3$ colourings of three strands, the partition function of a vertex model. Item 2 is quantum Schur--Weyl duality on three strands at the level of traces. It needs no condition on $q$, so it also holds at the roots of unity where the action is not semisimple. The proposition says that this sum, the sum over Young diagrams and the Markov trace \cite{jones1987} are one functional. The coefficients in $Z_3$ are the quantum dimensions of the decuplet, the octet and the singlet; at $q = 1$ the value at $x = 1$ is $27 = 10 \cdot 1 + 8 \cdot 2 + 1 \cdot 1$. For $N = 2$ the diagram $(1,1,1)$ is absent, because it has more than two rows.

The three representations are the irreducible ones [when $H_3(q)$ is semisimple](#prop:three-parameters-wedderburn). That $\mathrm{tr}_z$ is a trace is not used.
