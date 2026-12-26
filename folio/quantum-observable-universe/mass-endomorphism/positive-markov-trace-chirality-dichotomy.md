Let $R$ be a commutative ring and let $q \in R$ have an inverse $q^{-1}$. In $H_3(q)$, with $\sigma_i^2 = (q - q^{-1})\sigma_i + \mathbf{1}$, the characters $\chi_\lambda$ of the seminormal (Specht) representations of Proposition \ref{prop:hoefsmit-seminormal-form} take the values below (read off from those matrices, e.g. $\chi_{(2,1)}(\sigma_0\sigma_1) = q\,a_{-2} - q^{-1}a_2 = -1$; not formalised; $\sigma_0,\sigma_1$ here are $\sigma_1,\sigma_2$ there)

$$
  \begin{array}{c|ccc}
    & \mathbf{1} & \sigma_0 & \sigma_0\sigma_1 \\ \hline
    \chi_{(3)} & 1 & q & q^2 \\
    \chi_{(2,1)} & 2 & q - q^{-1} & -1 \\
    \chi_{(1^3)} & 1 & -q^{-1} & q^{-2}
  \end{array}
$$

For $y_{(3)}, y_{(2,1)}, y_{(1^3)} \in R$ put $\tau = y_{(3)}\chi_{(3)} + y_{(2,1)}\chi_{(2,1)} + y_{(1^3)}\chi_{(1^3)}$. Call $\tau$ a *Markov trace with parameter* $z \in R$ \cite{jones1987} if $\tau(\mathbf{1}) = 1$, $\tau(\sigma_0) = z$ and $\tau(\sigma_0\sigma_1) = z^2$, that is,
$$
  y_{(3)} + 2y_{(2,1)} + y_{(1^3)} = 1, \qquad
  q\,y_{(3)} + (q - q^{-1})\,y_{(2,1)} - q^{-1} y_{(1^3)} = z, \qquad
  q^2 y_{(3)} - y_{(2,1)} + q^{-2} y_{(1^3)} = z^2 .
$$

1. *(Closed forms.)* For a Markov trace with parameter $z$,
$$
  (q^2 + 1)\bigl(y_{(3)} - y_{(1^3)}\bigr) = 2qz + 1 - q^2 ,
$$
$$
  (q^4 + q^2 + 1)\, y_{(2,1)} = -q\,(z - q)(qz + 1), \qquad
  (q^2 + 1)(q^4 + q^2 + 1)\, y_{(1^3)} = q^2 (z - q)\bigl((q^2 + 1)z - q^3\bigr).
$$
The first identity uses only the first two Markov equations.
2. *(Dichotomy.)* Let $R = K$ be a linearly ordered commutative ring and $q > 0$. If a Markov trace has $y_{(2,1)} \ge 0$ and $y_{(1^3)} \ge 0$, then
$$
  y_{(3)} - y_{(1^3)} = 1
  \qquad\text{or}\qquad
  (q^2 + 1)^2 \bigl(y_{(3)} - y_{(1^3)}\bigr) \le q^4 + 1 .
$$
3. *(The point $y_{(3)} = y_{(1^3)}$.)* If $q^2 + 1$ is a unit, a Markov trace has $y_{(3)} = y_{(1^3)}$ if and only if $2qz = q^2 - 1$. Any Markov trace with $2qz = q^2 - 1$ has
$$
  4(q^4 + q^2 + 1)\, y_{(2,1)} = (q^2 + 1)^2, \qquad
  (q^2 + 1)\cdot 4(q^4 + q^2 + 1)\, y_{(1^3)} = (q^2 + 1)(q^4 + 1)
$$
(so $4(q^4+q^2+1)y_{(1^3)} = q^4+1$ when $q^2+1$ is not a zero divisor).
Over a linearly ordered commutative ring with $q > 0$, a Markov trace with $y_{(3)} = y_{(1^3)}$ has $y_{(3)}$, $y_{(2,1)}$ and $y_{(1^3)}$ all $> 0$.

The bound in part 2 is the value at the convention-D trace of Theorem \ref{thm:jones-markov-trace}: as an immediate consequence of part 1, the parameter $z = q^3/(q^2+1)$ gives $(q^2+1)^2(y_{(3)} - y_{(1^3)}) = q^4 + 1$, which agrees with the weights $y_{(3)} = [4]_q/[2]_q^3$ and $y_{(1^3)} = 0$ of Proposition \ref{prop:h3-markov-wenzl-weights}. So over an ordered field, a Markov trace that is non-negative on the two blocks $(2,1)$ and $(1^3)$ never has $y_{(3)} - y_{(1^3)}$ strictly between $(q^4+1)/(q^2+1)^2$ and $1$. The value $1$ occurs at $z = q$, the trivial character. Part 3 gives a positive Markov trace on the second branch with $y_{(3)} - y_{(1^3)} = 0$. A linear combination of the three characters that is not a Markov trace is not covered by the statement.
