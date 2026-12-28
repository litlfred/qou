*Let $K$ be an ordered commutative ring, $q \in K$ a unit with $q > 0$, and $d = q + q^{-1}$. On $K^2$ let*
$$
  e_1 = \begin{pmatrix} d & 1 \\ 0 & 0 \end{pmatrix}, \qquad
  e_2 = \begin{pmatrix} 0 & 0 \\ 1 & d \end{pmatrix}, \qquad
  V = (q - e_1)(q^{-1} - e_2),
$$
*the two-dimensional representation of the Temperley–Lieb algebra $TL_3$ and the action of the letter $\sigma_1\sigma_2^{-1}$ in it. Then:*

*(a) $\det V = 1$ and $\operatorname{tr} V = 1 - q^2 - q^{-2} = -\bigl(1 + (q - q^{-1})^2\bigr) < 0$.*

*(b) If $b_1, \dots, b_m$ are $2 \times 2$ matrices with $\operatorname{tr} b_i \ge 0$, then $V$ is not a combination $\sum c_i b_i$ with all $c_i \ge 0$. In particular $V$ has no expansion with nonnegative coefficients in the images of the diagram basis $1, e_1, e_2, e_1e_2, e_2e_1$, and none in the images of the Kazhdan–Lusztig basis $1,\ C_1,\ C_2,\ C_1C_2,\ C_2C_1,\ C_1C_2C_1 - C_1$ with $C_i = d - e_i$.*

*(c) With $c = 1 + (q - q^{-1})^2$, $\operatorname{tr} V^3 = c\,(3 - c^2)$. This is positive if $c^2 < 3$.*

A sum of nonnegative terms cannot cancel. So one would like to write a word in the letters $\sigma_i\sigma_{i+1}^{-1}$ letter by letter in a basis with nonnegative coefficients and characters. By (b) this fails already for one letter, in every such basis. By (c) the obstruction concerns single letters: for $q$ near $1$ the [nucleon word](#prop:nucleon-word-sector-trace) $V^3$ has a positive character on the same representation, while each of its letters has a negative one. The trace $t$ there includes the one-dimensional representation, and $t = 1 + \operatorname{tr} V^3$.
