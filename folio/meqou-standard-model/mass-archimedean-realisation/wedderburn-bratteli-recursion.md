*Let $q \in \mathbb{C}^{\times}$ not be a root of unity. At the Markov parameter $z = q^3/(q^2+1)$, the Jones–Markov weight of every shape with three or more rows is $0$, and on the two-row shape $(a, b)$, $a \geq b$, it is*

$$
  y_{(a,b)}
  \;=\;
  \frac{[a - b + 1]_q}{[2]_q^{\,a+b}},
$$

*with $[k]_q$ the balanced $q$-integer. These weights satisfy a Bratteli recursion in two forms; the second implies the first.*

*Restriction (sum over the Bratteli edges out of $(a, b)$):*

$$
  y_{(a,b)}
  \;=\;
  y_{(a+1,\,b)} \;+\; y_{(a,\,b+1)}.
$$

*When $a = b$ the second shape is not a partition, and the formula assigns it weight $[0]_q = 0$.*

*Single edge. With $d = a - b + 1$, adding a cell to the first or second row gives*

$$
  y_{(a+1,\,b)}
  \;=\;
  \frac{[d+1]_q}{[2]_q\,[d]_q}\; y_{(a,b)},
  \qquad
  y_{(a,\,b+1)}
  \;=\;
  \frac{[d-1]_q}{[2]_q\,[d]_q}\; y_{(a,b)}.
$$

*So the per-edge factor is $F_q = [d \pm 1]_q / ([2]_q [d]_q)$, depending on which row receives the cell. Each single edge determines $y_\lambda^{(n+1)}$ from one parent; for a shape $\lambda$ with two parents, summing the right-hand sides over both would give $2 y_\lambda$.*

*The weights are those of the [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace): $y_\lambda$ is the coefficient of the irreducible character $\chi_\lambda$ in the unique Markov trace on the Hecke tower at this $z$. The recursion is a property of the trace, not a postulate about its weights.*
