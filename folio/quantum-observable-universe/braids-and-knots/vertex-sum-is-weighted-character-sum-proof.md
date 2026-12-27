All expressions are linear in $x$, so it is enough to compare them on the six basis words $1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0$. By symmetry only four of these are different.

*Item 1.* The characters take the following values.

| $x$ | $\chi^{(3)}$ | $\chi^{(2,1)}$ | $\chi^{(1,1,1)}$ | $\mathrm{tr}_z$ |
|---|---|---|---|---|
| $1$ | $1$ | $2$ | $1$ | $1$ |
| $\sigma_i$ | $q$ | $h$ | $-q^{-1}$ | $z$ |
| $\sigma_0\sigma_1,\ \sigma_1\sigma_0$ | $q^2$ | $-1$ | $q^{-2}$ | $z^2$ |
| $\sigma_0\sigma_1\sigma_0$ | $q^3$ | $0$ | $-q^{-3}$ | $hz^2 + z$ |

Substituting each row gives a polynomial identity in $z$ that holds modulo $qq^{-1} = 1$. In the first row, for example, the terms linear and quadratic in $z$ cancel and the constant term is $q^{-3} + 2[2]_q + q^3 = [2]_q[3]_q$ (`ocneanu_frobenius_markov_H3_universal`).

*Item 2.* The weighted trace is the sum over basis vectors $e_a \otimes e_b \otimes e_c$ of the product of three entries of $K$ with the diagonal entry of $x$. For $x = 1$ this is $(\operatorname{tr} K)^3 = [N]_q^3$. For $\sigma_i$ only the diagonal entries of the braiding count, and these are $q$ for equal colours and $h$ for $a < b$. For $N = 2$ the sum over the two strands is $q(q^{-2} + q^2) + h = q^3 + q = q^2[2]_q$, which is $[2]_q^2z$. The longer words are summed in the same way over the intermediate colours, and Lean expands the sums over $8$ and $27$ colourings (`partition_unification_H3_sl2_eight_state`, `partition_unification_H3_sl3_twentyseven_state`). This proves that $Z_N$ is the cleared Markov trace. The equality with the character sum is the comparison of the rows of the table with the displayed coefficients; for $N = 2$ it is item 1 with $[2]_qz = q^2$, where the coefficient of $\chi^{(1,1,1)}$ vanishes.
