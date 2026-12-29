*Let $R$ be a commutative ring, $q \in R$ invertible, $h = q - q^{-1}$, and $\mathrm{tr}_M$ the [Markov trace](#thm:markov-trace-ring-level) on $H_n(R, q)$ with parameter $z$. Then:*

1. ***(One generator, one $2 \times 2$ step per factor.)** A product $\prod_j (c_j\sigma_i + d_j)$ of linear factors in one generator equals $a\sigma_i + b$, where $(a, b)$ is the image of $(0, 1)$ under the $2 \times 2$ steps*

$$
  (a, b) \;\mapsto\; \bigl(a c_j h + a d_j + b c_j,\; a c_j + b d_j\bigr),
$$

   *one per factor. Nothing is truncated.*
2. ***(Ordered words factorise.)** For a word $\prod_i (a_i\sigma_i + b_i)$ whose factors appear in increasing order of $i$,*

$$
  \mathrm{tr}_M\Bigl(\prod_i (a_i\sigma_i + b_i)\Bigr) = \prod_i \hat V_i,
  \qquad \hat V_i = z\,a_i + b_i .
$$

3. ***(Logarithm.)** Over $\mathbb{R}$, $\tfrac12\ln$ of the trace times its conjugate is $\tfrac12\sum_i \ln\bigl(\hat V_i\,\overline{\hat V_i}\bigr)$.*
4. ***(Order matters.)** Without the ordering the factorisation fails in general: $\mathrm{tr}_M(\sigma_0\sigma_1\sigma_0) = h z^2 + z \neq z^3$.*
5. ***(Step count.)** If generator $\sigma_i$ carries $m - i - 1$ factors for $i = 0, \dots, m - 2$, the total number of steps in item 1 is $\binom{m}{2}$.*
