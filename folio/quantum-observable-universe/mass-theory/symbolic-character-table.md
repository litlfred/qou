*Let $H_n$ be the Hecke algebra with $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ over a field of characteristic $0$, $q \neq 0$, and $h = q - q^{-1}$. For each of the four self-conjugate partitions $\lambda \in \{[2,1], [3,1,1], [3,2,1], [4,1,1,1]\}$, the single-generator character $\chi_\lambda(\sigma_1)$ of Young's seminormal form is an integer multiple of $h$,*

$$
  \chi_\lambda(\sigma_1) = c_\lambda\, h, \qquad c_\lambda = \tfrac12 f^\lambda,
$$

*where $f^\lambda$ is the number of standard Young tableaux of shape $\lambda$:*

| Partition | $f^\lambda$ | $c_\lambda = \chi_\lambda(\sigma_1)/h$ |
|:---------:|:-----------:|:--------------------------------------:|
| $[2,1]$ | $2$ | $1$ |
| $[3,1,1]$ | $6$ | $3$ |
| $[3,2,1]$ | $16$ | $8$ |
| $[4,1,1,1]$ | $20$ | $10$ |

## Remark on further values (computation)

Two further sets of values are recorded with this table. They are outside the proposition: they are computed, not proved here.

1. For every partition $\lambda \vdash n$, the same count gives $\chi_\lambda(\sigma_1) = r_\lambda q - k_\lambda q^{-1}$, with $r_\lambda$ and $k_\lambda$ the numbers of standard tableaux with $1, 2$ in the same row and in the same column; so $\chi_\lambda(\sigma_1) = c_\lambda h$ with $c_\lambda = (r_\lambda q^2 - k_\lambda)/(q^2 - 1) \in \mathbb{Q}(q^2)$. The values of $r_\lambda$ and $k_\lambda$ for all $\lambda \vdash n \le 7$ were tabulated by the character-table probe.
2. On $S^{[3,1,1]}$ the seminormal matrices give, as exact rational functions of $q$,
$$\chi_{[3,1,1]}(\sigma_i \sigma_{i+1}) = h^2, \qquad \chi_{[3,1,1]}(\sigma_i \sigma_j)_{|i-j|\geq 2} = h^2 - 2, \qquad \chi_{[3,1,1]}(\sigma_i \sigma_{i+1} \sigma_{i+2}) = -h .$$
These were computed from the six-dimensional seminormal matrices. That they do not depend on $i$ is the class-constancy of Hecke characters on minimal-length elements \cite[Ch.~8]{geckpfeiffer2000}, and at $q = 1$ they reduce to the $S_5$ character values $0$, $-2$, $0$ of $\Lambda^2$ of the standard representation on a $3$-cycle, a double transposition and a $4$-cycle.
